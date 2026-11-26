import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/api/idempotency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/quick_add/data/quick_add_repository.dart';
import 'package:moneymap_app/features/quick_add/domain/new_transaction.dart';

import '../../../helpers/stub_adapter.dart';

void main() {
  final expense = NewTransaction(
    kind: EntryKind.expense,
    accountId: 'a1',
    categoryId: 'c1',
    amount: Money(Decimal.parse('35'), 'BOB'),
    occurredOn: DateTime(2026, 10, 15),
  );

  test('registers with an Idempotency-Key', () async {
    final adapter = RoutedStubAdapter({
      'POST /v1/transactions': (201, {'id': 't1'}),
    });

    await DioQuickAddRepository(stubDio(adapter))
        .register(expense, idempotencyKey: 'key-1');

    final request = adapter.requests.single;
    expect(request.headers['Idempotency-Key'], 'key-1');
    expect((request.data as Map)['amount'], '35.00');
  });

  test('maps the API error to its code', () async {
    final adapter = RoutedStubAdapter({
      'POST /v1/transactions': (
        422,
        {'code': 'currency_mismatch', 'detail': 'Otra moneda'},
      ),
    });

    await expectLater(
      DioQuickAddRepository(stubDio(adapter))
          .register(expense, idempotencyKey: 'key-1'),
      throwsA(
        isA<ApiException>().having(
          (e) => e.code,
          'code',
          ApiException.currencyMismatch,
        ),
      ),
    );
  });

  test('every movement gets a different key', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final next = container.read(idempotencyKeyProvider);
    final keys = List.generate(20, (_) => next());

    expect(keys.toSet(), hasLength(20));
    expect(keys.first, matches(RegExp(r'^[0-9a-f]{32}$')));
  });

  test('reads the categories of both types', () async {
    final adapter = RoutedStubAdapter({
      'GET /v1/categories': (
        200,
        [
          {
            'id': 'c1',
            'name': 'Vivienda',
            'type': 'expense',
            'money_flow_group': 'needs',
            'icon': 'home',
            'color': '#7C3AED',
            'template_key': 'housing',
          },
          {
            'id': 'c2',
            'name': 'Salario',
            'type': 'income',
            'money_flow_group': null,
            'icon': 'payments',
            'color': '#2E8A62',
            'template_key': 'salary',
          },
        ],
      ),
    });

    final categories = await DioCategoriesRepository(stubDio(adapter))
        .categories();

    expect(categories.map((c) => c.type), [
      CategoryType.expense,
      CategoryType.income,
    ]);
    expect(categories.first.moneyFlowGroup, 'needs');
  });
}
