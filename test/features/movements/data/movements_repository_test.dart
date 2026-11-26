import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/movements/data/movements_repository.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';
import 'package:moneymap_app/features/movements/domain/movements_query.dart';

import '../../../helpers/stub_adapter.dart';

void main() {
  final catalog = CurrencyCatalog(const [
    CurrencyInfo(code: 'BOB', name: 'Boliviano', symbol: 'Bs', decimals: 2),
  ]);

  Map<String, Object?> row(String id, {String kind = 'expense'}) => {
    'id': id,
    'kind': kind,
    'account_id': 'a1',
    'category_id': kind == 'transfer' ? null : 'c1',
    'transfer_account_id': kind == 'transfer' ? 'a2' : null,
    'amount': '25.50',
    'currency': 'BOB',
    'occurred_on': '2026-10-15',
    'description': 'Almuerzo',
    'source': 'manual',
    'created_at': '2026-10-15T16:20:11.004Z',
  };

  test('reads a page and passes the cursor back as it came', () async {
    final adapter = RoutedStubAdapter({
      'GET /v1/transactions': (
        200,
        {
          'items': [row('t1'), row('t2', kind: 'transfer')],
          'next_cursor': 'abc==',
        },
      ),
    });
    final repository = DioMovementsRepository(stubDio(adapter));

    final page = await repository.page(catalog);
    await repository.page(
      catalog,
      query: MovementsQuery(
        accountId: 'a2',
        dates: MovementsDates.range,
        from: DateTime(2026, 10),
        to: DateTime(2026, 10, 31),
        search: ' taxi ',
      ),
      cursor: page.nextCursor,
    );

    expect(page.items.first.amount, Money(Decimal.parse('25.5'), 'BOB'));
    expect(page.items.first.occurredOn, DateTime(2026, 10, 15));
    expect(page.items.last.kind, MovementKind.transfer);
    expect(adapter.requests.first.queryParameters, {'limit': 50});
    expect(adapter.requests.last.queryParameters, {
      'limit': 50,
      'account_id': 'a2',
      'from': '2026-10-01',
      'to': '2026-10-31',
      'q': 'taxi',
      'cursor': 'abc==',
    });
  });

  test('a transfer comes into the account it arrives at', () {
    final transfer = Movement.fromJson(row('t', kind: 'transfer'));

    expect(transfer.comesInto('a2'), isTrue);
    expect(transfer.comesInto('a1'), isFalse);
    expect(transfer.comesInto(null), isFalse);
  });

  test('RF-6 edits only what changed, with the amount as text', () async {
    final adapter = RoutedStubAdapter({
      'PATCH /v1/transactions/t1': (200, row('t1')),
    });

    await DioMovementsRepository(stubDio(adapter)).update(
      't1',
      MovementChanges(
        amount: Money(Decimal.parse('30'), 'BOB'),
        occurredOn: DateTime(2026, 10, 5),
      ),
      catalog,
    );

    expect(adapter.sentTo('PATCH /v1/transactions/t1'), {
      'amount': '30.00',
      'occurred_on': '2026-10-05',
    });
  });

  test('RF-16 another currency answers currency_mismatch', () async {
    final adapter = RoutedStubAdapter({
      'PATCH /v1/transactions/t1': (
        422,
        {'code': 'currency_mismatch', 'detail': 'Otra moneda'},
      ),
    });

    await expectLater(
      DioMovementsRepository(stubDio(adapter))
          .update('t1', const MovementChanges(accountId: 'usd'), catalog),
      throwsA(
        isA<ApiException>().having(
          (e) => e.code,
          'code',
          ApiException.currencyMismatch,
        ),
      ),
    );
  });

  test('deletes a movement', () async {
    final adapter = RoutedStubAdapter({
      'DELETE /v1/transactions/t1': (204, null),
    });

    await DioMovementsRepository(stubDio(adapter)).delete('t1');

    expect(adapter.requests.single.method, 'DELETE');
  });
}
