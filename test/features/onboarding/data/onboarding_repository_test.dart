import 'dart:convert';
import 'dart:typed_data';

import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/onboarding/data/onboarding_repository.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';

/// Answers every call with [statusCode] and [body], and keeps the requests.
class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this.statusCode, this.body);

  final int statusCode;
  final Object body;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  DioOnboardingRepository repositoryWith(_StubAdapter adapter) =>
      DioOnboardingRepository(Dio()..httpClientAdapter = adapter);

  Money bob(String amount) => Money(Decimal.parse(amount), 'BOB');

  test('reads the status in snake_case', () async {
    final adapter = _StubAdapter(200, {
      'completed': false,
      'completed_at': null,
      'main_currency': 'BOB',
      'accounts': 1,
      'income_rules': 1,
      'expense_rules': 0,
    });

    final status = await repositoryWith(adapter).status();

    expect(adapter.requests.single.path, '/v1/onboarding');
    expect(status.mainCurrency, 'BOB');
    expect(status.accounts, 1);
    expect(status.incomeRules, 1);
  });

  test('asks for the banks of one country', () async {
    final adapter = _StubAdapter(200, [
      {
        'code': 'bo.bnb',
        'name': 'Banco Nacional de Bolivia',
        'short_name': 'BNB',
        'kind': 'bank',
      },
    ]);

    final banks = await repositoryWith(adapter).institutions('BO');

    expect(adapter.requests.single.queryParameters, {'country': 'BO'});
    expect(banks.single.shortName, 'BNB');
  });

  test('reads categories with their template key and group', () async {
    final adapter = _StubAdapter(200, [
      {
        'id': 'c1',
        'name': 'Vivienda y alquiler',
        'type': 'expense',
        'money_flow_group': 'needs',
        'icon': 'home',
        'color': '#7C3AED',
        'template_key': 'housing',
      },
    ]);

    final [category] = await repositoryWith(adapter).categories();

    expect(category.templateKey, CategoryKeys.housing);
    expect(category.moneyFlowGroup, 'needs');
  });

  test('saves the main currency with PUT /v1/me/settings', () async {
    final adapter = _StubAdapter(200, {'main_currency': 'BOB'});

    await repositoryWith(adapter).saveMainCurrency('BOB');

    final request = adapter.requests.single;
    expect(request.method, 'PUT');
    expect(request.path, '/v1/me/settings');
    expect(request.data, {'main_currency': 'BOB'});
  });

  test('sends amounts as text with the currency decimals', () async {
    final adapter = _StubAdapter(201, {'id': 'a1'});
    final repository = repositoryWith(adapter);

    final id = await repository.createAccount(
      NewAccount.card(
        name: 'Tarjeta BNB',
        openingBalance: bob('1200.5'),
        institutionCode: 'bo.bnb',
        last4: '4821',
      ),
    );
    await repository.createRecurringRule(
      NewRecurringRule(
        categoryId: 'c1',
        amount: bob('450'),
        description: 'Alquiler',
      ),
    );

    expect(id, 'a1');
    expect(adapter.requests.first.data, {
      'name': 'Tarjeta BNB',
      'type': 'card',
      'currency': 'BOB',
      'opening_balance': '1200.50',
      'institution_code': 'bo.bnb',
      'last4': '4821',
    });
    expect(adapter.requests.last.data, {
      'category_id': 'c1',
      'amount': '450.00',
      'description': 'Alquiler',
      'frequency': 'monthly',
    });
  });

  test('cash leaves out the card fields', () async {
    final adapter = _StubAdapter(201, {'id': 'a1'});

    await repositoryWith(adapter).createAccount(
      NewAccount.cash(name: 'Efectivo', openingBalance: bob('0')),
    );

    final body = adapter.requests.single.data as Map<String, dynamic>;
    expect(body.containsKey('institution_code'), isFalse);
    expect(body.containsKey('last4'), isFalse);
  });

  test('reads the summary amounts as exact decimals', () async {
    final adapter = _StubAdapter(201, {
      'currency': 'BOB',
      'period_starts_on': '2026-10-01',
      'period_ends_on': '2026-10-31',
      'income': '3000.00',
      'committed': '700.00',
      'balance': '2500.00',
      'planned_savings': '0.00',
      'goal_contributions': '0.00',
      'safe_to_spend': '1800.00',
    });

    final summary = await repositoryWith(adapter).complete(decimals: 2);

    expect(summary.safeToSpend, bob('1800'));
    expect(summary.committed.toApi(), '700.00');
  });

  test('maps an API error to its code', () async {
    final adapter = _StubAdapter(409, {
      'code': 'plan_limit',
      'feature': 'finance.cards',
    });

    await expectLater(
      repositoryWith(adapter).createAccount(
        NewAccount.card(name: 'Tarjeta', openingBalance: bob('0')),
      ),
      throwsA(isA<ApiException>().having((e) => e.code, 'code', 'plan_limit')),
    );
  });
}
