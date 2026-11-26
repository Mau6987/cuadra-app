import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/map/presentation/widgets/currency_color.dart';
import 'package:moneymap_app/features/map/presentation/widgets/safe_to_spend_card.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_scaffold.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_widgets.dart';

/// "Your MoneyMap is ready" (mockup 05f; spec 007, RF-7, RF-8, RF-20 and
/// RF-21): the Map's Safe to Spend card with Ingresos, Comprometido and
/// Safe to Spend, as the API calculated them (BUG-048). Goals and budgets
/// come later, from their own screens.
class OnboardingReadyScreen extends ConsumerStatefulWidget {
  const OnboardingReadyScreen({super.key});

  @override
  ConsumerState<OnboardingReadyScreen> createState() =>
      _OnboardingReadyScreenState();
}

class _OnboardingReadyScreenState extends ConsumerState<OnboardingReadyScreen> {
  @override
  void initState() {
    super.initState();
    // Resumed straight here (RF-10): the summary still has to be asked for.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (ref.read(onboardingControllerProvider).summary == null) {
        await ref.read(onboardingControllerProvider.notifier).complete();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final state = ref.watch(onboardingControllerProvider);
    final summary = state.summary;
    final controller = ref.read(onboardingControllerProvider.notifier);
    void goHome() => context.go(AppRoutes.home);

    return OnboardingScaffold(
      step: OnboardingStep.ready,
      title: l10n.onboardingReadyTitle,
      centerTitle: true,
      error: state.errorCode == null
          ? null
          : onboardingErrorText(l10n, state.errorCode!),
      actions: [
        if (summary == null && state.errorCode != null)
          PrimaryButton(
            buttonKey: const Key('onboarding_ready_retry'),
            label: l10n.onboardingRetry,
            busy: state.saving,
            onPressed: state.saving ? null : controller.complete,
          )
        else ...[
          PrimaryButton(
            buttonKey: const Key('onboarding_first_expense'),
            label: '+  ${l10n.onboardingFirstExpense}',
            height: 56,
            onPressed: summary == null ? null : goHome,
          ),
          Center(
            child: TextButton(
              key: const Key('onboarding_go_to_map'),
              onPressed: summary == null ? null : goHome,
              child: Text(l10n.onboardingGoToMap),
            ),
          ),
        ],
      ],
      children: [
        if (summary == null)
          const Padding(
            padding: EdgeInsets.all(48),
            child: Center(child: CircularProgressIndicator()),
          )
        else ...[
          const SizedBox(height: 8),
          // BUG-048: the same Safe to Spend card the Map shows (app #88 to
          // #90), so the first look already matches what comes next.
          SafeToSpendCard(
            key: const Key('onboarding_safe_to_spend'),
            total: summary.balance,
            payables: summary.committed,
            symbol: state.symbol,
            // The main currency: the first color of the Map's rings.
            color: currencyColor(context, 0),
            totalKey: const Key('onboarding_total'),
            stats: [
              SafeToSpendStat(
                icon: Icons.south_west,
                tint: colors.success,
                label: l10n.onboardingIncome,
                child: MoneyText(
                  summary.income,
                  symbol: state.symbol,
                  prefix: '+',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              SafeToSpendStat(
                icon: Icons.receipt_long_outlined,
                tint: colors.danger,
                label: l10n.onboardingCommitted,
                child: MoneyText(
                  summary.committed,
                  symbol: state.symbol,
                  prefix: '−',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              SafeToSpendStat(
                icon: Icons.explore_outlined,
                tint: scheme.primary,
                label: l10n.onboardingSafeToSpend,
                child: MoneyText(
                  summary.safeToSpend,
                  key: const Key('onboarding_safe_amount'),
                  symbol: state.symbol,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: summary.safeToSpend.isNegative ? scheme.error : null,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              _LaterChip(
                icon: Icons.track_changes,
                label: l10n.onboardingGoalsLater,
                color: scheme.primary,
              ),
              _LaterChip(
                icon: Icons.pie_chart_outline,
                label: l10n.onboardingBudgetsLater,
                color: colors.onSuccessContainer,
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _LaterChip extends StatelessWidget {
  const _LaterChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colors.cardFill,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: colors.cardBorder),
        boxShadow: colors.cardShadows,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
