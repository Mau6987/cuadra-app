import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/forecast/presentation/forecast_screen.dart';
import 'package:moneymap_app/features/forecast/presentation/widgets/forecast_chart.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';
import 'package:moneymap_app/features/map/presentation/map_providers.dart';
import 'package:moneymap_app/features/map/presentation/widgets/map_section_card.dart';

/// "En 30 días" of the mockup "10 · Map": the balance the API projects for
/// 30 days, its line and what comes in and goes out. Hidden while it loads
/// or if it fails: the Map does not depend on it.
class ForecastCard extends ConsumerWidget {
  const ForecastCard({required this.currency, super.key});

  final MapCurrency currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final forecast = ref.watch(mapForecastProvider(currency)).value;
    if (forecast == null || forecast.points.isEmpty) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final point = forecast.at(30);
    final down = point.balance.amount < forecast.balance.amount;
    return Semantics(
      button: true,
      label: l10n.mapForecastOpen,
      child: MapSectionCard(
        key: const Key('map_forecast'),
        onTap: () =>
            context.push('${AppRoutes.forecast}?currency=${currency.code}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.trending_up,
                            size: 14,
                            color: colors.mutedText,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              l10n.mapForecastTitle(
                                forecastDay(context, point.on),
                              ),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: colors.mutedText,
                              ),
                            ),
                          ),
                        ],
                      ),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: MoneyText(
                          point.balance,
                          key: const Key('map_forecast_amount'),
                          symbol: currency.label,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: point.balance.isNegative
                                ? scheme.error
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 110,
                  child: ExcludeSemantics(
                    child: ForecastChart(
                      height: 40,
                      lines: [
                        ForecastLine([
                          forecast.balance.amount,
                          for (final p in forecast.points) p.balance.amount,
                        ], color: down ? scheme.error : colors.success),
                      ],
                      labels: const [],
                      semanticsLabel: '',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              spacing: 6,
              children: [
                _Tile(
                  label: l10n.mapForecastToday,
                  money: forecast.balance,
                  symbol: currency.label,
                  fill: colors.divider.withValues(alpha: 0.5),
                ),
                _Tile(
                  label: l10n.mapForecastIncome,
                  money: forecast.recurringIncome,
                  symbol: currency.label,
                  prefix: '+',
                  fill: colors.success.withValues(alpha: 0.1),
                  ink: colors.onSuccessContainer,
                ),
                _Tile(
                  label: l10n.mapForecastExpenses,
                  money: forecast.recurringExpenses,
                  symbol: currency.label,
                  prefix: '−',
                  fill: colors.danger.withValues(alpha: 0.1),
                  ink: scheme.error,
                ),
              ],
            ),
            // Pedido de QA (2026-10-30): the projection also takes off the
            // everyday spending, which the tiles do not show; and with little
            // history it says the estimate is rough.
            if (forecast.variableSpending.amount > Decimal.zero) ...[
              const SizedBox(height: 8),
              Wrap(
                key: const Key('map_forecast_variable'),
                spacing: 4,
                children: [
                  Text(
                    l10n.mapForecastVariable,
                    style: TextStyle(fontSize: 12, color: colors.mutedText),
                  ),
                  MoneyText(
                    forecast.variableSpending,
                    symbol: currency.label,
                    prefix: '−',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: colors.mutedText,
                    ),
                  ),
                ],
              ),
            ],
            if (forecast.limitedHistory) ...[
              const SizedBox(height: 6),
              Text(
                l10n.forecastLimitedHistory,
                key: const Key('map_forecast_limited'),
                style: TextStyle(fontSize: 12, color: colors.mutedText),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.label,
    required this.money,
    required this.symbol,
    required this.fill,
    this.prefix = '',
    this.ink,
  });

  final String label;
  final Money money;
  final String symbol;
  final String prefix;
  final Color fill;
  final Color? ink;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(12),
        ),
        child: MergeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: colors.mutedText,
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: MoneyText(
                  money,
                  symbol: symbol,
                  prefix: money.amount == Decimal.zero ? '' : prefix,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: ink,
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
