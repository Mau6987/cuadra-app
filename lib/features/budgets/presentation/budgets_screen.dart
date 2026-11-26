import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/budgets/domain/budget.dart';
import 'package:moneymap_app/features/budgets/presentation/budget_error_text.dart';
import 'package:moneymap_app/features/budgets/presentation/budgets_providers.dart';
import 'package:moneymap_app/features/budgets/presentation/widgets/budget_card.dart';

/// The mockup "Presupuestos": the budgets by currency, the main one first,
/// each with its bar, its Spending Pace and its projection (backend spec
/// 009, RF-3 to RF-7). Never a total that adds currencies (RF-4).
class BudgetsScreen extends ConsumerWidget {
  const BudgetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(budgetsOverviewProvider);
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.refresh(budgetsOverviewProvider.future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              ScreenHeader(
                title: l10n.budgetsTitle,
                backKey: const Key('budgets_back'),
                action: GlassIconButton(
                  key: const Key('budgets_new'),
                  icon: Icons.add,
                  tooltip: l10n.budgetsNew,
                  onPressed: () => context.push(AppRoutes.budgetsNew),
                ),
              ),
              const SizedBox(height: 16),
              ...switch (overview) {
                AsyncData(:final value) when value.budgets.isEmpty => [
                  GlassCard(
                    child: Column(
                      children: [
                        Text(
                          l10n.budgetsEmpty,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 14),
                        PrimaryButton(
                          label: l10n.budgetsNew,
                          buttonKey: const Key('budgets_empty_new'),
                          onPressed: () => context.push(AppRoutes.budgetsNew),
                        ),
                      ],
                    ),
                  ),
                ],
                AsyncData(:final value) => [
                  _MonthCard(budget: value.budgets.first),
                  const SizedBox(height: 10),
                  for (final (code, budgets) in value.byCurrency) ...[
                    if (value.byCurrency.length > 1)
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
                    for (final budget in budgets)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: BudgetCard(
                          budget: budget,
                          category: value.categoryOf(budget),
                          label: value.catalog.labelOf(code),
                        ),
                      ),
                  ],
                ],
                AsyncError(:final error) => [
                  RetryCard(
                    message: budgetErrorText(l10n, error),
                    retryKey: const Key('budgets_retry'),
                    onRetry: () => ref.invalidate(budgetsOverviewProvider),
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

/// How far the month went ("Mes: día 12 de 30 · 40 %"): the mark on every
/// bar. Budgets follow the calendar month, not the pay period.
class _MonthCard extends ConsumerWidget {
  const _MonthCard({required this.budget});

  final Budget budget;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final today = ref.watch(clockProvider)();
    final (day, days) = budget.monthDay(today);
    final percent = (budget.monthElapsed(today) * 100).round();
    return GlassCard(
      key: const Key('budgets_month'),
      radius: 24,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        children: [
          // The legend of the mark: upright, like the one on every bar.
          Container(
            width: 3,
            height: 16,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onSurface,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.budgetsMonthDay(day, days, percent),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.budgetsRepeatNote,
                  style: TextStyle(fontSize: 12, color: colors.mutedText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
