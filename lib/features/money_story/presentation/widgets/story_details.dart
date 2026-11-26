import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/money_story/presentation/story_text.dart';

/// "Vs. agosto": income, expenses and savings against the month before,
/// and that month's biggest expense and contributions (spec 006, RF-2).
class StoryComparisonCard extends StatelessWidget {
  const StoryComparisonCard({required this.text, super.key});

  final StoryText text;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final story = text.story;
    final before = story.comparison!;
    final top = before.topCategory;
    return GlassCard(
      key: const Key('story_comparison'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.storyVersus(text.month(before.month)).toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
              color: context.moneyMapColors.mutedText,
            ),
          ),
          _Change(l10n.storyIncome, story.income, before.income, text),
          _Change(l10n.storyExpense, story.expense, before.expense, text),
          _Change(l10n.storySavingsRow, story.savings, before.savings, text),
          if (top != null)
            _Row(
              l10n.storyTopBefore(l10n.category(top.$1)),
              text.amount(top.$2),
              key: const Key('story_top_before'),
            ),
          _Row(l10n.storyGoalsBefore, text.amount(before.goalsContributed)),
        ],
      ),
    );
  }
}

/// A row with the difference against the month before: "↑ Bs 240",
/// "↓ Bs 240" or "= igual". Up or down is not good or bad (RF-5).
class _Change extends StatelessWidget {
  const _Change(this.label, this.now, this.before, this.text);

  final String label;
  final Money now;
  final Money before;
  final StoryText text;

  @override
  Widget build(BuildContext context) {
    final difference = now.amount - before.amount;
    final change = Money(
      difference.abs(),
      now.currency,
      decimals: now.decimals,
    );
    final value = difference == Decimal.zero
        ? text.l10n.storySame
        : '${difference > Decimal.zero ? '↑' : '↓'} ${text.amount(change)}';
    return _Row(label, value);
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value, {super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 8),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

/// The story's sentences, one under the other, in the API's order (RF-4).
class StoryHighlights extends StatelessWidget {
  const StoryHighlights({required this.text, super.key});

  final StoryText text;

  @override
  Widget build(BuildContext context) {
    final lines = [for (final h in text.story.highlights) text.highlight(h)]
        .nonNulls
        .toList();
    if (lines.isEmpty) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return GlassCard(
      key: const Key('story_highlights'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, line) in lines.indexed)
            Padding(
              padding: EdgeInsets.only(top: i == 0 ? 0 : 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.auto_awesome, size: 16, color: scheme.primary),
                  const SizedBox(width: 8),
                  Expanded(child: Text(line)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
