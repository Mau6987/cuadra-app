import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';

/// One sentence of the story as the API sends it: a template [key] and its
/// [params], plain numbers and `AAAA-MM` months. The app writes the text
/// from its own ARB (spec 006, RF-4).
@immutable
class StoryHighlight {
  const StoryHighlight(this.key, this.params);

  final String key;
  final Map<String, String> params;
}

/// The month before, in the same currency (RF-2).
@immutable
class StoryComparison {
  const StoryComparison({
    required this.month,
    required this.income,
    required this.expense,
    required this.savings,
    required this.goalsContributed,
    required this.topCategory,
  });

  final DateTime month;
  final Money income;
  final Money expense;
  final Money savings;
  final Money goalsContributed;

  /// The biggest expense category and its total, if there was any expense.
  final (String, Money)? topCategory;
}

/// The Money Story of a closed month in one currency (RF-1 to RF-3, RF-6).
@immutable
class MoneyStory {
  const MoneyStory({
    required this.currency,
    required this.month,
    required this.income,
    required this.expense,
    required this.savings,
    required this.savingsRate,
    required this.isFirstMonth,
    required this.comparison,
    required this.highlights,
  });

  factory MoneyStory.fromJson(
    Map<String, dynamic> json, {
    required int decimals,
  }) {
    final currency = json['currency'] as String;
    Money money(Object? value) =>
        Money.fromApi(value! as String, currency, decimals: decimals);
    final rate = json['savings_rate'] as String?;
    final before = json['comparison'] as Map<String, dynamic>?;
    final top = before?['top_expense_category'] as Map<String, dynamic>?;
    return MoneyStory(
      currency: currency,
      month: DateTime.parse(json['period_starts_on'] as String),
      income: money(json['income_total']),
      expense: money(json['expense_total']),
      savings: money(json['savings_total']),
      savingsRate: rate == null ? null : Decimal.parse(rate),
      isFirstMonth: json['is_first_month'] as bool,
      comparison: before == null
          ? null
          : StoryComparison(
              month: storyMonth(before['period'] as String),
              income: money(before['income_total']),
              expense: money(before['expense_total']),
              savings: money(before['savings_total']),
              goalsContributed: money(before['goals_contributed']),
              topCategory: top == null
                  ? null
                  : (top['name'] as String, money(top['total'])),
            ),
      highlights: [
        for (final row
            in (json['highlights'] as List).cast<Map<String, dynamic>>())
          StoryHighlight(
            row['key'] as String,
            (row['params'] as Map).cast<String, String>(),
          ),
      ],
    );
  }

  final String currency;

  /// The first day of the month the story tells.
  final DateTime month;
  final Money income;
  final Money expense;

  /// Income minus expense: negative when more went out than came in.
  final Money savings;

  /// Savings over income (0.7 is 70 %); null without income.
  final Decimal? savingsRate;
  final bool isFirstMonth;
  final StoryComparison? comparison;
  final List<StoryHighlight> highlights;

  /// The rate as a whole percentage ("70"), or null without income.
  int? get savingsPercent => savingsRate == null
      ? null
      : (savingsRate! * Decimal.fromInt(100)).round().toBigInt().toInt();
}

/// The stories of one month, one per currency with movements.
@immutable
class MoneyStoryMonth {
  const MoneyStoryMonth({required this.month, required this.stories});

  /// Null when no month has closed yet.
  final DateTime? month;
  final List<MoneyStory> stories;

  /// The main currency first, then the order of the picker (RF-6).
  List<MoneyStory> ordered(CurrencyCatalog catalog) {
    int rank(MoneyStory story) {
      final index = catalog.pickerOrder.indexWhere(
        (c) => c.code == story.currency,
      );
      return index < 0 ? catalog.pickerOrder.length : index;
    }

    return [...stories]..sort((a, b) => rank(a).compareTo(rank(b)));
  }
}

/// "2026-09" as the first day of that month.
DateTime storyMonth(String period) => DateTime.parse('$period-01');
