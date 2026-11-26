import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/billing/domain/plan.dart';
import 'package:moneymap_app/features/billing/presentation/plans_providers.dart';

/// Shows [child] while the plan still allows [featureKey] (MM-187); once
/// its limit is reached, the [PlanLimitCard] instead, so nobody fills a
/// form the API would refuse. While the plan loads or if it fails, [child]:
/// the API still answers `plan_limit`.
class PlanGate extends ConsumerWidget {
  const PlanGate({
    required this.featureKey,
    required this.child,
    this.enabled = true,
    super.key,
  });

  final String featureKey;
  final Widget child;

  /// False skips the check (editing what already exists).
  final bool enabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!enabled) return child;
    final feature = ref.watch(myPlanProvider).value?.feature(featureKey);
    if (feature != null && feature.isFull) {
      return PlanLimitCard(feature: feature);
    }
    return child;
  }
}

/// "Llegaste al límite de tu plan": the feature, how much is used and the
/// way to Planes.
class PlanLimitCard extends StatelessWidget {
  const PlanLimitCard({required this.feature, super.key});

  final PlanFeature feature;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    return GlassCard(
      key: Key('plan_limit_${feature.key}'),
      radius: 26,
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: scheme.primary.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(Icons.lock_outline, color: scheme.primary),
          ),
          const SizedBox(height: 12),
          Semantics(
            header: true,
            child: Text(
              l10n.planLimitTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.planLimitBody(
              l10n.feature(feature.key, feature.description),
              feature.used ?? 0,
              feature.limit ?? 0,
            ),
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.mutedText),
          ),
          const SizedBox(height: 16),
          PrimaryButton(
            buttonKey: const Key('plan_limit_see_plans'),
            label: l10n.planLimitSeePlans,
            onPressed: () => context.push(AppRoutes.settingsPlans),
          ),
        ],
      ),
    );
  }
}
