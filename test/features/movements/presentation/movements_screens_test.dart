import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/movements/data/demo_movements_repository.dart';
import 'package:moneymap_app/features/movements/data/goal_movements_repository.dart';
import 'package:moneymap_app/features/movements/data/movements_repository.dart';

import '../../../helpers/app_harness.dart';
import '../../map/fake_map_repository.dart';

void main() {
  late DemoMovementsRepository movements;
  late FakeMapRepository map;
  late AppHarness app;

  setUp(() {
    movements = DemoMovementsRepository(pageSize: 4);
    // A calendar month: the sheet offers months, not periods.
    map = FakeMapRepository();
    app =
        AppHarness(
            extraOverrides: [
              accountsRepositoryProvider.overrideWithValue(
                DemoAccountsRepository(),
              ),
              categoriesRepositoryProvider.overrideWithValue(
                DemoCategoriesRepository(),
              ),
              movementsRepositoryProvider.overrideWithValue(movements),
              goalMovementsRepositoryProvider.overrideWithValue(
                DemoGoalMovementsRepository(),
              ),
              mapRepositoryProvider.overrideWithValue(map),
            ],
          )
          // "Hoy" is the 18th, the day of the first two demo movements.
          ..now = DateTime(2026, 10, 18, 12);
  });
  tearDown(() => app.dispose());

  testWidgets('groups the history by day, the newest first', (tester) async {
    await app.pump(tester, location: AppRoutes.movements);

    expect(find.text('HOY'), findsOneWidget);
    expect(find.text('AYER'), findsOneWidget);
    expect(find.text('Almuerzo'), findsOneWidget);
    expect(find.text('−Bs 35,50'), findsOneWidget);
    expect(find.text(r'−$ 15'), findsOneWidget);
    expect(find.text('+Bs 6.000'), findsOneWidget);
  });

  testWidgets('loads the next page with "Ver más"', (tester) async {
    await app.pump(tester, location: AppRoutes.movements);
    expect(find.byKey(const Key('movement_m5')), findsNothing);

    await tester.scrollUntilVisible(
      find.byKey(const Key('movements_more')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tapVisible(tester, find.byKey(const Key('movements_more')));

    expect(find.byKey(const Key('movement_m5')), findsOneWidget);
    expect(find.byKey(const Key('movements_more')), findsNothing);
  });

  testWidgets('"Ingresos" shows only incomes', (tester) async {
    await app.pump(tester, location: AppRoutes.movements);

    await tapVisible(tester, find.byKey(const Key('movements_kind_income')));

    expect(find.text('Sueldo'), findsOneWidget);
    expect(find.text('Almuerzo'), findsNothing);
  });

  testWidgets('REQ-056 "Transferencias" shows only transfers', (tester) async {
    await app.pump(tester, location: AppRoutes.movements);

    await tapVisible(tester, find.byKey(const Key('movements_kind_transfer')));
    await tester.scrollUntilVisible(
      find.byKey(const Key('movements_more')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tapVisible(tester, find.byKey(const Key('movements_more')));

    expect(find.byKey(const Key('movement_m5')), findsOneWidget);
    expect(find.text('Almuerzo'), findsNothing);
    expect(find.text('Sueldo'), findsNothing);
  });

  testWidgets('REQ-056 "Metas" shows the contributions and withdrawals', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.movements);

    await tapVisible(tester, find.byKey(const Key('movements_kind_goals')));

    expect(find.text('Retiro de Fondo de emergencia'), findsOneWidget);
    expect(find.text('Aporte a Fondo de emergencia'), findsNWidgets(2));
    expect(find.text('+Bs 100'), findsOneWidget);
    expect(find.text('−Bs 300'), findsOneWidget);
    expect(find.text('Almuerzo'), findsNothing);

    // Another chip goes back to the history.
    await tapVisible(tester, find.byKey(const Key('movements_kind_all')));
    expect(find.text('Almuerzo'), findsOneWidget);
    expect(find.text('Retiro de Fondo de emergencia'), findsNothing);
  });

  testWidgets('filters by account, with transfers that arrive there', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.movements);

    await tapVisible(tester, find.byKey(const Key('movements_filters')));
    // Accounts in BOB and USD: each one says its currency.
    expect(find.text('Efectivo · BOB'), findsOneWidget);
    await tapVisible(
      tester,
      find.byKey(const Key('filters_account_demo-cash')),
    );
    await tapVisible(tester, find.byKey(const Key('filters_apply')));

    expect(find.text('Almuerzo'), findsOneWidget);
    expect(find.text('Sueldo'), findsNothing);
    // The transfer from the card arrives in cash: money coming in.
    expect(find.text('+Bs 300'), findsOneWidget);
  });

  testWidgets('filters by dates: last month leaves out this month', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.movements);
    expect(find.text('Todo'), findsWidgets);

    await tapVisible(tester, find.byKey(const Key('movements_dates')));
    await tapVisible(tester, find.byKey(const Key('filters_dates_lastMonth')));
    await tapVisible(tester, find.byKey(const Key('filters_apply')));

    // The demo's movements are all of October; the clock is in October.
    expect(find.byKey(const Key('movements_empty')), findsOneWidget);
    expect(find.textContaining('Sep'), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('movements_filters')));
    await tapVisible(tester, find.byKey(const Key('filters_dates_thisMonth')));
    await tapVisible(tester, find.byKey(const Key('filters_apply')));

    expect(find.text('Almuerzo'), findsOneWidget);
    expect(find.text('Oct'), findsOneWidget);
  });

  testWidgets('a calendar month offers only months', (tester) async {
    await app.pump(tester, location: AppRoutes.movements);
    await tapVisible(tester, find.byKey(const Key('movements_dates')));

    expect(find.byKey(const Key('filters_dates_thisMonth')), findsOneWidget);
    expect(find.byKey(const Key('filters_dates_thisPeriod')), findsNothing);
  });

  testWidgets('a half month offers this half and the last one', (tester) async {
    map.safeToSpendRows['BOB']!
      ..['period_starts_on'] = '2026-10-16'
      ..['period_ends_on'] = '2026-10-31';
    await app.pump(tester, location: AppRoutes.movements);

    await tapVisible(tester, find.byKey(const Key('movements_dates')));
    expect(find.text('Esta quincena'), findsOneWidget);
    expect(find.text('Quincena anterior'), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('filters_dates_thisPeriod')));
    await tapVisible(tester, find.byKey(const Key('filters_apply')));

    expect(find.text('Almuerzo'), findsOneWidget);
    expect(find.text('16 oct – 31 oct'), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('movements_filters')));
    await tapVisible(tester, find.byKey(const Key('filters_dates_lastPeriod')));
    await tapVisible(tester, find.byKey(const Key('filters_apply')));
    // Back to the top: the dates pill is in the header of the list.
    await tester.scrollUntilVisible(
      find.byKey(const Key('movements_dates')),
      -200,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('1 oct – 15 oct'), findsOneWidget);
  });

  testWidgets('a week offers this week and the last one', (tester) async {
    map.safeToSpendRows['BOB']!
      ..['period_starts_on'] = '2026-10-12'
      ..['period_ends_on'] = '2026-10-18';
    await app.pump(tester, location: AppRoutes.movements);

    await tapVisible(tester, find.byKey(const Key('movements_dates')));

    expect(find.text('Esta semana'), findsOneWidget);
    expect(find.text('Semana anterior'), findsOneWidget);
  });

  testWidgets('searches the descriptions after a pause', (tester) async {
    await app.pump(tester, location: AppRoutes.movements);

    await tester.enterText(find.byKey(const Key('movements_search')), 'suel');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.text('Sueldo'), findsOneWidget);
    expect(find.text('Almuerzo'), findsNothing);
  });

  testWidgets('a category filter shows only its movements', (tester) async {
    await app.pump(tester, location: AppRoutes.movements);

    await tapVisible(tester, find.byKey(const Key('movements_filters')));
    await tapVisible(tester, find.byKey(const Key('filters_category_c-home')));
    await tapVisible(tester, find.byKey(const Key('filters_apply')));

    expect(find.text('Alquiler'), findsOneWidget);
    expect(find.text('Almuerzo'), findsNothing);
  });

  testWidgets(
    'RF-6 edits a movement and offers only accounts in its currency',
    (tester) async {
      await app.pump(tester, location: AppRoutes.movements);
      await tapVisible(tester, find.byKey(const Key('movement_m1')));

      await tapVisible(tester, find.byKey(const Key('movement_account')));
      expect(find.byKey(const Key('movement_account_demo-usd')), findsNothing);
      expect(find.byKey(const Key('movement_account_demo-bnb')), findsWidgets);
      await tapVisible(
        tester,
        find.byKey(const Key('movement_account_demo-bnb')).last,
      );
      await tester.enterText(
        find.byKey(const Key('movement_description')),
        'Almuerzo con equipo',
      );
      await tapVisible(tester, find.byKey(const Key('movement_save')));

      final saved = movements.rows.firstWhere((r) => r['id'] == 'm1');
      expect(saved['account_id'], 'demo-bnb');
      expect(saved['description'], 'Almuerzo con equipo');
      expect(saved['currency'], 'BOB');
      expect(find.text('Almuerzo con equipo'), findsOneWidget);
    },
  );

  for (final description in ['-', '...', '🐶', '🐶🐱']) {
    testWidgets('BUG-004 a description of only "$description" is not saved', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.movements);
      await tapVisible(tester, find.byKey(const Key('movement_m1')));
      final before = movements.rows.firstWhere((r) => r['id'] == 'm1');
      final original = before['description'];

      await tester.enterText(
        find.byKey(const Key('movement_description')),
        description,
      );
      await tester.pump();

      expect(
        find.text(
          'La descripción necesita letras o números, no solo símbolos o emojis',
        ),
        findsOneWidget,
      );
      // Guardar no hace nada mientras la descripción no tenga texto.
      await tester.tap(
        find.byKey(const Key('movement_save')),
        warnIfMissed: false,
      );
      await tester.pumpAndSettle();
      final after = movements.rows.firstWhere((r) => r['id'] == 'm1');
      expect(after['description'], original);
    });
  }

  testWidgets('BUG-004 an empty description or one with text still saves', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.movements);
    await tapVisible(tester, find.byKey(const Key('movement_m1')));

    await tester.enterText(
      find.byKey(const Key('movement_description')),
      'Netflix 🎬',
    );
    await tapVisible(tester, find.byKey(const Key('movement_save')));

    final saved = movements.rows.firstWhere((r) => r['id'] == 'm1');
    expect(saved['description'], 'Netflix 🎬');
  });

  testWidgets('BUG-050 a row with a description keeps its category', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.movements);

    // "Almuerzo" es la descripción; la categoría y la cuenta van debajo.
    expect(find.text('Almuerzo'), findsOneWidget);
    expect(find.text('Comida · Efectivo'), findsOneWidget);
  });

  testWidgets('deletes a movement after confirming', (tester) async {
    await app.pump(tester, location: AppRoutes.movements);
    await tapVisible(tester, find.byKey(const Key('movement_m2')));

    await tapVisible(tester, find.byKey(const Key('movement_delete')));
    await tapVisible(tester, find.byKey(const Key('movement_delete_confirm')));

    expect(movements.rows.any((r) => r['id'] == 'm2'), isFalse);
    expect(find.text('Netflix'), findsNothing);
  });

  testWidgets('renders without overflow at 200 % text', (tester) async {
    await app.pump(tester, location: AppRoutes.movements, textScale: 2);
    expect(tester.takeException(), isNull);

    await app.pump(tester, location: AppRoutes.movement('m1'), textScale: 2);
    expect(tester.takeException(), isNull);
  });
}
