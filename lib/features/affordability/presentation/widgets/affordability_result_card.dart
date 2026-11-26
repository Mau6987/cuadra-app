import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/affordability/domain/affordability.dart';
import 'package:moneymap_app/features/affordability/presentation/widgets/affordability_curve.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

/// The answer of Can I Afford It? (PRD §6.13): whether it fits, what is
/// available after income and expenses, when it could be bought and what the
/// goals would lose. It informs, it never decides (spec 005, RF-11 to RF-15).
class AffordabilityResultCard extends ConsumerWidget {
  const AffordabilityResultCard({
    required this.result,
    required this.symbol,
    super.key,
  });

  final AffordabilityResult result;
  final String symbol;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final hidden = ref.watch(amountsHiddenProvider);
    // Amounts inside sentences hide like MoneyText does (RF-17).
    String amount(Money money) => hidden
        ? l10n.moneyHidden
        : MoneyFormat.withSymbol(money, symbol, dropZeroDecimals: true);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final day = DateFormat('d MMM', locale);
    final month = DateFormat('MMMM y', locale);
    final shortMonth = DateFormat('MMM y', locale);

    final fits = result.verdict == AffordabilityVerdict.affordable;
    final accent = fits ? colors.success : colors.warning;
    final estimatedOn = result.estimatedOn;
    final missing = Money(
      -result.availableAfter.amount,
      result.amount.currency,
      decimals: result.amount.decimals,
    );
    final (title, subtitle) = switch (result.verdict) {
      AffordabilityVerdict.affordable => (
        l10n.affordYesTitle,
        l10n.affordYesLeft(amount(result.availableAfter)),
      ),
      AffordabilityVerdict.notYet => (
        l10n.affordNotYetTitle,
        l10n.affordNotYetMissing(amount(missing)),
      ),
    };

    return GlassCard(
      key: const Key('afford_result'),
      child: Semantics(
        liveRegion: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: accent.withValues(alpha: 0.18),
                  child: Icon(
                    fits ? Icons.check_rounded : Icons.warning_amber_rounded,
                    color: accent,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: fits ? colors.mutedText : colors.onWarning,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _Breakdown(result: result, symbol: symbol),
            if (!fits) ...[
              const SizedBox(height: 12),
              _Note(
                icon: Icons.calendar_month_outlined,
                text: estimatedOn == null
                    ? l10n.affordNotYetNoSurplus
                    : l10n.affordNotYetWhen(month.format(estimatedOn)),
              ),
              if (estimatedOn != null && result.projection.length >= 2) ...[
                const SizedBox(height: 10),
                AffordabilityCurve(
                  values: [
                    for (final point in result.projection) point.balance,
                  ],
                  amount: result.amount,
                  startLabel: l10n.affordCurveToday,
                  endLabel: shortMonth.format(estimatedOn),
                  savingsLabel: l10n.affordCurveSavings,
                  priceLabel: l10n.affordCurvePrice,
                  semanticsLabel: l10n.affordCurveSemantics(
                    amount(result.monthlySurplus),
                    amount(result.amount),
                    month.format(estimatedOn),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.affordCurveNote,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10, color: colors.mutedText),
                ),
              ],
              if (result.goalImpacts.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  l10n.affordGoalsInfo,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: colors.mutedText,
                  ),
                ),
                for (final impact in result.goalImpacts)
                  _GoalRow(impact: impact, amount: amount(impact.amount)),
              ],
            ],
            if (result.limitedHistory) ...[
              const SizedBox(height: 10),
              _Note(icon: Icons.info_outline, text: l10n.affordLimitedHistory),
            ],
            const SizedBox(height: 14),
            _Monthly(
              result: result,
              symbol: symbol,
              period: l10n.affordPeriod(
                day.format(result.periodStartsOn).replaceAll('.', ''),
                day.format(result.periodEndsOn).replaceAll('.', ''),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The whole sum behind the available amount: balance, bills, savings, goals,
/// the income still to come and the variable spending left.
class _Breakdown extends StatelessWidget {
  const _Breakdown({required this.result, required this.symbol});

  final AffordabilityResult result;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final breakdown = result.breakdown;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.affordAvailable,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                fit: FlexFit.tight,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: MoneyText(
                    result.available,
                    key: const Key('afford_available'),
                    symbol: symbol,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          _BreakdownRow(
            label: l10n.affordBalance,
            amount: breakdown.currentBalance,
            symbol: symbol,
          ),
          _BreakdownRow(
            label: l10n.affordPending,
            amount: breakdown.pendingRecurring,
            symbol: symbol,
            prefix: '−',
          ),
          _BreakdownRow(
            label: l10n.affordPlannedSavings,
            amount: breakdown.plannedSavings,
            symbol: symbol,
            prefix: '−',
          ),
          _BreakdownRow(
            label: l10n.affordGoalContributions,
            amount: breakdown.goalContributions,
            symbol: symbol,
            prefix: '−',
          ),
          Divider(height: 12, color: colors.divider),
          _BreakdownRow(
            label: l10n.affordSafeToSpend,
            amount: result.safeToSpend,
            symbol: symbol,
            bold: true,
          ),
          _BreakdownRow(
            label: l10n.affordIncomeInPeriod,
            amount: result.incomeInPeriod,
            symbol: symbol,
            prefix: '+',
          ),
          _BreakdownRow(
            label: l10n.affordVariableLeft,
            amount: result.remainingVariableSpending,
            symbol: symbol,
            prefix: '−',
          ),
          const SizedBox(height: 4),
          Text(
            l10n.affordBreakdownNote,
            style: TextStyle(fontSize: 10, color: colors.mutedText),
          ),
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({
    required this.label,
    required this.amount,
    required this.symbol,
    this.prefix = '',
    this.bold = false,
  });

  final String label;
  final Money amount;
  final String symbol;
  final String prefix;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.5),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
                color: bold ? colors.onSuccessContainer : colors.mutedText,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            fit: FlexFit.tight,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: MoneyText(
                amount,
                symbol: symbol,
                prefix: prefix,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
                  color: bold ? colors.onSuccessContainer : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The month behind the estimate: income, expenses, goals, savings and what is
/// left. It is what answers "how are my monthly expenses counted?".
class _Monthly extends StatelessWidget {
  const _Monthly({
    required this.result,
    required this.symbol,
    required this.period,
  });

  final AffordabilityResult result;
  final String symbol;
  final String period;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colors.divider.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.affordMonthly,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  period,
                  textAlign: TextAlign.end,
                  style: TextStyle(fontSize: 10, color: colors.mutedText),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          _BreakdownRow(
            label: l10n.affordMonthlyIncome,
            amount: result.monthlyIncome,
            symbol: symbol,
            prefix: '+',
          ),
          _BreakdownRow(
            label: l10n.affordMonthlyExpenses,
            amount: result.monthlyExpenses,
            symbol: symbol,
            prefix: '−',
          ),
          _BreakdownRow(
            label: l10n.affordMonthlyGoals,
            amount: result.monthlyGoals,
            symbol: symbol,
            prefix: '−',
          ),
          _BreakdownRow(
            label: l10n.affordMonthlySavings,
            amount: result.monthlyPlannedSavings,
            symbol: symbol,
            prefix: '−',
          ),
          Divider(height: 12, color: colors.divider),
          _BreakdownRow(
            label: l10n.affordMonthlySurplus,
            amount: result.monthlySurplus,
            symbol: symbol,
            bold: true,
          ),
          const SizedBox(height: 4),
          Text(
            l10n.affordEstimate,
            style: TextStyle(fontSize: 10, color: colors.mutedText),
          ),
        ],
      ),
    );
  }
}

class _GoalRow extends StatelessWidget {
  const _GoalRow({required this.impact, required this.amount});

  final GoalImpact impact;
  final String amount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final delay = impact.delayMonths;
    return Padding(
      key: Key('afford_goal_${impact.goalId}'),
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Icon(Icons.flag_outlined, size: 20, color: colors.mutedText),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  impact.name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  amount,
                  style: TextStyle(fontSize: 12, color: colors.mutedText),
                ),
              ],
            ),
          ),
          Flexible(
            child: Text(
              delay == null
                  ? l10n.affordGoalNoPace
                  : l10n.affordGoalDelay(delay),
              textAlign: TextAlign.end,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: delay != null && delay > 0
                    ? colors.danger
                    : colors.mutedText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: scheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
