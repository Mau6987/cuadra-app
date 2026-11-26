import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';
import 'package:moneymap_app/features/map/presentation/map_providers.dart';
import 'package:moneymap_app/features/map/presentation/widgets/map_section_card.dart';

/// "Money Flow" of the web Map: the month's income and how it splits into
/// Necesidades, Estilo de vida, Metas and Disponible (spec 004, RF-6), as
/// the API sends them. Hidden while it loads or if it fails.
class MoneyFlowCard extends ConsumerWidget {
  const MoneyFlowCard({required this.currency, super.key});

  final MapCurrency currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flow = ref.watch(mapMoneyFlowProvider(currency)).value;
    if (flow == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    // The group colors are the app's, not the API's (spec 004).
    final rows = [
      (l10n.mapFlowNeeds, flow.needs, scheme.primary),
      (l10n.mapFlowLifestyle, flow.lifestyle, colors.warning),
      (l10n.mapFlowGoals, flow.goals, scheme.primary.withValues(alpha: 0.45)),
      (l10n.mapFlowAvailable, flow.available, colors.success),
    ];
    return MapSectionCard(
      key: const Key('map_money_flow'),
      icon: Icons.account_tree_outlined,
      title: l10n.mapFlowTitle,
      // Spec 004, RF-17: Money Flow opens in the currency the Map shows.
      onTap: () =>
          context.push('${AppRoutes.moneyFlow}?currency=${currency.code}'),
      trailing: MoneyText(
        flow.income,
        symbol: currency.label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: colors.mutedText,
        ),
      ),
      child: Column(
        children: [
          for (final (i, (label, amount, color)) in rows.indexed) ...[
            if (i > 0) const SizedBox(height: 12),
            _FlowRow(
              label: label,
              amount: amount,
              share: flow.shareOf(amount),
              color: color,
              symbol: currency.label,
            ),
          ],
        ],
      ),
    );
  }
}

class _FlowRow extends StatelessWidget {
  const _FlowRow({
    required this.label,
    required this.amount,
    required this.share,
    required this.color,
    required this.symbol,
  });

  final String label;
  final Money amount;
  final double share;
  final Color color;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return MergeSemantics(
      child: Row(
        children: [
          SizedBox(
            width: 96,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Stack(
                children: [
                  Container(height: 10, color: colors.fieldFill),
                  FractionallySizedBox(
                    widthFactor: share,
                    child: Container(height: 10, color: color),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            // Tight: the amount sits on the right even when it is short.
            fit: FlexFit.tight,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: MoneyText(
                amount,
                symbol: symbol,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  // Disponible below zero: spent more than came in.
                  color: amount.isNegative
                      ? Theme.of(context).colorScheme.error
                      : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
