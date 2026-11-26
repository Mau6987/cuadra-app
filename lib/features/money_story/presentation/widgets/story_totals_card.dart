import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/money_story/domain/money_story.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

/// What came in, what went out and what was saved, with the saving rate in
/// a ring (spec 006, RF-1). Amounts hide in private mode.
class StoryTotalsCard extends ConsumerWidget {
  const StoryTotalsCard({required this.story, required this.symbol, super.key});

  final MoneyStory story;
  final String symbol;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final hidden = ref.watch(amountsHiddenProvider);
    final percent = story.savingsPercent;
    final rate = hidden || percent == null ? '—' : '$percent %';
    return GlassCard(
      key: const Key('story_totals'),
      child: Row(
        children: [
          Semantics(
            label: l10n.storyRateLabel(rate),
            excludeSemantics: true,
            child: SizedBox.square(
              dimension: 96,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: hidden || percent == null
                          ? 0
                          : percent.clamp(0, 100) / 100,
                      strokeWidth: 9,
                      backgroundColor: colors.divider,
                      color: scheme.primary,
                    ),
                  ),
                  // At 200 % text the rate shrinks to fit the ring.
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            rate,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            l10n.storyRate,
                            style: TextStyle(
                              fontSize: 11,
                              color: colors.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Total(l10n.storyIncome, story.income, symbol, colors.success),
                _Total(l10n.storyExpense, story.expense, symbol, colors.danger),
                _Total(
                  story.savings.amount < Decimal.zero
                      ? l10n.storyDeficit
                      : l10n.storySavings,
                  story.savings,
                  symbol,
                  scheme.primary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total(this.label, this.money, this.symbol, this.color);

  final String label;
  final Money money;
  final String symbol;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: context.moneyMapColors.mutedText,
            ),
          ),
          MoneyText(
            money,
            symbol: symbol,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
