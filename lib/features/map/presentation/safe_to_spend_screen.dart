import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';
import 'package:moneymap_app/features/map/presentation/map_providers.dart';

/// Where Safe to Spend comes from (mockup "11 · Safe to Spend"; spec 003,
/// RF-3): the balance minus pending recurring payments, planned savings
/// and goal contributions, as a waterfall and as a list.
class SafeToSpendScreen extends ConsumerWidget {
  const SafeToSpendScreen({this.currencyCode, super.key});

  /// The currency the Map showed; the main one when missing or unknown.
  final String? currencyCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final currencies = ref.watch(mapCurrenciesProvider);
    final currency = switch (currencies) {
      AsyncData(value: final list) when list.isNotEmpty => list.firstWhere(
        (c) => c.code == currencyCode,
        orElse: () => list.first,
      ),
      _ => null,
    };
    final overview = currency == null
        ? null
        : ref.watch(mapOverviewProvider(currency));

    Future<void> retry() async {
      ref.invalidate(mapCurrenciesProvider);
      if (currency != null) ref.invalidate(mapOverviewProvider(currency));
    }

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            Row(
              children: [
                // The mockup's `.g.ib`: a circle of glass.
                GlassCard(
                  radius: 22,
                  padding: EdgeInsets.zero,
                  child: IconButton(
                    key: const Key('safe_to_spend_back'),
                    tooltip: l10n.safeToSpendBack,
                    onPressed: () => context.canPop()
                        ? context.pop()
                        : context.go(AppRoutes.home),
                    style: IconButton.styleFrom(
                      fixedSize: const Size.square(44),
                    ),
                    icon: const Icon(Icons.chevron_left),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    l10n.safeToSpendTitle,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.7,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            ...switch ((currencies, overview)) {
              (_, AsyncData(:final value)) => _breakdown(context, value),
              (AsyncError(), _) ||
              (_, AsyncError()) => [_ErrorCard(onRetry: retry)],
              _ => const [
                Padding(
                  padding: EdgeInsets.all(48),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
            },
          ],
        ),
      ),
    );
  }

  List<Widget> _breakdown(BuildContext context, MapOverview overview) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final sts = overview.safeToSpend;
    final label = overview.currency.label;
    final dates = MaterialLocalizations.of(context);
    return [
      _Waterfall(safeToSpend: sts, label: label),
      if (sts.isNegative) ...[
        const SizedBox(height: 12),
        Text(
          l10n.mapNegative,
          key: const Key('safe_to_spend_negative'),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: scheme.error,
          ),
        ),
      ],
      const SizedBox(height: 14),
      GlassCard(
        radius: 26,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Column(
          children: [
            _Concept(
              icon: Icons.credit_card,
              tint: scheme.primary,
              label: l10n.safeToSpendBalance,
              amount: sts.currentBalance,
              symbol: label,
            ),
            _Concept(
              icon: Icons.sync,
              tint: colors.danger,
              label: l10n.safeToSpendRecurring,
              amount: sts.pendingRecurring,
              symbol: label,
              subtract: true,
            ),
            _Concept(
              icon: Icons.savings_outlined,
              tint: scheme.primary,
              label: l10n.safeToSpendPlannedSavings,
              amount: sts.plannedSavings,
              symbol: label,
              subtract: true,
              // Planned savings only exist in the main currency (RF-6).
              action: overview.currency.isMain
                  ? _SavingsAction(defined: sts.plannedSavingsDefined)
                  : null,
            ),
            _Concept(
              icon: Icons.track_changes,
              tint: colors.onWarning,
              fill: colors.warning.withValues(alpha: 0.2),
              label: l10n.safeToSpendGoals,
              amount: sts.goalContributions,
              symbol: label,
              subtract: true,
              last: true,
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      // RF-14: an estimate with its assumptions, never advice.
      Center(
        child: GlassCard(
          radius: 16,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.info_outline, size: 14, color: colors.mutedText),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  l10n.mapEstimate,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: colors.mutedText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 8),
      Text(
        l10n.safeToSpendPeriod(
          dates.formatMediumDate(sts.periodStartsOn),
          dates.formatMediumDate(sts.periodEndsOn),
        ),
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 11, color: colors.mutedText),
      ),
    ];
  }
}

/// Five bars: the balance, what each concept takes from it, and what is
/// left. Heights are ratios for the drawing; the labels are the API's.
class _Waterfall extends StatelessWidget {
  const _Waterfall({required this.safeToSpend, required this.label});

  final SafeToSpend safeToSpend;
  final String label;

  static const _chartHeight = 200.0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final sts = safeToSpend;
    double v(Money m) => m.amount.toDouble();

    final balance = v(sts.currentBalance);
    final afterRecurring = balance - v(sts.pendingRecurring);
    final afterSavings = afterRecurring - v(sts.plannedSavings);
    final free = v(sts.amount);
    final low = [0.0, afterRecurring, afterSavings, free].reduce(math.min);
    final high = math.max(balance, 0.1);
    final range = high - low;
    double y(double value) => (value - low) / range * _chartHeight;

    final freeColor = sts.isNegative ? colors.danger : colors.success;
    final freeText = sts.isNegative ? scheme.error : colors.onSuccessContainer;
    // From, to, bar color, text color, icon, amount and whether it is
    // taken away (shown as "−700", without the symbol, as in the mockup).
    final bars = [
      (
        0.0,
        balance,
        scheme.primary,
        scheme.onSurface,
        Icons.credit_card,
        sts.currentBalance,
        false,
      ),
      (
        afterRecurring,
        balance,
        colors.danger,
        scheme.error,
        Icons.sync,
        sts.pendingRecurring,
        true,
      ),
      (
        afterSavings,
        afterRecurring,
        scheme.primary,
        scheme.primary,
        Icons.savings_outlined,
        sts.plannedSavings,
        true,
      ),
      (
        free,
        afterSavings,
        colors.warning,
        colors.onWarning,
        Icons.track_changes,
        sts.goalContributions,
        true,
      ),
      (
        0.0,
        free,
        freeColor,
        freeText,
        Icons.explore_outlined,
        sts.amount,
        false,
      ),
    ];

    return GlassCard(
      radius: 30,
      padding: const EdgeInsets.fromLTRB(12, 18, 12, 14),
      child: Semantics(
        label: l10n.safeToSpendChart,
        child: Column(
          children: [
            SizedBox(
              height: _chartHeight + 36,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (from, to, color, text, _, amount, subtract)
                      in bars)
                    Expanded(
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.bottomCenter,
                        children: [
                          // The mockup's `.bar`: 44 px wide, 14 px corners.
                          Positioned(
                            bottom: y(math.min(from, to)),
                            height: math.max(4, (y(to) - y(from)).abs()),
                            width: 44,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: color,
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: math.max(y(from), y(to)) + 6,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: MoneyText(
                                amount,
                                symbol: subtract ? '' : label,
                                prefix: subtract ? '−' : '',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: text,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                for (final (_, _, _, text, icon, _, _) in bars)
                  Expanded(child: Icon(icon, size: 18, color: text)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Concept extends StatelessWidget {
  const _Concept({
    required this.icon,
    required this.tint,
    required this.label,
    required this.amount,
    required this.symbol,
    this.fill,
    this.subtract = false,
    this.action,
    this.last = false,
  });

  final IconData icon;
  final Color tint;

  /// The tile behind the icon; [tint] at 14 % unless given.
  final Color? fill;
  final String label;
  final Money amount;
  final String symbol;
  final bool subtract;
  final Widget? action;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return Container(
      constraints: const BoxConstraints(minHeight: 54),
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: last ? null : Border(bottom: BorderSide(color: colors.divider)),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: fill ?? tint.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, size: 16, color: tint),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
          ),
          ?action,
          const SizedBox(width: 6),
          // Large text: the amount shrinks before the row breaks.
          Flexible(
            // Tight: the amount sits on the right even when it is short.
            fit: FlexFit.tight,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: MoneyText(
                amount,
                symbol: symbol,
                prefix: subtract ? '−' : '',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// RF-4: planned savings never set are offered to define; once set, they
/// can be edited. Both open "Moneda y ahorro".
class _SavingsAction extends StatelessWidget {
  const _SavingsAction({required this.defined});

  final bool defined;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void open() => context.push(AppRoutes.settingsMoney);
    if (!defined) {
      return TextButton(
        key: const Key('safe_to_spend_define_savings'),
        onPressed: open,
        child: Text(l10n.safeToSpendDefineSavings),
      );
    }
    return IconButton(
      key: const Key('safe_to_spend_edit_savings'),
      tooltip: l10n.safeToSpendEditSavings,
      onPressed: open,
      iconSize: 16,
      color: context.moneyMapColors.mutedText,
      icon: const Icon(Icons.edit_outlined),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GlassCard(
      key: const Key('safe_to_spend_error'),
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.mapError,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            buttonKey: const Key('safe_to_spend_retry'),
            label: l10n.mapRetry,
            height: 48,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}
