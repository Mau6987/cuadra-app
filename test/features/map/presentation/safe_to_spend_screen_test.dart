import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../../helpers/app_harness.dart';
import '../fake_map_repository.dart';

void main() {
  late FakeMapRepository map;
  late AppHarness app;

  setUp(() {
    map = FakeMapRepository();
    app = AppHarness(
      extraOverrides: [mapRepositoryProvider.overrideWithValue(map)],
    );
  });
  tearDown(() => app.dispose());

  Future<void> openFromMap(WidgetTester tester, {double textScale = 1}) async {
    await app.pump(tester, location: AppRoutes.home, textScale: textScale);
    await tapVisible(tester, find.byKey(const Key('map_safe_to_spend')));
  }

  Finder inList(String text) =>
      find.descendant(of: find.byType(ListView), matching: find.text(text));

  testWidgets('RF-3 the PRD §6.10 case: 2.500 − 700 − 500 − 300 = 1.000', (
    tester,
  ) async {
    await openFromMap(tester);

    expect(find.text('Saldo actual'), findsOneWidget);
    expect(find.text('Pagos fijos'), findsOneWidget);
    expect(find.text('Ahorro planificado'), findsOneWidget);
    expect(find.text('Aportes a metas'), findsOneWidget);
    // Once in the chart and once in the list.
    expect(inList('Bs 2.500'), findsNWidgets(2));
    // The chart takes away bare numbers; the list keeps the symbol.
    for (final amount in ['700', '500', '300']) {
      expect(inList('−$amount'), findsOneWidget);
      expect(inList('−Bs $amount'), findsOneWidget);
    }
    expect(inList('Bs 1.000'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Estimación basada en tus datos'),
      100,
    );
  });

  testWidgets('shows the currency the Map showed', (tester) async {
    await app.pump(tester, location: AppRoutes.home);
    await tapVisible(tester, find.byKey(const Key('map_currency_USD')));
    await tapVisible(tester, find.byKey(const Key('map_safe_to_spend')));

    expect(inList(r'$ 470'), findsNWidgets(2));
    expect(inList(r'$ 350'), findsOneWidget);
    // RF-6: planned savings belong to the main currency only.
    expect(find.byKey(const Key('safe_to_spend_edit_savings')), findsNothing);
  });

  testWidgets('RF-4 offers to define planned savings never set', (
    tester,
  ) async {
    map.safeToSpendRows['BOB'] = {
      ...map.safeToSpendRows['BOB']!,
      'planned_savings': null,
      'safe_to_spend': '1500.00',
    };

    await openFromMap(tester);

    expect(find.byKey(const Key('safe_to_spend_edit_savings')), findsNothing);
    await tapVisible(
      tester,
      find.byKey(const Key('safe_to_spend_define_savings')),
    );
    expect(find.text('Moneda y ahorro'), findsOneWidget);
  });

  testWidgets('RF-9 a negative result stays negative, with its text', (
    tester,
  ) async {
    map.safeToSpendRows['BOB'] = {
      'safe_to_spend': '-300.00',
      'current_balance': '500.00',
      'pending_recurring': '800.00',
      'planned_savings': '0.00',
      'goal_contributions': '0.00',
    };

    await openFromMap(tester);

    expect(inList('Bs −300'), findsOneWidget);
    expect(find.byKey(const Key('safe_to_spend_negative')), findsOneWidget);
  });

  testWidgets('RF-15 an error offers to retry instead of zeros', (
    tester,
  ) async {
    map.failNext = ApiException.network;

    // Opened straight, as a deep link.
    await app.pump(tester, location: '${AppRoutes.safeToSpend}?currency=BOB');

    expect(find.byKey(const Key('safe_to_spend_error')), findsOneWidget);
    expect(inList('Bs 0'), findsNothing);
    await tapVisible(tester, find.byKey(const Key('safe_to_spend_retry')));
    expect(inList('Bs 1.000'), findsOneWidget);
  });

  testWidgets('RF-12 private mode hides the breakdown', (tester) async {
    app.container
        .read(preferencesProvider.notifier)
        .apply(const UserPreferences(privateMode: true));

    await openFromMap(tester);

    expect(inList('Bs 2.500'), findsNothing);
    expect(inList('•••'), findsNWidgets(9));
  });

  testWidgets('back returns to the Map', (tester) async {
    await openFromMap(tester);

    await tapVisible(tester, find.byKey(const Key('safe_to_spend_back')));

    expect(find.byKey(const Key('map_list')), findsOneWidget);
  });

  testWidgets('fits a small phone with text at 200 %', (tester) async {
    await openFromMap(tester, textScale: 2);

    expect(tester.takeException(), isNull);
    expect(find.text('Saldo actual'), findsOneWidget);
  });
}
