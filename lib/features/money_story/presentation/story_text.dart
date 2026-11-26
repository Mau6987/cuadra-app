import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/money_story/domain/money_story.dart';

/// Writes the story's sentences from the ARB, with the amounts the es-BO
/// way and the months by name (spec 006, RF-4). They inform and never
/// judge (RF-5).
class StoryText {
  StoryText(
    this.l10n, {
    required this.story,
    required this.symbol,
    required this.locale,
    required this.hidden,
  });

  final AppLocalizations l10n;
  final MoneyStory story;
  final String symbol;
  final String locale;

  /// Private mode: "•••" instead of each amount.
  final bool hidden;

  String amount(Money money) => hidden
      ? l10n.moneyHidden
      : MoneyFormat.withSymbol(money, symbol, dropZeroDecimals: true);

  String month(DateTime month) => DateFormat('MMMM', locale).format(month);

  /// The sentence of [highlight], or null for a key this version does not
  /// know (a newer API): better to skip it than to show a raw key.
  String? highlight(StoryHighlight highlight) {
    final p = highlight.params;
    String money(String name) => amount(
      Money(
        Decimal.parse(p[name] ?? '0'),
        story.currency,
        decimals: story.income.decimals,
      ),
    );
    String monthOf(String name) => month(storyMonth(p[name] ?? '2000-01'));
    return switch (highlight.key) {
      'summary' => l10n.storySummary(
        monthOf('month'),
        money('income'),
        money('expense'),
      ),
      'saved' => l10n.storySaved(money('savings'), p['rate'] ?? ''),
      'overspent' => l10n.storyOverspent(money('deficit')),
      'balanced' => l10n.storyBalanced,
      'top_expense_category' => l10n.storyTopCategory(
        l10n.category(p['category'] ?? ''),
        money('amount'),
      ),
      'goals_contributed' => l10n.storyGoalsContributed(money('amount')),
      'income_up' => l10n.storyIncomeUp(
        money('difference'),
        monthOf('previous_month'),
      ),
      'income_down' => l10n.storyIncomeDown(
        money('difference'),
        monthOf('previous_month'),
      ),
      'income_same' => l10n.storyIncomeSame(monthOf('previous_month')),
      'savings_up' => l10n.storySavingsUp(
        money('difference'),
        monthOf('previous_month'),
      ),
      'savings_down' => l10n.storySavingsDown(
        money('difference'),
        monthOf('previous_month'),
      ),
      'savings_same' => l10n.storySavingsSame(monthOf('previous_month')),
      // The screen already explains the first month (RF-3).
      'first_month' => null,
      _ => null,
    };
  }
}
