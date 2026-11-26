import 'dart:convert';
import 'dart:typed_data';

import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';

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
        Headers.contentTypeHeader: [
          if (statusCode >= 400)
            'application/problem+json'
          else
            Headers.jsonContentType,
        ],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  DioMapRepository repositoryWith(_StubAdapter adapter) =>
      DioMapRepository(Dio()..httpClientAdapter = adapter);

  const bob = MapCurrency(code: 'BOB', label: 'Bs', decimals: 2, isMain: true);
  const clp = MapCurrency(
    code: 'CLP',
    label: 'CLP',
    decimals: 0,
    isMain: false,
  );

  test('reads the Safe to Spend breakdown of the PRD §6.10 case', () async {
    final adapter = _StubAdapter(200, {
      'currency': 'BOB',
      'period_starts_on': '2026-10-01',
      'period_ends_on': '2026-10-31',
      'amount': '1000.00',
      'breakdown': {
        'current_balance': '2500.00',
        'pending_recurring': '700.00',
        'planned_savings': '500.00',
        'goal_contributions': '300.00',
      },
    });

    final result = await repositoryWith(adapter).safeToSpend(bob);

    final request = adapter.requests.single;
    expect(request.path, '/v1/safe-to-spend');
    expect(request.queryParameters, {'currency': 'BOB'});
    expect(result.amount.amount, Decimal.parse('1000'));
    expect(result.amount.currency, 'BOB');
    expect(result.currentBalance.amount, Decimal.parse('2500'));
    expect(result.pendingRecurring.amount, Decimal.parse('700'));
    expect(result.plannedSavings.amount, Decimal.parse('500'));
    expect(result.goalContributions.amount, Decimal.parse('300'));
    expect(result.periodEndsOn, DateTime(2026, 10, 31));
    expect(result.isNegative, isFalse);
  });

  test('counts planned savings never set as zero (RF-4)', () async {
    final adapter = _StubAdapter(200, {
      'currency': 'BOB',
      'period_starts_on': '2026-10-01',
      'period_ends_on': '2026-10-31',
      'amount': '-150.00',
      'breakdown': {
        'current_balance': '100.00',
        'pending_recurring': '250.00',
        'planned_savings': null,
        'goal_contributions': '0.00',
      },
    });

    final result = await repositoryWith(adapter).safeToSpend(bob);

    expect(result.plannedSavings.amount, Decimal.zero);
    expect(result.plannedSavingsDefined, isFalse);
    expect(result.isNegative, isTrue);
    expect(result.freeShare, 0);
  });

  test('reads the month position with the currency decimals', () async {
    final adapter = _StubAdapter(200, {
      'currency': 'CLP',
      'period_starts_on': '2026-10-01',
      'period_ends_on': '2026-10-31',
      'available_balance': '50000',
      'income': '120000',
      'expenses': '60000',
      'saved': '10000',
    });

    final result = await repositoryWith(adapter).position(clp);

    final request = adapter.requests.single;
    expect(request.path, '/v1/reports/position');
    expect(request.queryParameters, {'currency': 'CLP'});
    expect(result.income.toApi(), '120000');
    expect(result.expenses.decimals, 0);
    expect(result.balance.toApi(), '50000');
    expect(result.hasNoMovements, isFalse);
  });

  test('reads balances and currencies in snake_case', () async {
    final balances = await repositoryWith(
      _StubAdapter(200, [
        {
          'currency': 'BOB',
          'is_main_currency': true,
          'total': '2500.00',
          'cash_total': '2500.00',
          'card_total': '0.00',
          'accounts': 2,
        },
      ]),
    ).balances();
    final currencies = await repositoryWith(
      _StubAdapter(200, [
        {
          'code': 'BOB',
          'name': 'Boliviano',
          'symbol': 'Bs',
          'decimals': 2,
          'is_active': true,
          'is_mine': true,
          'is_main_currency': true,
        },
      ]),
    ).currencies();

    expect(balances.single.currency, 'BOB');
    expect(balances.single.isMainCurrency, isTrue);
    expect(balances.single.accounts, 2);
    expect(currencies.single.symbol, 'Bs');
    expect(currencies.single.isMine, isTrue);
  });

  test('reads the profile and makes the avatar initials', () async {
    final adapter = _StubAdapter(200, {
      'id': '01a14033-6bac-7a3a-bc52-1b537943e4e5',
      'first_name': 'ángela',
      'last_name': 'López',
    });

    final profile = await repositoryWith(adapter).profile();

    expect(adapter.requests.single.path, '/v1/me');
    expect(profile.initials, 'ÁL');
  });

  test('lists the accounts of one currency', () async {
    final adapter = _StubAdapter(200, [
      {
        'id': 'a1',
        'name': 'Efectivo',
        'type': 'cash',
        'currency': 'BOB',
        'current_balance': '900.00',
      },
      {
        'id': 'a2',
        'name': 'Wise',
        'type': 'card',
        'currency': 'USD',
        'current_balance': '140.00',
        'last4': '5521',
      },
      {
        'id': 'a3',
        'name': 'Banco Unión',
        'type': 'card',
        'currency': 'BOB',
        'current_balance': '950.00',
        'last4': '0712',
      },
    ]);

    final accounts = await repositoryWith(adapter).accounts(bob);

    expect(adapter.requests.single.path, '/v1/accounts');
    expect(accounts.map((a) => a.id), ['a1', 'a3']);
    expect(accounts.first.isCard, isFalse);
    expect(accounts.last.last4, '0712');
    expect(accounts.last.balance.toApi(), '950.00');
    // No short name from the API: the first letters of the name.
    expect(accounts.last.badge, 'BAN');
  });

  test('reads the Money Flow groups', () async {
    final adapter = _StubAdapter(200, {
      'currency': 'BOB',
      'period_starts_on': '2026-10-01',
      'period_ends_on': '2026-10-31',
      'nodes': {
        'income': '3000.00',
        'needs': '820.00',
        'lifestyle': '420.00',
        'goals': '800.00',
        'available': '960.00',
      },
    });

    final flow = await repositoryWith(adapter).moneyFlow(bob);

    expect(adapter.requests.single.path, '/v1/reports/money-flow');
    expect(adapter.requests.single.queryParameters, {'currency': 'BOB'});
    expect(flow.needs.toApi(), '820.00');
    expect(flow.shareOf(flow.available), closeTo(0.32, 0.001));
  });

  test('maps an API error to its code', () async {
    final adapter = _StubAdapter(422, {
      'type': 'about:blank',
      'title': 'Unprocessable',
      'status': 422,
      'code': 'currency_unavailable',
      'detail': 'La moneda no existe.',
    });

    await expectLater(
      repositoryWith(adapter).safeToSpend(bob),
      throwsA(
        isA<ApiException>().having(
          (e) => e.code,
          'code',
          ApiException.currencyUnavailable,
        ),
      ),
    );
  });

  test('QA 2026-10-30 the ring is the total, with what is still to pay', () {
    Money money(String v) => Money(Decimal.parse(v), 'BOB');
    // The phone of the report: Bs 641 in the accounts and Bs 50 still to pay.
    MapOverview overview({String total = '641', String due = '50'}) =>
        MapOverview(
          currency: bob,
          safeToSpend: SafeToSpend(
            periodStartsOn: DateTime(2026, 10),
            periodEndsOn: DateTime(2026, 10, 31),
            amount: money('591'),
            currentBalance: money(total),
            pendingRecurring: money(due),
            plannedSavings: money('0'),
            goalContributions: money('0'),
          ),
          position: FinancialPosition(
            balance: money(total),
            income: money('0'),
            expenses: money('359'),
            saved: money('0'),
          ),
        );

    // Bs 50 of Bs 641 is 7.8 %; the rest is green.
    final parts = overview().ringParts;
    expect(parts.payables, closeTo(50 / 641, 0.001));
    expect(parts.have, closeTo(1 - 50 / 641, 0.001));
    // A small debt is still seen.
    expect(overview(due: '10').ringParts.payables, MapOverview.minShare);
    // Nothing to pay: all green. Nothing in the accounts: all red.
    expect(overview(due: '0').ringParts, (payables: 0.0, have: 1.0));
    expect(overview(total: '0').ringParts, (payables: 1.0, have: 0.0));
  });

  group('mapCurrencies', () {
    const catalog = [
      CatalogCurrency(code: 'BOB', symbol: 'Bs', decimals: 2, isMine: true),
      CatalogCurrency(code: 'USD', symbol: r'$', decimals: 2, isMine: true),
      CatalogCurrency(code: 'ARS', symbol: r'$', decimals: 2, isMine: true),
      CatalogCurrency(code: 'CLP', symbol: r'$', decimals: 0),
    ];

    test('puts the main currency first and skips the ones without '
        'accounts', () {
      final result = mapCurrencies(const [
        CurrencyBalance(currency: 'USD', isMainCurrency: false, accounts: 1),
        CurrencyBalance(currency: 'BOB', isMainCurrency: true, accounts: 2),
        CurrencyBalance(currency: 'ARS', isMainCurrency: false, accounts: 0),
      ], catalog);

      expect(result.map((c) => c.code), ['BOB', 'USD']);
      expect(result.first.isMain, isTrue);
    });

    test('labels with the code when two of the user currencies share '
        r'the symbol ($ of USD and ARS)', () {
      final result = mapCurrencies(const [
        CurrencyBalance(currency: 'BOB', isMainCurrency: true, accounts: 1),
        CurrencyBalance(currency: 'USD', isMainCurrency: false, accounts: 1),
      ], catalog);

      expect(result.map((c) => c.label), ['Bs', 'USD']);
    });

    test('keeps the symbol when only one of the user currencies uses it', () {
      final result = mapCurrencies(
        const [
          CurrencyBalance(currency: 'USD', isMainCurrency: true, accounts: 1),
        ],
        const [
          CatalogCurrency(code: 'USD', symbol: r'$', decimals: 2, isMine: true),
          CatalogCurrency(code: 'ARS', symbol: r'$', decimals: 2),
        ],
      );

      expect(result.single.label, r'$');
    });
  });
}
