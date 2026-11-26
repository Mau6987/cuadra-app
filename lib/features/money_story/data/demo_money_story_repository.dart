import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/money_story/data/money_story_repository.dart';
import 'package:moneymap_app/features/money_story/domain/money_story.dart';

/// [MoneyStoryRepository] for the demo mode: September closed in bolivianos,
/// compared with August, and the first month in dollars.
class DemoMoneyStoryRepository implements MoneyStoryRepository {
  const DemoMoneyStoryRepository({this.empty = false});

  /// No month has closed yet.
  final bool empty;

  static const List<Map<String, Object?>> rows = [
    {
      'currency': 'BOB',
      'period_starts_on': '2026-09-01',
      'period_ends_on': '2026-09-30',
      'income_total': '12000.00',
      'expense_total': '8760.00',
      'savings_total': '3240.00',
      'savings_rate': '0.2700',
      'is_first_month': false,
      'comparison': {
        'period': '2026-08',
        'income_total': '12000.00',
        'expense_total': '9000.00',
        'savings_total': '3000.00',
        'goals_contributed': '300.00',
        'top_expense_category': {'name': 'Comida', 'total': '2080.00'},
      },
      'highlights': [
        {
          'key': 'summary',
          'params': {
            'month': '2026-09',
            'income': '12000.00',
            'expense': '8760.00',
          },
        },
        {
          'key': 'saved',
          'params': {'savings': '3240.00', 'rate': '27'},
        },
        {
          'key': 'top_expense_category',
          'params': {'category': 'Comida', 'amount': '2600.00'},
        },
        {
          'key': 'goals_contributed',
          'params': {'amount': '500.00'},
        },
        {
          'key': 'income_same',
          'params': {'previous_month': '2026-08'},
        },
        {
          'key': 'savings_up',
          'params': {'previous_month': '2026-08', 'difference': '240.00'},
        },
      ],
    },
    {
      'currency': 'USD',
      'period_starts_on': '2026-09-01',
      'period_ends_on': '2026-09-30',
      'income_total': '800.00',
      'expense_total': '330.00',
      'savings_total': '470.00',
      'savings_rate': '0.5875',
      'is_first_month': true,
      'comparison': null,
      'highlights': [
        {'key': 'first_month', 'params': <String, String>{}},
      ],
    },
  ];

  @override
  Future<MoneyStoryMonth> latest(CurrencyCatalog catalog) async {
    if (empty) return const MoneyStoryMonth(month: null, stories: []);
    return MoneyStoryMonth(
      month: DateTime(2026, 9),
      stories: [
        for (final row in rows)
          MoneyStory.fromJson(
            row,
            decimals: catalog.decimalsOf(row['currency']! as String),
          ),
      ],
    );
  }
}
