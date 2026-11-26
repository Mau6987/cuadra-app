import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/goals/data/demo_goals_repository.dart';
import 'package:moneymap_app/features/goals/data/goals_repository.dart';
import 'package:moneymap_app/features/goals/presentation/goals_screen.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/map/presentation/map_screen.dart';

import '../features/map/fake_map_repository.dart';
import '../helpers/app_harness.dart';

/// MM-146: the tabs keep their place and the back button never leaves the
/// app from a tab other than the Map.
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

  Future<void> openMap(WidgetTester tester) async {
    await app.pump(tester);
    app.container.read(routerProvider).go(AppRoutes.home);
    await tester.pumpAndSettle();
  }

  testWidgets('switching tabs keeps the other tab alive, not rebuilt', (
    tester,
  ) async {
    await openMap(tester);
    await tapVisible(tester, find.byKey(const Key('nav_goals')));
    expect(find.byType(GoalsScreen), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('nav_map')));

    expect(find.byType(MapScreen), findsOneWidget);
    // Metas waits offstage with its scroll and its data.
    expect(find.byType(GoalsScreen, skipOffstage: false), findsOneWidget);
  });

  testWidgets('back on another tab goes to the Map, not out of the app', (
    tester,
  ) async {
    await openMap(tester);
    await tapVisible(tester, find.byKey(const Key('nav_goals')));
    expect(find.byType(GoalsScreen), findsOneWidget);

    final handled = await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(handled, isTrue);
    expect(find.byType(MapScreen), findsOneWidget);
  });

  testWidgets('back on a detail goes to its tab', (tester) async {
    await openMap(tester);
    await tapVisible(tester, find.byKey(const Key('nav_goals')));
    await tapVisible(tester, find.byKey(const Key('goal_g1')));

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(GoalsScreen), findsOneWidget);
  });
}
