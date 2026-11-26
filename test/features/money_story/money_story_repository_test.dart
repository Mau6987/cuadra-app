import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/money_story/data/demo_money_story_repository.dart';
import 'package:moneymap_app/features/money_story/data/money_story_repository.dart';

import '../../helpers/stub_adapter.dart';

void main() {
  final catalog = CurrencyCatalog(const [
    CurrencyInfo(
      code: 'BOB',
      name: 'Boliviano',
      symbol: 'Bs',
      decimals: 2,
      isMain: true,
    ),
    CurrencyInfo(
      code: 'USD',
      name: 'Dólar estadounidense',
      symbol: r'$',
      decimals: 2,
      isMine: true,
    ),
  ]);

  test('RF-1 RF-2 reads the totals, the rate and the month before', () async {
    final adapter = RoutedStubAdapter({
      'GET /v1/money-story': (
        200,
        {'period': '2026-09', 'items': DemoMoneyStoryRepository.rows},
      ),
    });

    final month = await DioMoneyStoryRepository(stubDio(adapter))
        .latest(catalog);

    final story = month.stories.first;
    expect(month.month, DateTime(2026, 9));
    expect(story.income.toApi(), '12000.00');
    expect(story.savingsRate, Decimal.parse('0.27'));
    expect(story.savingsPercent, 27);
    expect(story.comparison!.month, DateTime(2026, 8));
    expect(story.comparison!.topCategory!.$1, 'Comida');
    expect(story.highlights.map((h) => h.key), contains('savings_up'));
  });

  test('RF-3 the first month has no comparison', () async {
    final month = await const DemoMoneyStoryRepository().latest(catalog);

    final usd = month.stories.last;
    expect(usd.isFirstMonth, isTrue);
    expect(usd.comparison, isNull);
  });

  test('RF-6 orders the stories with the main currency first', () async {
    final adapter = RoutedStubAdapter({
      'GET /v1/money-story': (
        200,
        {
          'period': '2026-09',
          'items': DemoMoneyStoryRepository.rows.reversed.toList(),
        },
      ),
    });

    final month = await DioMoneyStoryRepository(stubDio(adapter))
        .latest(catalog);

    expect(month.ordered(catalog).map((s) => s.currency), ['BOB', 'USD']);
  });

  test('without any closed month there is no period', () async {
    final adapter = RoutedStubAdapter({
      'GET /v1/money-story': (200, {'period': null, 'items': <Object>[]}),
    });

    final month = await DioMoneyStoryRepository(stubDio(adapter))
        .latest(catalog);

    expect(month.month, isNull);
    expect(month.stories, isEmpty);
  });
}
