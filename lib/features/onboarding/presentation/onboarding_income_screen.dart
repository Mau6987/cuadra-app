import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_scaffold.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_widgets.dart';

/// "¿Cuánto recibes al mes?" (mockup 05c; spec 007, RF-5 and RF-9): the
/// monthly income as a recurring income of its category. Optional.
class OnboardingIncomeScreen extends ConsumerWidget {
  const OnboardingIncomeScreen({super.key});

  static const List<String> _types = [
    CategoryKeys.salary,
    CategoryKeys.freelance,
    CategoryKeys.familySupport,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    void next() =>
        context.go(AppRoutes.onboardingStep(OnboardingStep.expenses));

    return OnboardingScaffold(
      step: OnboardingStep.income,
      title: l10n.onboardingIncomeTitle,
      subtitle: l10n.onboardingOptional,
      onBack: () => context.go(AppRoutes.onboardingStep(OnboardingStep.period)),
      error: state.errorCode == null
          ? null
          : onboardingErrorText(l10n, state.errorCode!),
      actions: [
        PrimaryButton(
          buttonKey: const Key('onboarding_income_continue'),
          label: l10n.onboardingContinue,
          busy: state.saving,
          height: 56,
          // Without an amount it just goes on: the income is optional.
          onPressed: state.incomeSaved
              ? next
              : state.canSaveIncome
              ? () async {
                  final saved = await controller.saveIncome(
                    fallbackName: l10n.onboardingIncomeFallback,
                  );
                  if (saved && context.mounted) next();
                }
              : null,
        ),
      ],
      children: [
        SurfaceCard(
          radius: 32,
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
          child: Column(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: colors.success,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.arrow_upward,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(height: 16),
              AmountField(
                fieldKey: const Key('onboarding_income_amount'),
                value: state.incomeText,
                symbol: '+${state.symbol}',
                decimals: state.decimals,
                enabled: !state.saving && !state.incomeSaved,
                fontSize: 40,
                textAlign: TextAlign.center,
                label: l10n.onboardingIncomeLabel(state.currencyCode ?? ''),
                errorText: amountErrorText(l10n, state.incomeError),
                onChanged: controller.setIncome,
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: colors.fieldFill,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 14,
                      color: colors.mutedText,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.onboardingIncomeMonthly,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            for (final (i, key) in _types.indexed) ...[
              if (i > 0) const SizedBox(width: 10),
              Expanded(
                child: _TypeTile(
                  category: state.categoryFor(key),
                  selected: state.incomeCategoryKey == key,
                  enabled: !state.incomeSaved,
                  onTap: () => controller.selectIncomeCategory(key),
                  tileKey: Key('onboarding_income_$key'),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 10),
        Center(
          child: TextButton.icon(
            key: const Key('onboarding_income_other'),
            onPressed: state.incomeSaved
                ? null
                : () =>
                      controller.selectIncomeCategory(CategoryKeys.otherIncome),
            icon: Icon(
              state.incomeCategoryKey == CategoryKeys.otherIncome
                  ? Icons.check
                  : Icons.add,
              size: 16,
            ),
            label: Text(
              state.categoryFor(CategoryKeys.otherIncome)?.name ??
                  l10n.onboardingIncomeOther,
            ),
            style: TextButton.styleFrom(foregroundColor: scheme.primary),
          ),
        ),
      ],
    );
  }
}

/// Salary, freelance or family support: name, icon and color from the data.
class _TypeTile extends StatelessWidget {
  const _TypeTile({
    required this.category,
    required this.selected,
    required this.enabled,
    required this.onTap,
    required this.tileKey,
  });

  final Category? category;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;
  final Key tileKey;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final category = this.category;
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: SelectableSurface(
        inkKey: tileKey,
        selected: selected,
        color: colors.cardFill,
        selectedColor: colors.successContainer,
        borderColor: colors.cardBorder,
        selectedBorderColor: colors.success,
        onTap: enabled ? onTap : null,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 84),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  // Not by color alone: the chosen one also shows a check.
                  selected
                      ? Icons.check_circle
                      : categoryIcon(category?.icon ?? ''),
                  size: 24,
                  color: selected
                      ? colors.onSuccessContainer
                      : scheme.onSurface,
                ),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context).categoryOrNull(category?.name) ??
                      '',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                    color: selected ? colors.onSuccessContainer : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
