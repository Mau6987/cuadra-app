import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/secondary_button.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_scaffold.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_widgets.dart';

/// "¿Cada cuánto planificas?" (mockup Onb-Periodo): weekly, every two weeks
/// or monthly. "Omitir ingreso y gastos" saves the period and goes straight
/// to the result, skipping both optional steps at once.
class OnboardingPeriodScreen extends ConsumerWidget {
  const OnboardingPeriodScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);

    Future<void> next({required bool skipRest}) async {
      final ok = !skipRest || await controller.complete();
      if (!context.mounted) return;
      if (_missingStep(ref)) {
        await resumeAtMissingStep(context, ref);
        return;
      }
      if (ok) {
        context.go(
          AppRoutes.onboardingStep(
            skipRest ? OnboardingStep.ready : OnboardingStep.income,
          ),
        );
      }
    }

    return OnboardingScaffold(
      step: OnboardingStep.period,
      title: l10n.onboardingPeriodTitle,
      subtitle: l10n.onboardingPeriodSubtitle,
      onBack: state.saving
          ? null
          : () => context.go(AppRoutes.onboardingStep(OnboardingStep.accounts)),
      error: state.errorCode == null
          ? null
          : onboardingErrorText(l10n, state.errorCode!),
      actions: [
        PrimaryButton(
          buttonKey: const Key('onboarding_period_continue'),
          label: l10n.onboardingContinue,
          busy: state.saving,
          height: 56,
          onPressed: state.saving ? null : () => next(skipRest: false),
        ),
        SecondaryButton(
          buttonKey: const Key('onboarding_period_skip'),
          label: l10n.onboardingSkipIncomeAndExpenses,
          onPressed: state.saving ? null : () => next(skipRest: true),
        ),
      ],
      children: [
        for (final period in PeriodType.values) ...[
          if (period != PeriodType.values.first) const SizedBox(height: 10),
          _PeriodOption(
            period: period,
            selected: state.periodType == period,
            onTap: state.saving ? null : () => controller.selectPeriod(period),
          ),
        ],
      ],
    );
  }
}

class _PeriodOption extends StatelessWidget {
  const _PeriodOption({
    required this.period,
    required this.selected,
    required this.onTap,
  });

  final PeriodType period;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    final (label, detail, icon) = switch (period) {
      PeriodType.weekly => (
        l10n.onboardingPeriodWeekly,
        l10n.onboardingPeriodWeeklyDetail,
        Icons.view_week_outlined,
      ),
      PeriodType.semiMonthly => (
        l10n.onboardingPeriodSemiMonthly,
        l10n.onboardingPeriodSemiMonthlyDetail,
        Icons.date_range_outlined,
      ),
      PeriodType.monthly => (
        l10n.onboardingPeriodMonthly,
        l10n.onboardingPeriodMonthlyDetail,
        Icons.calendar_month_outlined,
      ),
    };

    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      label: '$label, $detail',
      excludeSemantics: true,
      child: SelectableSurface(
        inkKey: Key('onboarding_period_${period.name}'),
        selected: selected,
        color: colors.cardFill,
        selectedColor: scheme.primary.withValues(alpha: 0.06),
        borderColor: colors.cardBorder,
        selectedBorderColor: scheme.primary,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              AnimatedContainer(
                duration: SelectableSurface.duration,
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: selected
                      ? scheme.primary
                      : scheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  size: 22,
                  color: selected ? scheme.onPrimary : scheme.primary,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      detail,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              AnimatedContainer(
                duration: SelectableSurface.duration,
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected
                        ? scheme.primary
                        : colors.mutedText.withValues(alpha: 0.5),
                    width: selected ? 7 : 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The API refused to close the onboarding because a step is missing.
bool _missingStep(WidgetRef ref) =>
    ref.read(onboardingControllerProvider).errorCode ==
    ApiException.onboardingIncomplete;
