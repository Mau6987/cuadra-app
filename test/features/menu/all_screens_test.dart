import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/goals/data/demo_goals_repository.dart';
import 'package:moneymap_app/features/goals/data/goals_repository.dart';
import 'package:moneymap_app/features/goals/presentation/goals_screen.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/menu/presentation/all_screens_screen.dart';
import 'package:moneymap_app/features/settings/presentation/personalization_screen.dart';

import '../../helpers/app_harness.dart';
import '../map/fake_map_repository.dart';

void main() {
  late AppHarness app;

  setUp(() {
    app = AppHarness(
      extraOverrides: [
        mapRepositoryProvider.overrideWithValue(FakeMapRepository()),
        accountsRepositoryProvider.overrideWithValue(DemoAccountsRepository()),
        goalsRepositoryProvider.overrideWithValue(DemoGoalsRepository()),
      ],
    );
  });
  tearDown(() => app.dispose());

  Finder row(String id) => find.byKey(Key('menu_$id'));

  Future<void> scrollTo(WidgetTester tester, String id) =>
      tester.scrollUntilVisible(row(id), 120);

  testWidgets('opens from the Map, next to Ajustes', (tester) async {
    await app.pump(tester, location: AppRoutes.home);

    await tapVisible(tester, find.byKey(const Key('map_all_screens')));

    expect(find.byType(AllScreensScreen), findsOneWidget);
    expect(find.text('Todas las pantallas'), findsOneWidget);
  });

  testWidgets('lists every screen, none marked to come (MM-181)', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.allScreens);

    for (final id in [
      'map',
      'safe_to_spend',
      'money_flow',
      'money_story',
      'notices',
      'quick_add',
      'movements',
      'accounts',
      'accounts_new',
      'income',
      'fixed_expenses',
      'goals',
      'goals_new',
      'scenarios',
      'budgets',
      'settings',
      'profile',
      'personalization',
      'categories',
      'plans',
    ]) {
      await scrollTo(tester, id);
      expect(row(id), findsOneWidget, reason: id);
    }
    // Avisos and Planes exist now: nothing says "Pronto".
    expect(find.text('Pronto'), findsNothing);
  });

  testWidgets('a tab opens as the tab', (tester) async {
    await app.pump(tester, location: AppRoutes.allScreens);
    await scrollTo(tester, 'goals');

    await tapVisible(tester, row('goals'));

    expect(find.byType(GoalsScreen), findsOneWidget);
    expect(find.byType(AllScreensScreen), findsNothing);
  });

  testWidgets('another screen opens over the menu and back returns', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.allScreens);
    await scrollTo(tester, 'personalization');

    await tapVisible(tester, row('personalization'));
    expect(find.byType(PersonalizationScreen), findsOneWidget);

    await tapVisible(tester, find.byTooltip('Volver').first);
    expect(find.byType(AllScreensScreen), findsOneWidget);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    await app.pump(tester, location: AppRoutes.allScreens, textScale: 2);

    expect(tester.takeException(), isNull);
  });
}
