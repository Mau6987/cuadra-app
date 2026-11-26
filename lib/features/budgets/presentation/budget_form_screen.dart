import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/presentation/widgets/currency_picker.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/billing/presentation/widgets/plan_gate.dart';
import 'package:moneymap_app/features/budgets/domain/budget.dart';
import 'package:moneymap_app/features/budgets/presentation/budget_error_text.dart';
import 'package:moneymap_app/features/budgets/presentation/budgets_providers.dart';
import 'package:moneymap_app/features/categories/presentation/widgets/category_choices.dart';

/// The mockup "Nuevo presupuesto", or the edit of [budgetId] (backend spec
/// 009, RF-1 and RF-2): an expense category, its currency and the monthly
/// limit. An edit only changes the limit; for another category or currency
/// another budget is created.
class BudgetFormScreen extends ConsumerStatefulWidget {
  const BudgetFormScreen({this.budgetId, super.key});

  final String? budgetId;

  @override
  ConsumerState<BudgetFormScreen> createState() => _BudgetFormScreenState();
}

class _BudgetFormScreenState extends ConsumerState<BudgetFormScreen> {
  bool _filled = false;
  String _amount = '';
  String? _categoryId;
  CurrencyInfo? _currency;
  bool _submitted = false;
  bool _saving = false;
  String? _errorCode;

  bool get _editing => widget.budgetId != null;

  void _fill(BudgetsOverview overview) {
    if (_filled) return;
    _filled = true;
    final budget = _editing ? overview.byId(widget.budgetId!) : null;
    _currency = budget == null
        ? overview.catalog.main
        : overview.catalog[budget.currency];
    if (budget == null) return;
    _categoryId = budget.categoryId;
    _amount = MoneyFormat.number(budget.amount);
  }

  Future<void> _save() async {
    final currency = _currency!;
    final amount = parseBudgetAmount(_amount, decimals: currency.decimals);
    setState(() => _submitted = true);
    if (amount == null || _categoryId == null) return;
    setState(() {
      _saving = true;
      _errorCode = null;
    });
    final money = Money(amount, currency.code, decimals: currency.decimals);
    final actions = ref.read(budgetActionsProvider.notifier);
    try {
      await (_editing
          ? actions.edit(widget.budgetId!, money)
          : actions.create(
              BudgetDraft(categoryId: _categoryId!, amount: money),
            ));
      if (mounted) context.pop();
    } on ApiException catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _errorCode = error.code;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(budgetsOverviewProvider);
    if (overview case AsyncData(:final value)) _fill(value);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeader(
                title: _editing ? l10n.budgetsEditTitle : l10n.budgetsNewTitle,
                backKey: const Key('budget_form_back'),
              ),
              const SizedBox(height: 16),
              // MM-187: at the plan's limit of budgets, the way to Planes.
              PlanGate(
                featureKey: 'planning.budgets',
                enabled: !_editing,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ...switch (overview) {
                      AsyncData(:final value) when _currency != null => _fields(
                        context,
                        value,
                      ),
                      AsyncData() => [
                        Text(l10n.budgetsNotFound, textAlign: TextAlign.center),
                      ],
                      AsyncError(:final error) => [
                        RetryCard(
                          message: budgetErrorText(l10n, error),
                          onRetry: () =>
                              ref.invalidate(budgetsOverviewProvider),
                        ),
                      ],
                      _ => const [LoadingBlock()],
                    },
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _fields(BuildContext context, BudgetsOverview overview) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final currency = _currency!;
    final amountValid =
        parseBudgetAmount(_amount, decimals: currency.decimals) != null;
    final budget = _editing ? overview.byId(widget.budgetId!) : null;
    final categories = overview.freeCategories(currency.code);
    return [
      if (budget != null)
        GlassCard(
          radius: 24,
          child: Text(
            '${l10n.category(budget.categoryName)} · ${currency.code}',
            key: const Key('budget_form_category_fixed'),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
        )
      else ...[
        Semantics(
          header: true,
          child: Text(
            l10n.budgetsCategory,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: colors.mutedText,
            ),
          ),
        ),
        const SizedBox(height: 8),
        if (categories.isEmpty)
          Text(l10n.budgetsNoFreeCategory, key: const Key('budget_form_none'))
        else
          CategoryChoices(
            categories: categories,
            selectedId: _categoryId,
            onSelected: (id) => setState(() => _categoryId = id),
            keyPrefix: 'budget_form_category',
          ),
        if (_submitted && _categoryId == null) ...[
          const SizedBox(height: 6),
          Text(
            l10n.budgetsErrorCategory,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
        const SizedBox(height: 14),
      ],
      const SizedBox(height: 14),
      GlassCard(
        radius: 26,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabeledField(
              label: l10n.budgetsLimit,
              child: AmountField(
                fieldKey: const Key('budget_form_amount'),
                value: _amount,
                symbol: overview.catalog.labelOf(currency.code),
                decimals: currency.decimals,
                label: l10n.budgetsLimit,
                onChanged: (v) => setState(() => _amount = v),
                errorText: _submitted && !amountValid
                    ? l10n.onboardingAmountZero
                    : null,
              ),
            ),
            if (!_editing) ...[
              const SizedBox(height: 14),
              LabeledField(
                label: l10n.accountsCurrency,
                child: OutlinedButton(
                  key: const Key('budget_form_currency'),
                  onPressed: () async {
                    final picked = await pickCurrency(
                      context,
                      overview.catalog.mine,
                      selected: currency.code,
                    );
                    if (picked == null || picked.code == currency.code) return;
                    setState(() {
                      _currency = picked;
                      // The category may already have a budget there.
                      if (overview
                          .freeCategories(picked.code)
                          .every((c) => c.id != _categoryId)) {
                        _categoryId = null;
                      }
                    });
                  },
                  child: Text('${currency.code} · ${currency.name}'),
                ),
              ),
            ],
          ],
        ),
      ),
      const SizedBox(height: 14),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          _InfoChip(icon: Icons.sync, text: l10n.budgetsRepeats),
          _InfoChip(icon: Icons.notifications_none, text: l10n.budgetsAlerts),
        ],
      ),
      const SizedBox(height: 12),
      Text(
        l10n.budgetsSafeToSpendNote,
        style: TextStyle(fontSize: 12, color: colors.mutedText),
      ),
      if (_errorCode != null) ...[
        const SizedBox(height: 12),
        InlineMessage(
          budgetErrorText(l10n, ApiException(_errorCode!)),
          key: const Key('budget_form_error'),
        ),
      ],
      const SizedBox(height: 22),
      PrimaryButton(
        label: _editing ? l10n.budgetsSave : l10n.budgetsCreate,
        buttonKey: const Key('budget_form_save'),
        busy: _saving,
        onPressed: _saving ? null : _save,
      ),
    ];
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: context.moneyMapColors.cardFill,
      border: Border.all(color: context.moneyMapColors.cardBorder),
      borderRadius: BorderRadius.circular(19),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    ),
  );
}
