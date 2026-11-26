import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/app/widgets/segmented_choice.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/forecast/domain/forecast.dart';
import 'package:moneymap_app/features/forecast/presentation/forecast_providers.dart';
import 'package:moneymap_app/features/forecast/presentation/widgets/forecast_chart.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

/// "13 nov": the day and the short month, without the dot.
String forecastDay(BuildContext context, DateTime day) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return DateFormat('d MMM', locale).format(day).replaceAll('.', '');
}

/// The mockup "Forecast": the balance of one currency in 30, 60 and 90
/// days, and the assumptions it comes from (backend spec 010). An
/// estimate, never a recommendation.
class ForecastScreen extends ConsumerStatefulWidget {
  const ForecastScreen({this.currencyCode, super.key});

  /// The currency the Map showed; the main one when missing.
  final String? currencyCode;

  @override
  ConsumerState<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends ConsumerState<ForecastScreen> {
  String? _code;
  int _days = 30;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(accountsOverviewProvider);
    final currencies = <CurrencyInfo>[
      for (final (currency, _)
          in overview.value?.byCurrency ?? const <(CurrencyInfo, Object)>[])
        currency,
    ];
    final currency = currencies.isEmpty
        ? null
        : currencies.firstWhere(
            (c) => c.code == (_code ?? widget.currencyCode),
            orElse: () => currencies.first,
          );
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: l10n.forecastTitle,
              backKey: const Key('forecast_back'),
            ),
            const SizedBox(height: 14),
            if (currencies.length > 1) ...[
              Wrap(
                spacing: 8,
                children: [
                  for (final c in currencies)
                    ChoiceChip(
                      key: Key('forecast_currency_${c.code}'),
                      label: Text(c.code),
                      selected: c.code == currency!.code,
                      onSelected: (_) => setState(() => _code = c.code),
                    ),
                ],
              ),
              const SizedBox(height: 14),
            ],
            SegmentedChoice<int>(
              label: l10n.forecastHorizons,
              options: [
                for (final days in const [30, 60, 90])
                  SegmentOption(days, l10n.forecastDays(days)),
              ],
              selected: _days,
              onChanged: (days) => setState(() => _days = days),
            ),
            const SizedBox(height: 14),
            ...switch (overview) {
              AsyncError(:final error) => [_retry(l10n, error)],
              AsyncData() when currency == null => [
                Text(l10n.forecastNoAccounts, textAlign: TextAlign.center),
              ],
              AsyncData() => _forecast(context, currency!),
              _ => const [LoadingBlock()],
            },
          ],
        ),
      ),
    );
  }

  List<Widget> _forecast(BuildContext context, CurrencyInfo currency) {
    final l10n = AppLocalizations.of(context);
    final label = ref
        .watch(accountsOverviewProvider)
        .requireValue
        .catalog
        .labelOf(currency.code);
    final key = (currency.code, currency.decimals);
    return switch (ref.watch(forecastProvider(key))) {
      AsyncData(:final value) when value.points.isNotEmpty => [
        _Projection(forecast: value, days: _days, label: label),
        const SizedBox(height: 12),
        _Assumptions(forecast: value, label: label),
        if (value.goesNegativeOn case final day?) ...[
          const SizedBox(height: 12),
          _Note(
            key: const Key('forecast_negative'),
            icon: Icons.warning_amber_rounded,
            text: l10n.forecastGoesNegative(forecastDay(context, day)),
            warning: true,
          ),
        ],
        // RF-6: the app says the estimate gets better with more history.
        if (value.limitedHistory) ...[
          const SizedBox(height: 12),
          _Note(
            key: const Key('forecast_limited'),
            icon: Icons.info_outline,
            text: l10n.forecastLimitedHistory,
          ),
        ],
        const SizedBox(height: 12),
        Text(
          l10n.forecastFootnote,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: context.moneyMapColors.mutedText,
          ),
        ),
      ],
      AsyncError(:final error) => [_retry(l10n, error, key)],
      _ => const [LoadingBlock()],
    };
  }

  Widget _retry(AppLocalizations l10n, Object error, [ForecastKey? key]) =>
      RetryCard(
        message: accountErrorText(l10n, error),
        retryKey: const Key('forecast_retry'),
        onRetry: () {
          ref.invalidate(accountsOverviewProvider);
          if (key != null) ref.invalidate(forecastProvider(key));
        },
      );
}

/// "Al 20 nov tendrás Bs 3.000", how much that is over today, and the line
/// from today to 90 days with the picked horizon marked.
class _Projection extends ConsumerWidget {
  const _Projection({
    required this.forecast,
    required this.days,
    required this.label,
  });

  final Forecast forecast;
  final int days;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final hidden = ref.watch(amountsHiddenProvider);
    String amount(Money money) => hidden
        ? l10n.moneyHidden
        : MoneyFormat.withSymbol(money, label, dropZeroDecimals: true);

    final point = forecast.at(days);
    final delta = Money(
      point.balance.amount - forecast.balance.amount,
      forecast.currency,
      decimals: point.balance.decimals,
    );
    final up = !delta.isNegative;
    final tint = up ? colors.onSuccessContainer : scheme.error;
    final line = up ? colors.success : scheme.error;
    final index = forecast.points.indexOf(point) + 1;

    return GlassCard(
      key: const Key('forecast_projection'),
      radius: 30,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.forecastOnDate(forecastDay(context, point.on)),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colors.mutedText,
            ),
          ),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            children: [
              MoneyText(
                point.balance,
                key: const Key('forecast_value'),
                symbol: label,
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.6,
                  color: point.balance.isNegative ? scheme.error : null,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    up ? Icons.trending_up : Icons.trending_down,
                    size: 15,
                    color: tint,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      l10n.forecastVsToday(
                        hidden
                            ? l10n.moneyHidden
                            : '${up ? '+' : ''}${amount(delta)}',
                      ),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: tint,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          ForecastChart(
            lines: [
              ForecastLine([
                forecast.balance.amount,
                for (final p in forecast.points) p.balance.amount,
              ], color: line),
            ],
            labels: [
              l10n.forecastToday,
              for (final p in forecast.points) '${p.days}',
            ],
            highlight: index,
            semanticsLabel: l10n.forecastChartSemantics(
              amount(forecast.balance),
              amount(forecast.at(30).balance),
              amount(forecast.at(60).balance),
              amount(forecast.at(90).balance),
            ),
          ),
        ],
      ),
    );
  }
}

/// "De dónde sale": the assumptions the API used (RF-5), a month of each.
/// Never multiplied here: the projected balance above is the API's.
class _Assumptions extends StatelessWidget {
  const _Assumptions({required this.forecast, required this.label});

  final Forecast forecast;
  final String label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final rows = [
      (
        Icons.account_balance_wallet_outlined,
        scheme.primary,
        l10n.forecastRowBalance,
        l10n.forecastRowBalanceSub,
        forecast.balance,
        '',
      ),
      (
        Icons.north_east,
        colors.success,
        l10n.forecastRowIncome,
        l10n.forecastRowIncomeSub,
        forecast.recurringIncome,
        '+',
      ),
      (
        Icons.autorenew,
        colors.danger,
        l10n.forecastRowExpenses,
        l10n.forecastRowExpensesSub,
        forecast.recurringExpenses,
        '−',
      ),
      (
        Icons.track_changes,
        colors.warning,
        l10n.forecastRowGoals,
        l10n.forecastRowGoalsSub,
        forecast.goalContributions,
        '−',
      ),
      (
        Icons.shopping_cart_outlined,
        colors.danger,
        l10n.forecastRowVariable,
        l10n.forecastRowVariableSub(forecast.historyMonths),
        forecast.variableSpending,
        '−',
      ),
    ];
    final caption = TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.9,
      color: colors.mutedText,
    );
    return GlassCard(
      key: const Key('forecast_assumptions'),
      radius: 26,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.forecastAssumptionsTitle, style: caption),
              ),
              Text(l10n.forecastEvery30, style: caption),
            ],
          ),
          for (final (i, (icon, tint, name, sub, money, sign)) in rows.indexed)
            Container(
              constraints: const BoxConstraints(minHeight: 50),
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                border: i == rows.length - 1
                    ? null
                    : Border(bottom: BorderSide(color: colors.divider)),
              ),
              child: MergeSemantics(
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: tint.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(icon, size: 15, color: tint),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            sub,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: colors.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    MoneyText(
                      money,
                      symbol: label,
                      prefix: money.amount == Decimal.zero ? '' : sign,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: switch (sign) {
                          '+' => colors.onSuccessContainer,
                          '−' => scheme.error,
                          _ => null,
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({
    required this.icon,
    required this.text,
    this.warning = false,
    super.key,
  });

  final IconData icon;
  final String text;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final tint = warning ? colors.onWarning : colors.mutedText;
    return GlassCard(
      radius: 20,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: warning ? colors.warning : tint),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: tint,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
