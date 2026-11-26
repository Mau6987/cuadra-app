import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/movements/data/goal_movements_repository.dart';
import 'package:moneymap_app/features/movements/domain/movements_query.dart';

import '../../../helpers/stub_adapter.dart';

void main() {
  final catalog = CurrencyCatalog(const [
    CurrencyInfo(code: 'BOB', name: 'Boliviano', symbol: 'Bs', decimals: 2),
  ]);

  Map<String, Object?> row(String id, String kind) => {
    'id': id,
    'kind': kind,
    'goal_id': 'g1',
    'goal_name': 'Viaje',
    'account_id': 'a1',
    'amount': '300.00',
    'currency': 'BOB',
    'occurred_on': '2026-10-15',
    'created_at': '2026-10-15T16:20:11.004Z',
  };

  test('REQ-056 reads the goal movements with the history filters, '
      'without search or category', () async {
    final adapter = RoutedStubAdapter({
      'GET /v1/goals/movements': (
        200,
        {
          'items': [row('m1', 'contribution'), row('m2', 'withdrawal')],
          'next_cursor': 'abc==',
        },
      ),
    });
    final repository = DioGoalMovementsRepository(stubDio(adapter));

    final page = await repository.page(
      catalog,
      query: MovementsQuery(
        accountId: 'a1',
        categoryId: 'c1',
        dates: MovementsDates.range,
        from: DateTime(2026, 10),
        to: DateTime(2026, 10, 31),
        search: 'taxi',
      ),
      cursor: 'xyz==',
    );

    expect(page.nextCursor, 'abc==');
    expect(page.items.first.isContribution, isTrue);
    expect(page.items.last.isContribution, isFalse);
    expect(page.items.first.goalName, 'Viaje');
    expect(page.items.first.amount, Money(Decimal.parse('300'), 'BOB'));
    expect(adapter.requests.single.queryParameters, {
      'limit': 50,
      'account_id': 'a1',
      'from': '2026-10-01',
      'to': '2026-10-31',
      'cursor': 'xyz==',
    });
  });
}
