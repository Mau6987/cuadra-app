import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/money_flow/domain/money_flow.dart';
import 'package:moneymap_app/features/money_flow/presentation/widgets/money_flow_bands.dart';

/// The color of each group, the same as the Map's Money Flow card.
Color moneyFlowColor(BuildContext context, MoneyFlowGroup group) =>
    group == MoneyFlowGroup.needs
    ? Theme.of(context).colorScheme.primary
    : context.moneyMapColors.warning;

/// The mockup "Money Flow": Ingresos on top and its bar on the left,
/// flowing into Necesidades, Estilo de vida, Metas and Disponible on the
/// right, each band as wide as its share. A node in zero still shows,
/// with its zero (RF-13).
class MoneyFlowChart extends StatelessWidget {
  const MoneyFlowChart({
    required this.report,
    required this.label,
    required this.selected,
    required this.onGroup,
    super.key,
  });

  final MoneyFlowReport report;
  final String label;
  final MoneyFlowGroup selected;
  final ValueChanged<MoneyFlowGroup> onGroup;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final nodes = report.nodes;
    final available = nodes.available.isNegative
        ? scheme.error
        : colors.success;
    final items = [
      MoneyFlowItem(
        key: const Key('money_flow_needs'),
        title: l10n.moneyFlowNeeds,
        amount: nodes.needs,
        share: nodes.shareOf(nodes.needs),
        color: moneyFlowColor(context, MoneyFlowGroup.needs),
        icon: Icons.home_outlined,
        selected: selected == MoneyFlowGroup.needs,
        onTap: () => onGroup(MoneyFlowGroup.needs),
      ),
      MoneyFlowItem(
        key: const Key('money_flow_lifestyle'),
        title: l10n.moneyFlowLifestyle,
        amount: nodes.lifestyle,
        share: nodes.shareOf(nodes.lifestyle),
        color: moneyFlowColor(context, MoneyFlowGroup.lifestyle),
        icon: Icons.auto_awesome_outlined,
        selected: selected == MoneyFlowGroup.lifestyle,
        onTap: () => onGroup(MoneyFlowGroup.lifestyle),
      ),
      MoneyFlowItem(
        key: const Key('money_flow_goals'),
        title: l10n.moneyFlowGoals,
        amount: nodes.goals,
        share: nodes.shareOf(nodes.goals),
        color: scheme.primary.withValues(alpha: 0.45),
        icon: Icons.track_changes,
        onTap: () => context.go(AppRoutes.goals),
      ),
      MoneyFlowItem(
        key: const Key('money_flow_available'),
        title: l10n.moneyFlowAvailable,
        amount: nodes.available,
        share: nodes.shareOf(nodes.available),
        color: available,
        icon: Icons.credit_card,
        onTap: () => context.push(AppRoutes.safeToSpend),
      ),
    ];
    return GlassCard(
      radius: 30,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            key: const Key('money_flow_income'),
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: scheme.onSurface,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.south_west, size: 15, color: scheme.surface),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: MoneyText(
                    nodes.income,
                    symbol: label,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                l10n.moneyFlowIncome,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.mutedText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          MoneyFlowBands(items: items, label: label, income: scheme.onSurface),
        ],
      ),
    );
  }
}
