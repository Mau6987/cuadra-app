import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';

import '../../../helpers/stub_adapter.dart';

void main() {
  final catalog = CurrencyCatalog(const [
    CurrencyInfo(code: 'BOB', name: 'Boliviano', symbol: 'Bs', decimals: 2),
    CurrencyInfo(code: 'CLP', name: 'Peso chileno', symbol: r'$', decimals: 0),
  ]);

  Map<String, Object?> accountJson({
    String currency = 'BOB',
    String balance = '2500.00',
  }) => {
    'id': 'a1',
    'name': 'Efectivo Bs',
    'type': 'cash',
    'currency': currency,
    'current_balance': balance,
    'is_default': true,
    'created_at': '2026-10-15T12:04:31.412Z',
    'institution_code': null,
    'last4': null,
  };

  test('reads the accounts with the decimals of their currency', () async {
    final adapter = RoutedStubAdapter({
      'GET /v1/accounts': (
        200,
        [
          accountJson(),
          {
            ...accountJson(currency: 'CLP', balance: '15000'),
            'id': 'a2',
            'type': 'card',
            'institution_code': 'cl.bci',
            'last4': '1234',
            'is_default': false,
          },
        ],
      ),
    });

    final accounts = await DioAccountsRepository(stubDio(adapter))
        .accounts(catalog);

    expect(accounts.first.balance, Money(Decimal.parse('2500'), 'BOB'));
    expect(accounts.first.isDefault, isTrue);
    expect(accounts.last.type, AccountType.card);
    expect(accounts.last.balance.decimals, 0);
    expect(accounts.last.last4, '1234');
  });

  test(
    'RF-2 creates an account with its currency and its balance as text',
    () async {
      final adapter = RoutedStubAdapter({
        'POST /v1/accounts': (201, accountJson()),
      });

      await DioAccountsRepository(stubDio(adapter)).create(
        AccountDraft(
          name: 'Visa',
          type: AccountType.card,
          openingBalance: Money(Decimal.parse('1660.5'), 'BOB'),
          institutionCode: 'bo.bnb',
          last4: '4242',
        ),
        catalog,
      );

      expect(adapter.sentTo('POST /v1/accounts'), {
        'name': 'Visa',
        'type': 'card',
        'currency': 'BOB',
        'opening_balance': '1660.50',
        'institution_code': 'bo.bnb',
        'last4': '4242',
      });
    },
  );

  test('a cash account sends neither bank nor last four', () async {
    final adapter = RoutedStubAdapter({
      'POST /v1/accounts': (201, accountJson()),
    });

    await DioAccountsRepository(stubDio(adapter)).create(
      AccountDraft(
        name: 'Efectivo',
        type: AccountType.cash,
        openingBalance: Money(Decimal.zero, 'BOB'),
        institutionCode: 'bo.bnb',
        last4: '4242',
      ),
      catalog,
    );

    expect(
      (adapter.sentTo('POST /v1/accounts')! as Map).keys,
      unorderedEquals(['name', 'type', 'currency', 'opening_balance']),
    );
  });

  test('edits only what changed', () async {
    final adapter = RoutedStubAdapter({
      'PATCH /v1/accounts/a1': (200, accountJson()),
    });

    await DioAccountsRepository(stubDio(adapter))
        .update('a1', catalog: catalog, name: 'Billetera');

    expect(adapter.sentTo('PATCH /v1/accounts/a1'), {'name': 'Billetera'});
  });

  test('RF-15 a used account answers account_currency_locked', () async {
    final adapter = RoutedStubAdapter({
      'PATCH /v1/accounts/a1': (
        409,
        {'code': 'account_currency_locked', 'detail': 'La cuenta ya se usó'},
      ),
    });

    await expectLater(
      DioAccountsRepository(stubDio(adapter))
          .update('a1', catalog: catalog, currency: 'CLP'),
      throwsA(
        isA<ApiException>().having(
          (e) => e.code,
          'code',
          ApiException.accountCurrencyLocked,
        ),
      ),
    );
  });

  test('asks the banks of the country of that currency', () async {
    final adapter = RoutedStubAdapter({
      'GET /v1/countries': (
        200,
        [
          {'code': 'CL', 'name': 'Chile', 'currency': 'CLP'},
          {'code': 'BO', 'name': 'Bolivia', 'currency': 'BOB'},
        ],
      ),
      'GET /v1/institutions': (
        200,
        [
          {
            'code': 'bo.bnb',
            'name': 'Banco Nacional de Bolivia',
            'short_name': 'BNB',
            'kind': 'bank',
          },
        ],
      ),
    });

    final banks = await DioAccountsRepository(stubDio(adapter))
        .institutionsFor('BOB');

    expect(adapter.requests.last.queryParameters, {'country': 'BO'});
    expect(banks.single.shortName, 'BNB');
  });

  test('a currency with no country has no banks to offer', () async {
    final adapter = RoutedStubAdapter({
      'GET /v1/countries': (
        200,
        [
          {'code': 'BO', 'name': 'Bolivia', 'currency': 'BOB'},
        ],
      ),
    });

    final banks = await DioAccountsRepository(stubDio(adapter))
        .institutionsFor('EUR');

    expect(banks, isEmpty);
    expect(adapter.requests, hasLength(1));
  });
}
