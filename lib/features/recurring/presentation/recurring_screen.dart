import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_error_text.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_providers.dart';

/// The words of a frequency ("Cada mes").
String recurringFrequencyLabel(
  AppLocalizations l10n,
  RecurringFrequency frequency,
) => switch (frequency) {
  RecurringFrequency.weekly => l10n.recurringWeekly,
  RecurringFrequency.biweekly => l10n.recurringBiweekly,
  RecurringFrequency.monthly => l10n.recurringMonthly,
  RecurringFrequency.yearly => l10n.recurringYearly,
};

/// "Ingresos fijos" or "Gastos fijos" (backend spec 002, RF-29 to RF-31,
/// and spec 003, RF-17): each one with its amount, how often it repeats and
/// when it is due next, by currency and never added up.
class RecurringScreen extends ConsumerWidget {
  const RecurringScreen({required this.type, super.key});

  final CategoryType type;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(recurringOverviewProvider);
    final income = type == CategoryType.income;
    final newRoute = AppRoutes.recurringNew(type);
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.refresh(recurringOverviewProvider.future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              ScreenHeader(
                title: income
                    ? l10n.recurringIncomeTitle
                    : l10n.recurringExpenseTitle,
                backKey: const Key('recurring_back'),
                action: GlassIconButton(
                  key: const Key('recurring_new'),
                  icon: Icons.add,
                  tooltip: income
                      ? l10n.recurringNewIncome
                      : l10n.recurringNewExpense,
                  onPressed: () => context.push(newRoute),
                ),
              ),
              const SizedBox(height: 16),
              ...switch (overview) {
                AsyncData(:final value) when value.byCurrency(type).isEmpty => [
                  GlassCard(
                    child: Column(
                      children: [
                        Text(
                          income
                              ? l10n.recurringIncomeEmpty
                              : l10n.recurringExpenseEmpty,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 14),
                        PrimaryButton(
                          label: income
                              ? l10n.recurringNewIncome
                              : l10n.recurringNewExpense,
                          buttonKey: const Key('recurring_empty_new'),
                          onPressed: () => context.push(newRoute),
                        ),
                      ],
                    ),
                  ),
                ],
                AsyncData(:final value) => [
                  for (final (code, rules) in value.byCurrency(type)) ...[
                    if (value.byCurrency(type).length > 1)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(6, 4, 6, 8),
                        child: Semantics(
                          header: true,
                          child: Text(
                            '${value.catalog[code]?.name ?? code} · $code',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: context.moneyMapColors.mutedText,
                            ),
                          ),
                        ),
                      ),
                    for (final occurrence in recurringOccurrences(rules))
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _RuleCard(
                          rule: occurrence.rule,
                          dueOn: occurrence.dueOn,
                          after: occurrence.after,
                          overview: value,
                          label: value.catalog.labelOf(code),
                        ),
                      ),
                  ],
                ],
                AsyncError(:final error) => [
                  RetryCard(
                    message: recurringErrorText(l10n, error),
                    retryKey: const Key('recurring_retry'),
                    onRetry: () => ref.invalidate(recurringOverviewProvider),
                  ),
                ],
                _ => const [LoadingBlock()],
              },
            ],
          ),
        ),
      ),
    );
  }
}

class _RuleCard extends ConsumerWidget {
  const _RuleCard({
    required this.rule,
    required this.dueOn,
    required this.after,
    required this.overview,
    required this.label,
  });

  final RecurringRule rule;

  /// The time this card shows; a rule can have several (backend spec 003,
  /// RF-23).
  final DateTime dueOn;

  /// The time paid before this one; null when this is the one to pay.
  final DateTime? after;
  final RecurringOverview overview;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final category = overview.categoryOf(rule.categoryId);
    final account = overview.accountOf(rule.accountId ?? '');
    final color = category == null
        ? Theme.of(context).colorScheme.primary
        : categoryColor(context, category.color);
    final income = rule.type == CategoryType.income;
    final now = ref.watch(clockProvider)();
    final today = DateTime(now.year, now.month, now.day);
    final due = dueOn.isBefore(today)
        ? _Due.overdue
        : dueOn.isAtSameMomentAs(today)
        ? _Due.today
        : _Due.upcoming;
    final paidAfter = after;
    // The first one keeps the rule's keys; a later one adds its date.
    final suffix = paidAfter == null
        ? rule.id
        : '${rule.id}_${dueOn.toIso8601String().substring(0, 10)}';
    return GlassCard(
      key: Key('recurring_$suffix'),
      radius: 24,
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      onTap: () => context.push(AppRoutes.recurringEdit(rule.type, rule.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  category == null
                      ? Icons.autorenew
                      : categoryIcon(category.icon),
                  size: 16,
                  color: color,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  rule.description,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Flexible(
                // Tight: the amount sits on the right even when it is short.
                fit: FlexFit.tight,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: MoneyText(
                    rule.amount,
                    symbol: label,
                    prefix: income ? '+' : '−',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: income ? colors.success : colors.danger,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            [
              recurringFrequencyLabel(l10n, rule.frequency),
              _dueText(l10n, context, due, dueOn, next: paidAfter == null),
              ?account?.name,
            ].join(' · '),
            key: Key('recurring_due_$suffix'),
            style: TextStyle(
              fontSize: 12,
              // BUG-014: an expense past its date and not paid shows in red.
              color: due == _Due.overdue && !income
                  ? colors.danger
                  : colors.mutedText,
              fontWeight: due == _Due.upcoming
                  ? FontWeight.w400
                  : FontWeight.w700,
            ),
          ),
          if (paidAfter != null) ...[
            const SizedBox(height: 4),
            Text(
              l10n.recurringPaidAfter(
                MaterialLocalizations.of(context).formatMediumDate(paidAfter),
              ),
              key: Key('recurring_after_$suffix'),
              style: TextStyle(fontSize: 12, color: colors.mutedText),
            ),
          ] else
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                key: Key('recurring_pay_${rule.id}'),
                icon: const Icon(Icons.check_circle_outline, size: 18),
                label: Text(
                  income ? l10n.recurringMarkReceived : l10n.recurringMarkPaid,
                ),
                onPressed: () => payRecurring(
                  context,
                  ref,
                  rule: rule,
                  overview: overview,
                  label: label,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Spec 003, RF-17: registers its amount today, after asking with which
/// account of its currency (BUG-027). An expense cannot take more than
/// the account has (BUG-028). "Ya lo pagué por fuera" moves it to the next
/// due date without registering anything (RF-22).
Future<void> payRecurring(
  BuildContext context,
  WidgetRef ref, {
  required RecurringRule rule,
  required RecurringOverview overview,
  required String label,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final accounts = [
    for (final a in overview.accounts)
      if (a.currency == rule.currency) a,
  ];
  var picked =
      overview.accountOf(rule.accountId ?? '')?.id ??
      accounts.where((a) => a.isDefault).firstOrNull?.id ??
      accounts.firstOrNull?.id;
  final accountId = await showDialog<String>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) {
        final account = accounts.where((a) => a.id == picked).firstOrNull;
        final short =
            rule.type == CategoryType.expense &&
            account != null &&
            rule.amount.amount > account.balance.amount;
        return AlertDialog(
          title: Text(rule.description),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.recurringPayBody),
                const SizedBox(height: 12),
                Text(
                  l10n.recurringPayWith,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                if (accounts.isEmpty)
                  Text(l10n.goalsNoAccountIn(rule.currency))
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final a in accounts)
                        ChoiceChip(
                          key: Key('recurring_pay_account_${a.id}'),
                          label: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(a.name),
                              MoneyText(
                                a.balance,
                                symbol: label,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          selected: a.id == picked,
                          onSelected: (_) => setState(() => picked = a.id),
                        ),
                    ],
                  ),
                if (short) ...[
                  const SizedBox(height: 10),
                  Text(
                    l10n.errorAccountInsufficient,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                // Already paid elsewhere: also when the account falls short.
                TextButton.icon(
                  key: const Key('recurring_pay_skip'),
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  icon: const Icon(Icons.skip_next_rounded, size: 18),
                  onPressed: () => Navigator.of(context).pop(_skip),
                  label: Text(
                    rule.type == CategoryType.income
                        ? l10n.recurringSkipIncome
                        : l10n.recurringSkip,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.movementDeleteCancel),
            ),
            TextButton(
              key: const Key('recurring_pay_confirm'),
              onPressed: account == null || short
                  ? null
                  : () => Navigator.of(context).pop(account.id),
              child: Text(l10n.recurringPayConfirm),
            ),
          ],
        );
      },
    ),
  );
  if (accountId == null) return;
  final actions = ref.read(recurringActionsProvider.notifier);
  try {
    if (accountId == _skip) {
      await actions.skip(rule.id);
      messenger.showSnackBar(SnackBar(content: Text(l10n.recurringSkipped)));
      return;
    }
    await actions.pay(rule.id, accountId: accountId);
    messenger.showSnackBar(SnackBar(content: Text(l10n.recurringPaid)));
  } on ApiException catch (error) {
    messenger.showSnackBar(
      SnackBar(content: Text(recurringErrorText(l10n, error))),
    );
  }
}

/// What the pay dialog returns for "Ya lo pagué por fuera".
const _skip = '_skip';

/// Where a fixed income or expense stands against today (BUG-014).
enum _Due { overdue, today, upcoming }

/// "Vencido el 22 oct" while it is not paid, "Vence hoy", "Próximo: …" for
/// the [next] one to pay, or "Vence el …" for a later one.
String _dueText(
  AppLocalizations l10n,
  BuildContext context,
  _Due due,
  DateTime on, {
  required bool next,
}) {
  final date = MaterialLocalizations.of(context).formatMediumDate(on);
  return switch (due) {
    _Due.overdue => l10n.recurringOverdue(date),
    _Due.today => l10n.recurringDueToday,
    _Due.upcoming =>
      next ? l10n.recurringNextDue(date) : l10n.recurringDueOn(date),
  };
}
