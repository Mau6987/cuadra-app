import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/settings/data/demo_money_settings_repository.dart';
import 'package:moneymap_app/features/settings/data/money_settings_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

void main() {
  group('repository', () {
    test(
      'spec 003 RF-4 reads the planned savings from Safe to Spend',
      () async {
        final adapter = RoutedStubAdapter({
          'GET /v1/safe-to-spend': (
            200,
            {'currency': 'BOB', 'planned_savings': '500.00'},
          ),
        });

        final savings = await DioMoneySettingsRepository(stubDio(adapter))
            .plannedSavings(
              CurrencyCatalog(const [
                CurrencyInfo(
                  code: 'BOB',
                  name: 'Boliviano',
                  symbol: 'Bs',
                  decimals: 2,
                ),
              ]),
            );

        expect(savings, Money(Decimal.parse('500'), 'BOB'));
      },
    );

    test('never set is null', () async {
      final adapter = RoutedStubAdapter({
        'GET /v1/safe-to-spend': (
          200,
          {'currency': 'BOB', 'planned_savings': null},
        ),
      });

      expect(
        await DioMoneySettingsRepository(stubDio(adapter))
            .plannedSavings(CurrencyCatalog(const [])),
        isNull,
      );
    });

    test('RF-13 RF-14 sends each change on its own', () async {
      final adapter = RoutedStubAdapter({
        'PUT /v1/me/settings': (200, <String, dynamic>{}),
        'PUT /v1/me/currencies/EUR': (200, <String, dynamic>{}),
        'DELETE /v1/me/currencies/EUR': (204, null),
      });
      final repository = DioMoneySettingsRepository(stubDio(adapter));

      await repository.setMainCurrency('USD');
      expect(adapter.sentTo('PUT /v1/me/settings'), {'main_currency': 'USD'});
      await repository.setPlannedSavings(Money(Decimal.parse('300'), 'USD'));
      expect(adapter.sentTo('PUT /v1/me/settings'), {
        'planned_savings': '300.00',
      });
      await repository.addCurrency('EUR');
      await repository.removeCurrency('EUR');

      expect(
        adapter.requests.map((r) => '${r.method} ${r.path}'),
        containsAll([
          'PUT /v1/me/currencies/EUR',
          'DELETE /v1/me/currencies/EUR',
        ]),
      );
    });
  });

  group('screen', () {
    late DemoAccountsRepository accounts;
    late DemoMoneySettingsRepository settings;
    late AppHarness app;

    setUp(() {
      accounts = DemoAccountsRepository();
      settings = DemoMoneySettingsRepository(accounts);
      app = AppHarness(
        extraOverrides: [
          accountsRepositoryProvider.overrideWithValue(accounts),
          moneySettingsRepositoryProvider.overrideWithValue(settings),
        ],
      );
    });
    tearDown(() => app.dispose());

    bool removable(WidgetTester tester, String code) =>
        tester
            .widget<IconButton>(find.byKey(Key('money_settings_remove_$code')))
            .onPressed !=
        null;

    testWidgets('RF-14 the main one and one with accounts cannot leave', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settingsMoney);

      expect(find.text('BOB · Boliviano'), findsWidgets);
      expect(find.text('Es tu moneda principal'), findsOneWidget);
      expect(find.text('Tiene cuentas activas'), findsOneWidget);
      expect(removable(tester, 'BOB'), isFalse);
      expect(removable(tester, 'USD'), isFalse);
    });

    testWidgets('RF-14 adds a currency, which can then be removed', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settingsMoney);
      await tapVisible(tester, find.byKey(const Key('money_settings_add')));
      await tapVisible(tester, find.text('Euro').last);

      expect(find.byKey(const Key('money_settings_mine_EUR')), findsOneWidget);
      expect(removable(tester, 'EUR'), isTrue);

      await tapVisible(
        tester,
        find.byKey(const Key('money_settings_remove_EUR')),
      );
      expect(find.byKey(const Key('money_settings_mine_EUR')), findsNothing);
    });

    testWidgets('RF-13 changes the main currency after confirming', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settingsMoney);
      await tapVisible(tester, find.byKey(const Key('money_settings_main')));
      await tapVisible(tester, find.text('Dólar estadounidense').last);

      expect(
        find.text('Tus montos no cambian: solo cambia qué moneda ves primero.'),
        findsOneWidget,
      );
      await tapVisible(
        tester,
        find.byKey(const Key('money_settings_main_confirm')),
      );

      expect(accounts.catalog.singleWhere((c) => c.isMain).code, 'USD');
      expect(find.text('USD · Dólar estadounidense'), findsWidgets);
    });

    testWidgets('spec 003 RF-4 saves the planned savings, zero too', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settingsMoney);
      await tester.enterText(
        find.byKey(const Key('money_settings_savings')),
        '0',
      );
      await tapVisible(
        tester,
        find.byKey(const Key('money_settings_savings_save')),
      );

      expect(settings.savings, Decimal.zero);
      expect(find.text('Guardado'), findsOneWidget);
    });

    testWidgets('Ajustes opens it', (tester) async {
      await app.pump(tester, location: AppRoutes.settings);
      await tapVisible(tester, find.byKey(const Key('settings_money')));

      expect(find.byKey(const Key('money_settings_savings')), findsOneWidget);
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(tester, location: AppRoutes.settingsMoney, textScale: 2);
      expect(tester.takeException(), isNull);
    });
  });
}
