import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/budgets/data/budgets_repository.dart';
import 'package:moneymap_app/features/budgets/data/demo_budgets_repository.dart';
import 'package:moneymap_app/features/budgets/presentation/budgets_screen.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/forecast/presentation/forecast_screen.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/money_flow/presentation/money_flow_screen.dart';
import 'package:moneymap_app/features/movements/presentation/movements_controller.dart';
import 'package:moneymap_app/features/notifications/data/inbox_repository.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';
import 'package:moneymap_app/features/recurring/data/demo_recurring_repository.dart';
import 'package:moneymap_app/features/recurring/data/recurring_repository.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_screen.dart';

import '../../../helpers/app_harness.dart';
import '../fake_map_repository.dart';

void main() {
  late DemoRecurringRepository recurring;
  late FakeMapRepository map;
  late AppHarness app;

  setUp(() {
    map = FakeMapRepository();
    recurring = DemoRecurringRepository();
    // A total apart from the Forecast's Bs 2.500, so it is found once.
    map.safeToSpendRows['BOB']!['current_balance'] = '2400.00';
    // Two budgets in BOB, one of them overspent; none in USD.
    final budgets = DemoBudgetsRepository(now: () => DateTime(2026, 10, 15));
    budgets.rows
      ..removeLast()
      ..[1] = (
        'b2',
        'c-transport',
        'Transporte',
        'BOB',
        '800.00',
        '1000.00',
        'too_fast',
        '2000.00',
      );
    app = AppHarness(
      extraOverrides: [
        mapRepositoryProvider.overrideWithValue(map),
        accountsRepositoryProvider.overrideWithValue(DemoAccountsRepository()),
        categoriesRepositoryProvider.overrideWithValue(
          DemoCategoriesRepository(),
        ),
        budgetsRepositoryProvider.overrideWithValue(budgets),
        // Two unread notices, for the bell (BUG-022).
        inboxRepositoryProvider.overrideWithValue(DemoInboxRepository()),
        recurringRepositoryProvider.overrideWithValue(recurring),
      ],
    );
  });
  tearDown(() => app.dispose());

  Future<void> open(WidgetTester tester, {double textScale = 1}) =>
      app.pump(tester, location: AppRoutes.home, textScale: textScale);

  testWidgets('RF-1 opens on the main currency Safe to Spend and its month', (
    tester,
  ) async {
    await open(tester);

    expect(find.text('Bs 2.400'), findsOneWidget);
    expect(find.text('+Bs 12.000'), findsOneWidget);
    expect(find.text('−Bs 6.300'), findsOneWidget);
    // The fixed payments still to pay this period, the red of the ring.
    expect(find.text('Bs 700'), findsOneWidget);
    expect(find.text('Por pagar'), findsOneWidget);
    expect(find.text('Moneda principal'), findsOneWidget);
    // The test clock is 15 Oct; the period ends 31 Oct.
    expect(find.text('Vas bien · quedan 16 días'), findsOneWidget);
    expect(find.text('Oct 2026'), findsOneWidget);
    expect(find.text('AQ'), findsOneWidget);
  });

  testWidgets('"Por pagar" opens the fixed payments to register them', (
    tester,
  ) async {
    await open(tester);

    await tapVisible(tester, find.byKey(const Key('map_payables')));

    expect(find.byType(RecurringScreen), findsOneWidget);
  });

  testWidgets('RF-3 one tab per currency, none that adds them up', (
    tester,
  ) async {
    await open(tester);

    expect(find.byKey(const Key('map_currency_BOB')), findsOneWidget);
    expect(find.byKey(const Key('map_currency_USD')), findsOneWidget);
    expect(find.byKey(const Key('map_currency_ALL')), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('map_currency_USD')));

    expect(find.text(r'$ 470'), findsOneWidget);
    expect(find.text(r'+$ 800'), findsOneWidget);
    expect(find.text('Dólar estadounidense'), findsOneWidget);
    expect(find.text('Bs 2.400'), findsNothing);
  });

  testWidgets('shows the budgets with how much of each is used', (
    tester,
  ) async {
    await open(tester);

    await tester.scrollUntilVisible(find.byKey(const Key('map_budgets')), 100);
    expect(find.text('Presupuestos'), findsOneWidget);
    expect(find.text('60 %'), findsOneWidget);
    // Overspent: the API's number, the bar stops at full.
    expect(find.text('125 %'), findsOneWidget);

    await tapVisible(tester, find.text('Presupuestos'));
    expect(find.byType(BudgetsScreen), findsOneWidget);
  });

  testWidgets('a currency without budgets invites to create the first', (
    tester,
  ) async {
    await open(tester);
    await tapVisible(tester, find.byKey(const Key('map_currency_USD')));

    expect(find.byKey(const Key('map_budgets')), findsNothing);
    await tester.scrollUntilVisible(
      find.byKey(const Key('map_budgets_empty')),
      100,
    );
    await tapVisible(tester, find.byKey(const Key('map_budgets_empty')));
    expect(find.text('Nuevo presupuesto'), findsOneWidget);
  });

  testWidgets('shows the Money Flow groups, a negative Disponible too', (
    tester,
  ) async {
    await open(tester);

    await tester.scrollUntilVisible(
      find.byKey(const Key('map_money_flow')),
      100,
    );
    expect(find.text('Money Flow'), findsOneWidget);
    expect(find.text('Necesidades'), findsOneWidget);
    expect(find.text('Bs 5.000'), findsOneWidget);
    expect(find.text('Estilo de vida'), findsOneWidget);
    expect(find.text('Bs 3.500'), findsOneWidget);
    expect(find.text('Bs −500'), findsOneWidget);

    // RF-17: Money Flow opens in the currency the Map shows.
    await tapVisible(tester, find.text('Money Flow'));
    expect(
      tester.widget<MoneyFlowScreen>(find.byType(MoneyFlowScreen)).currencyCode,
      'BOB',
    );
  });

  testWidgets('shows the balance in 30 days and opens the Forecast', (
    tester,
  ) async {
    await open(tester);

    await tester.scrollUntilVisible(find.byKey(const Key('map_forecast')), 100);
    expect(find.text('En 30 días · 20 nov'), findsOneWidget);
    expect(find.text('Bs 3.000'), findsOneWidget);
    expect(find.text('Bs 2.500'), findsOneWidget);
    expect(find.text('+Bs 3.000'), findsOneWidget);
    expect(find.text('−Bs 700'), findsOneWidget);
    // It also says the everyday spending it takes off (QA 2026-10-30).
    expect(find.byKey(const Key('map_forecast_variable')), findsOneWidget);
    expect(find.text('−Bs 1.500'), findsOneWidget);

    // Opens in the currency the Map shows.
    await tapVisible(tester, find.byKey(const Key('map_forecast')));
    expect(
      tester.widget<ForecastScreen>(find.byType(ForecastScreen)).currencyCode,
      'BOB',
    );
  });

  testWidgets('hides the Forecast card when it fails', (tester) async {
    map.forecastRows.clear();
    await open(tester);

    await tester.scrollUntilVisible(
      find.byKey(const Key('map_money_flow')),
      100,
    );
    expect(find.byKey(const Key('map_forecast')), findsNothing);
  });

  testWidgets('"Todas" shows every currency apart, never a total', (
    tester,
  ) async {
    await open(tester);

    await tapVisible(tester, find.byKey(const Key('map_currency_ALL')));

    expect(find.byKey(const Key('map_all')), findsOneWidget);
    expect(find.text('Cada moneda por separado, sin sumarlas'), findsOneWidget);
    expect(find.text('BOB · Boliviano · principal'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const Key('map_all_BOB')),
        matching: find.text('Bs 2.400'),
      ),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(find.byKey(const Key('map_all_USD')), 100);
    expect(
      find.descendant(
        of: find.byKey(const Key('map_all_USD')),
        matching: find.text(r'$ 470'),
      ),
      findsOneWidget,
    );
    // Only each currency's block: no other-currency cards nor budgets.
    expect(find.byKey(const Key('map_budgets')), findsNothing);

    // Back to one currency.
    await tester.scrollUntilVisible(
      find.byKey(const Key('map_currency_USD')),
      -100,
    );
    await tapVisible(tester, find.byKey(const Key('map_currency_USD')));
    expect(find.byKey(const Key('map_all')), findsNothing);
  });

  testWidgets('"Todas" fits a small phone with text at 200 %', (tester) async {
    await open(tester, textScale: 2);
    await tapVisible(tester, find.byKey(const Key('map_currency_ALL')));

    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('map_all')), findsOneWidget);
  });

  testWidgets('Efectivo and Tarjeta show the main account; a tap unfolds '
      'the others', (tester) async {
    map.accountRows = [
      {
        'id': 'a1',
        'name': 'Efectivo',
        'type': 'cash',
        'currency': 'BOB',
        'current_balance': '900.00',
        'is_default': true,
      },
      {
        'id': 'a2',
        'name': 'Banco Nacional de Bolivia',
        'type': 'card',
        'currency': 'BOB',
        'current_balance': '1600.00',
        'institution_short_name': 'BNB',
        'last4': '4821',
      },
      {
        'id': 'a3',
        'name': 'Banco Unión',
        'type': 'card',
        'currency': 'BOB',
        'current_balance': '700.00',
        'institution_short_name': 'BU',
        'last4': '0712',
      },
      {
        'id': 'a4',
        'name': 'Wise',
        'type': 'card',
        'currency': 'USD',
        'current_balance': '470.00',
        'last4': '5521',
      },
    ];

    await open(tester);
    await tester.scrollUntilVisible(find.byKey(const Key('map_accounts')), 100);

    expect(find.text('Efectivo'), findsWidgets);
    expect(find.text('Bs 900'), findsOneWidget);
    expect(find.text('Tarjeta'), findsOneWidget);
    expect(find.text('Bs 1.600'), findsOneWidget);
    expect(find.text('BNB •• 4821'), findsOneWidget);
    expect(find.text('+1 más'), findsOneWidget);
    // The other card stays folded; Wise is another currency.
    expect(find.text('Banco Unión'), findsNothing);
    expect(find.text('Wise'), findsNothing);

    await tapVisible(tester, find.byKey(const Key('map_accounts_card')));
    expect(find.byKey(const Key('map_accounts_more')), findsOneWidget);
    expect(find.text('Banco Unión'), findsOneWidget);
    expect(find.text('Bs 700,00'), findsOneWidget);

    // A single cash account has nothing to unfold.
    await tapVisible(tester, find.byKey(const Key('map_accounts_cash')));
    expect(find.text('Banco Unión'), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('map_accounts_card')));
    expect(find.text('Banco Unión'), findsNothing);
  });

  testWidgets('MM-185 the top bar stays while the Map scrolls', (tester) async {
    await open(tester);
    final bell = find.byKey(const Key('map_notices'));
    final before = tester.getTopLeft(bell);

    await tester.drag(find.byKey(const Key('map_list')), const Offset(0, -600));
    await tester.pumpAndSettle();

    expect(bell, findsOneWidget);
    expect(tester.getTopLeft(bell), before);
  });

  testWidgets('BUG-022 the bell shows how many notices are unread', (
    tester,
  ) async {
    await open(tester);

    final badge = tester.widget<Badge>(find.byKey(const Key('map_unread')));
    expect(badge.isLabelVisible, isTrue);
    expect(
      find.descendant(
        of: find.byKey(const Key('map_unread')),
        matching: find.text('2'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('QA 2026-10-30 what is due today offers to pay it', (
    tester,
  ) async {
    // Alquiler due on the test clock's day; the others next month.
    recurring.rows[1]['next_due_on'] = '2026-10-15';
    await open(tester);

    expect(find.byKey(const Key('map_due_payments')), findsOneWidget);
    expect(find.text('Tienes un pago para hoy'), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('map_due_pay_r2')));
    await tapVisible(
      tester,
      find.byKey(const Key('recurring_pay_account_demo-bnb')),
    );
    await tapVisible(tester, find.byKey(const Key('recurring_pay_confirm')));

    expect(recurring.paidFrom, ['demo-bnb']);
    expect(find.byKey(const Key('map_due_payments')), findsNothing);
  });

  testWidgets('BUG-025 the month chip shows a past month and its movements', (
    tester,
  ) async {
    await open(tester);

    await tapVisible(tester, find.byKey(const Key('map_month_chip')));
    await tapVisible(tester, find.byKey(const Key('map_month_2026-09')));

    expect(find.byKey(const Key('map_past_month')), findsOneWidget);
    expect(map.periods, contains('2026-09'));
    // Safe to Spend is only for now.
    expect(find.byKey(const Key('map_safe_to_spend')), findsNothing);

    await tapVisible(tester, find.byKey(const Key('map_back_to_now')));
    expect(find.byKey(const Key('map_safe_to_spend')), findsOneWidget);
  });

  testWidgets('BUG-025 "Ver los movimientos" opens that month', (tester) async {
    await open(tester);
    await tapVisible(tester, find.byKey(const Key('map_month_chip')));
    await tapVisible(tester, find.byKey(const Key('map_month_2026-09')));

    await tapVisible(tester, find.byKey(const Key('map_past_month_movements')));

    final query = app.container.read(movementsQueryProvider);
    expect(query.from, DateTime(2026, 9));
    expect(query.to, DateTime(2026, 9, 30));
  });

  testWidgets('a single currency has no picker', (tester) async {
    map.balanceRows = [map.balanceRows.first];

    await open(tester);

    expect(find.byKey(const Key('map_currency_BOB')), findsNothing);
    expect(find.byKey(const Key('map_currency_ALL')), findsNothing);
    expect(find.text('Bs 2.400'), findsOneWidget);
  });

  testWidgets('RF-9 a negative Safe to Spend shows as negative', (
    tester,
  ) async {
    map.safeToSpendRows['BOB'] = {
      ...map.safeToSpendRows['BOB']!,
      'safe_to_spend': '-200.00',
    };

    await open(tester);

    // The ring shows the total; the notice says the obligations are more.
    expect(find.text('Bs 2.400'), findsOneWidget);
    expect(find.byKey(const Key('map_negative')), findsOneWidget);
    expect(find.text('Quedan 16 días'), findsOneWidget);
  });

  testWidgets('RF-5 a month without movements or money shows the empty Map', (
    tester,
  ) async {
    map.positionRows['BOB'] = {
      'balance': '0.00',
      'income': '0.00',
      'expenses': '0.00',
      'saved': '0.00',
    };

    await open(tester);

    expect(find.byKey(const Key('map_empty')), findsOneWidget);
    expect(find.text('Bs —'), findsOneWidget);
    expect(find.text('Tu mapa está vacío'), findsOneWidget);
    expect(find.byKey(const Key('map_safe_to_spend')), findsNothing);
    // Efectivo and Tarjeta, each with its main account.
    expect(find.byKey(const Key('map_accounts_cash')), findsOneWidget);
    expect(find.byKey(const Key('map_accounts_card')), findsOneWidget);
    expect(find.text('BNB •• 4821'), findsOneWidget);
    // "Completa tu mapa", nothing done yet.
    expect(find.text('0 de 3'), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('map_setup_income')));
    expect(
      tester.widget<RecurringScreen>(find.byType(RecurringScreen)).type,
      CategoryType.income,
    );
  });

  testWidgets(
    'BUG-038 a new user with opening balances sees what is available',
    (tester) async {
      map.positionRows['BOB'] = {
        'balance': '2500.00',
        'income': '0.00',
        'expenses': '0.00',
        'saved': '0.00',
      };

      await open(tester);

      expect(find.byKey(const Key('map_safe_to_spend')), findsOneWidget);
      expect(find.byKey(const Key('map_empty')), findsNothing);
      expect(find.text('Bs —'), findsNothing);
      // Still a new user: "Completa tu mapa" stays.
      expect(find.text('0 de 3'), findsOneWidget);
    },
  );

  testWidgets('"Completa tu mapa" checks what the onboarding saved', (
    tester,
  ) async {
    map.positionRows['BOB'] = {
      'balance': '2500.00',
      'income': '0.00',
      'expenses': '0.00',
      'saved': '0.00',
    };
    map.onboardingRow = {...map.onboardingRow, 'income_rules': 1};

    await open(tester);

    expect(find.text('1 de 3'), findsOneWidget);
    // The income step is checked and no longer opens anything.
    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('no accounts yet: no Safe to Spend, an invitation', (
    tester,
  ) async {
    map.balanceRows = [];

    await open(tester);

    expect(find.byKey(const Key('map_empty')), findsOneWidget);
    expect(find.byKey(const Key('map_safe_to_spend')), findsNothing);
  });

  testWidgets('RF-15 an API error offers to retry instead of zeros', (
    tester,
  ) async {
    map.failNext = ApiException.network;

    await open(tester);

    expect(find.text('No pudimos calcular tu Safe to Spend'), findsOneWidget);
    expect(find.text('Bs 0'), findsNothing);

    await tapVisible(tester, find.byKey(const Key('map_retry')));

    expect(find.text('Bs 2.400'), findsOneWidget);
  });

  testWidgets('RF-11 private mode hides every amount', (tester) async {
    app.container
        .read(preferencesProvider.notifier)
        .apply(const UserPreferences(privateMode: true));

    await open(tester);

    expect(find.text('Bs 2.400'), findsNothing);
    expect(find.text('•••'), findsWidgets);
    expect(find.textContaining('Bs '), findsNothing);
  });

  testWidgets('RF-15 the eye reveals the amounts and hides them again', (
    tester,
  ) async {
    app.container
        .read(preferencesProvider.notifier)
        .apply(const UserPreferences(privateMode: true));

    await open(tester);

    await tapVisible(tester, find.byKey(const Key('map_show_amounts')));

    expect(find.text('Bs 2.400'), findsOneWidget);
    expect(find.byKey(const Key('map_hide_amounts')), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('map_hide_amounts')));

    expect(find.text('Bs 2.400'), findsNothing);
    expect(find.text('•••'), findsWidgets);
  });

  testWidgets('RF-15 without private mode the eye is not shown', (
    tester,
  ) async {
    await open(tester);

    expect(find.byKey(const Key('map_show_amounts')), findsNothing);
    expect(find.byKey(const Key('map_hide_amounts')), findsNothing);
    expect(find.text('Bs 2.400'), findsOneWidget);
  });

  testWidgets('the bar goes to the other tabs and to Quick Add', (
    tester,
  ) async {
    await open(tester);

    // Movimientos has its own test.
    await tapVisible(tester, find.byKey(const Key('nav_agenda')));
    expect(find.text('Agenda'), findsWidgets);

    await tapVisible(tester, find.byKey(const Key('nav_map')));
    expect(find.text('Bs 2.400'), findsOneWidget);
  });

  testWidgets('opens the Money Story from the Map (spec 006)', (tester) async {
    await open(tester);

    await tapVisible(tester, find.byKey(const Key('map_money_story')));

    expect(find.byKey(const Key('story_back')), findsOneWidget);
  });

  testWidgets('fits a small phone with text at 200 %', (tester) async {
    await open(tester, textScale: 2);

    expect(tester.takeException(), isNull);
    expect(find.text('Bs 2.400'), findsOneWidget);
  });
}
