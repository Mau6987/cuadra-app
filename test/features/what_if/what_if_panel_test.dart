import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/map/data/static_map_repository.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';
import 'package:moneymap_app/features/what_if/data/what_if_repository.dart';
import 'package:moneymap_app/features/what_if/domain/what_if.dart';
import 'package:moneymap_app/features/what_if/domain/what_if_base.dart';

import '../../helpers/app_harness.dart';

/// The demo base, recording each period/currency/source; the next one can fail.
class _Bases implements WhatIfRepository {
  final asked = <(String, WhatIfPeriod, String?)>[];
  bool failNext = false;

  @override
  Future<WhatIfBase> baseline({
    required String currency,
    required WhatIfPeriod period,
    required String? accountId,
    required int decimals,
  }) async {
    asked.add((currency, period, accountId));
    if (failNext) {
      failNext = false;
      throw const ApiException(ApiException.network);
    }
    return await const DemoWhatIfRepository().baseline(
      currency: currency,
      period: period,
      accountId: accountId,
      decimals: decimals,
    );
  }

  @override
  Future<WhatIfResult> simulate(
    String currency,
    List<WhatIfChange> changes, {
    required int decimals,
  }) => throw UnimplementedError();
}

void main() {
  late _Bases bases;
  late AppHarness app;

  setUp(() {
    bases = _Bases();
    app = AppHarness(
      extraOverrides: [
        accountsRepositoryProvider.overrideWithValue(DemoAccountsRepository()),
        categoriesRepositoryProvider.overrideWithValue(
          DemoCategoriesRepository(),
        ),
        mapRepositoryProvider.overrideWithValue(const StaticMapRepository()),
        whatIfRepositoryProvider.overrideWithValue(bases),
      ],
    );
  });
  tearDown(() => app.dispose());

  Future<void> open(WidgetTester tester, {double textScale = 1}) async {
    await app.pump(tester, location: AppRoutes.scenarios, textScale: textScale);
    await tapVisible(tester, find.text('What If?'));
  }

  Slider slider(WidgetTester tester, String key) =>
      tester.widget<Slider>(find.byKey(Key('what_if_slider_$key')));

  testWidgets('RF-20 loads the period rows and the total', (tester) async {
    await open(tester);

    expect(find.text('Total del periodo'), findsOneWidget);
    expect(find.text('Bs 7.650'), findsOneWidget);
    expect(find.text('Gastos'), findsOneWidget);
    expect(find.text('Ingresos'), findsOneWidget);
    expect(find.text('Vivienda'), findsOneWidget);
    expect(find.text('Fondo de emergencia'), findsOneWidget);
    expect(find.text('Llegas en 15 meses'), findsOneWidget);
    expect(find.text('Llegas en 54 meses'), findsOneWidget);
  });

  testWidgets('moves a slider and recalculates the total at once', (
    tester,
  ) async {
    await open(tester);

    slider(tester, 'expense:demo-expense-home').onChanged!(150);
    await tester.pumpAndSettle();

    expect(find.text('Bs 6.400'), findsOneWidget);
    expect(find.text('3.750'), findsOneWidget);
    expect(find.byKey(const Key('what_if_reset')), findsOneWidget);
  });

  testWidgets('types an amount and recalculates the total', (tester) async {
    await open(tester);

    await tester.enterText(
      find.byKey(const Key('what_if_amount_expense:demo-expense-home')),
      '3000',
    );
    await tester.pumpAndSettle();

    expect(find.text('Bs 7.150'), findsOneWidget);
  });

  testWidgets('reset goes back to the real amounts', (tester) async {
    await open(tester);
    slider(tester, 'expense:demo-expense-home').onChanged!(150);
    await tester.pumpAndSettle();

    await tapVisible(tester, find.byKey(const Key('what_if_reset')));

    expect(find.text('Bs 7.650'), findsOneWidget);
    expect(find.byKey(const Key('what_if_reset')), findsNothing);
  });

  testWidgets('RF-20 another period asks the API again', (tester) async {
    await open(tester);

    await tapVisible(tester, find.text('Semana'));

    expect(bases.asked.last.$2, WhatIfPeriod.weekly);
    expect(find.text('Bs 1.765,39'), findsOneWidget);
  });

  testWidgets('another currency resets the source and asks in it', (
    tester,
  ) async {
    await open(tester);

    await tapVisible(tester, find.byKey(const Key('what_if_currency')));
    await tapVisible(tester, find.text('USD').last);

    expect(bases.asked.last.$1, 'USD');
    expect(bases.asked.last.$3, isNull);
    expect(find.text(r'$ 600'), findsOneWidget);
  });

  testWidgets('changing the source asks for that account', (tester) async {
    await open(tester);

    await tapVisible(tester, find.byKey(const Key('what_if_source')));
    await tapVisible(tester, find.text('Efectivo').last);

    expect(bases.asked.last.$3, isNotNull);
  });

  testWidgets('RF-16 a failure offers a retry', (tester) async {
    bases.failNext = true;
    await open(tester);

    expect(find.byKey(const Key('what_if_retry')), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('what_if_retry')));

    expect(find.text('Total del periodo'), findsOneWidget);
    expect(bases.asked, hasLength(2));
  });

  testWidgets('RF-17 private mode hides the amounts', (tester) async {
    app.container
        .read(preferencesProvider.notifier)
        .apply(const UserPreferences(privateMode: true));
    await open(tester);

    expect(find.text('Bs 7.650'), findsNothing);
    expect(find.textContaining('7.650'), findsNothing);
    expect(find.text('•••'), findsWidgets);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    await open(tester, textScale: 2);

    expect(tester.takeException(), isNull);
  });
}
