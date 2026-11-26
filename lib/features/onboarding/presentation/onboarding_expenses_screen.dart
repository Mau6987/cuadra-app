import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_scaffold.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_screen.dart';

/// "Tus gastos fijos del mes" (mockup 05d; spec 007, RF-6 and RF-9): rent,
/// utilities and transport as examples, plus the ones the user adds. Each
/// one is a recurring expense with how often it repeats and when it is due
/// (BUG-032). Optional.
class OnboardingExpensesScreen extends ConsumerWidget {
  const OnboardingExpensesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);

    // With nothing checked it saves nothing: the expenses are optional.
    Future<void> finish() async {
      final ok =
          await controller.saveExpenses(
            fallbackName: l10n.onboardingExpenseFallback,
          ) &&
          await controller.complete();
      if (!context.mounted) return;
      if (ref.read(onboardingControllerProvider).errorCode ==
          ApiException.onboardingIncomplete) {
        await resumeAtMissingStep(context, ref);
      } else if (ok) {
        context.go(AppRoutes.onboardingStep(OnboardingStep.ready));
      }
    }

    final chosen = state.chosenExpenses;
    final total = state.committedPreview;

    return OnboardingScaffold(
      step: OnboardingStep.expenses,
      title: l10n.onboardingExpensesTitle,
      subtitle: l10n.onboardingExpensesSubtitle,
      onBack: () => context.go(AppRoutes.onboardingStep(OnboardingStep.income)),
      error: state.errorCode == null
          ? null
          : onboardingErrorText(l10n, state.errorCode!),
      actions: [
        PrimaryButton(
          buttonKey: const Key('onboarding_expenses_continue'),
          label: l10n.onboardingSeeMoneyMap,
          busy: state.saving,
          height: 56,
          onPressed: state.canSaveExpenses ? finish : null,
        ),
      ],
      children: [
        SurfaceCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Column(
            children: [
              for (final expense in state.expenses)
                _ExpenseRow(
                  key: ValueKey(expense.id),
                  expense: expense,
                  state: state,
                  controller: controller,
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          key: const Key('onboarding_expense_add'),
          onPressed: state.saving ? null : controller.addExpense,
          icon: const Icon(Icons.add, size: 18),
          label: Text(l10n.onboardingExpenseAdd),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            foregroundColor: scheme.primary,
            side: BorderSide(color: scheme.primary.withValues(alpha: 0.45)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            textStyle: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SurfaceCard(
          radius: 24,
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Expanded(
                    child: Text(
                      l10n.onboardingCommittedMonth,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.mutedText,
                      ),
                    ),
                  ),
                  // A long amount shrinks instead of overflowing.
                  Flexible(
                    // Tight: a short amount still sits on the right.
                    fit: FlexFit.tight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: MoneyText(
                        total,
                        symbol: state.symbol,
                        prefix: total.amount > Decimal.zero ? '−' : '',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (chosen.isNotEmpty) ...[
                const SizedBox(height: 12),
                ExcludeSemantics(
                  child: Row(
                    children: [
                      for (final (i, expense) in chosen.indexed) ...[
                        if (i > 0) const SizedBox(width: 4),
                        Expanded(
                          // Proportional bars: whole units are enough here.
                          flex: _weight(state, expense),
                          child: Container(
                            height: 10,
                            decoration: BoxDecoration(
                              color: categoryColor(
                                context,
                                state.categoryFor(expense.categoryKey)?.color ??
                                    '',
                              ),
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  static int _weight(OnboardingState state, ExpenseDraft expense) {
    final amount = state.amount(expense.amountText) ?? Decimal.zero;
    final units = amount.floor().toBigInt().toInt();
    return units < 1 ? 1 : units;
  }
}

class _ExpenseRow extends StatelessWidget {
  const _ExpenseRow({
    required this.expense,
    required this.state,
    required this.controller,
    super.key,
  });

  final ExpenseDraft expense;
  final OnboardingState state;
  final OnboardingController controller;

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  Future<void> _pickDue(BuildContext context) async {
    final today = _today();
    final picked = await showDatePicker(
      context: context,
      initialDate: expense.dueOn ?? today,
      firstDate: today.subtract(const Duration(days: 31)),
      lastDate: today.add(const Duration(days: 366)),
    );
    if (picked != null) controller.setExpenseDue(expense.id, picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final category = state.categoryFor(expense.categoryKey);
    final custom = expense.id.startsWith('custom');
    final name = custom
        ? (expense.name.isEmpty ? l10n.onboardingExpenseFallback : expense.name)
        : l10n.categoryOrNull(category?.name) ?? '';
    final enabled = !state.saving && !expense.saved;
    final error =
        amountErrorText(l10n, state.expenseAmountError(expense)) ??
        nameErrorText(
          l10n,
          state.expenseNameError(expense),
          required: l10n.onboardingExpenseNameRequired,
        );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              OnboardingTile(
                color: categoryColor(context, category?.color ?? ''),
                icon: categoryIcon(category?.icon ?? ''),
                size: 38,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: custom
                    ? TextFormField(
                        key: Key('onboarding_expense_name_${expense.id}'),
                        initialValue: expense.name,
                        enabled: enabled,
                        textCapitalization: TextCapitalization.sentences,
                        maxLength: 120,
                        buildCounter: (
                          _, {
                          required currentLength,
                          required isFocused,
                          maxLength,
                        }) => null,
                        onChanged: (text) =>
                            controller.setExpenseName(expense.id, text),
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: l10n.onboardingExpenseName,
                        ),
                      )
                    : Text(
                        name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 112,
                child: AmountField(
                  fieldKey: Key('onboarding_expense_amount_${expense.id}'),
                  value: expense.amountText,
                  symbol: state.symbol,
                  decimals: state.decimals,
                  enabled: enabled,
                  fontSize: 15,
                  label: l10n.onboardingExpenseAmountLabel(name),
                  onChanged: (text) =>
                      controller.setExpenseAmount(expense.id, text),
                ),
              ),
              Checkbox(
                key: Key('onboarding_expense_check_${expense.id}'),
                value: expense.checked,
                activeColor: scheme.primary,
                semanticLabel: name,
                onChanged: enabled
                    ? (_) => controller.toggleExpense(expense.id)
                    : null,
              ),
            ],
          ),
          // BUG-032: how often and when it is due, once it is chosen.
          if (expense.checked && expense.amountText.trim().isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 50, top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButton<RecurringFrequency>(
                    key: Key('onboarding_expense_frequency_${expense.id}'),
                    value: expense.frequency,
                    isDense: true,
                    isExpanded: true,
                    onChanged: enabled
                        ? (f) => controller.setExpenseFrequency(expense.id, f!)
                        : null,
                    items: [
                      for (final f in RecurringFrequency.values)
                        DropdownMenuItem(
                          value: f,
                          child: Text(
                            recurringFrequencyLabel(l10n, f),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                  TextButton.icon(
                    key: Key('onboarding_expense_due_${expense.id}'),
                    icon: const Icon(Icons.event_outlined, size: 16),
                    label: Text(
                      l10n.onboardingExpenseDue(
                        MaterialLocalizations.of(context)
                            .formatMediumDate(expense.dueOn ?? _today()),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    onPressed: enabled ? () => _pickDue(context) : null,
                  ),
                ],
              ),
            ),
          // The error goes under its row, where there is room to read it.
          if (error != null && expense.checked)
            Padding(
              padding: const EdgeInsets.only(left: 50, top: 6),
              child: InlineMessage(error),
            ),
        ],
      ),
    );
  }
}
