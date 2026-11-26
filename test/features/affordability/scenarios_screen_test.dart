import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/affordability/data/affordability_repository.dart';
import 'package:moneymap_app/features/affordability/data/demo_affordability_repository.dart';
import 'package:moneymap_app/features/affordability/domain/affordability.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';

import '../../helpers/app_harness.dart';

/// The demo answers, recording each question; one can fail.
class _Checks extends DemoAffordabilityRepository {
  final asked = <(Money, String?)>[];
  bool failNext = false;

  @override
  Future<AffordabilityResult> check(Money amount, {String? categoryId}) {
    asked.add((amount, categoryId));
    if (failNext) {
      failNext = false;
      throw const ApiException(ApiException.network);
    }
    return super.check(amount, categoryId: categoryId);
  }
}

void main() {
  late _Checks checks;
  late AppHarness app;

  setUp(() {
    checks = _Checks();
    app = AppHarness(
      extraOverrides: [
        accountsRepositoryProvider.overrideWithValue(DemoAccountsRepository()),
        categoriesRepositoryProvider.overrideWithValue(
          DemoCategoriesRepository(),
        ),
        affordabilityRepositoryProvider.overrideWithValue(checks),
      ],
    );
  });
  tearDown(() => app.dispose());

  Future<void> analyze(WidgetTester tester, String price) async {
    await tester.enterText(find.byKey(const Key('afford_amount')), price);
    await tester.pumpAndSettle();
    await tapVisible(tester, find.byKey(const Key('afford_analyze')));
  }

  testWidgets('RF-10 analyzes only with a price', (tester) async {
    await app.pump(tester, location: AppRoutes.scenarios);

    await tapVisible(tester, find.byKey(const Key('afford_analyze')));
    expect(checks.asked, isEmpty);

    await analyze(tester, '800');

    expect(checks.asked.single.$1.toApi(), '800.00');
    expect(find.text('Sí te alcanza'), findsOneWidget);
  });

  testWidgets('RF-10 the category is optional and goes with the question', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.scenarios);
    await tapVisible(tester, find.byKey(const Key('afford_category')));
    await tapVisible(tester, find.byKey(const Key('afford_category_c-fun')));
    await analyze(tester, '800');

    expect(find.text('Ocio'), findsOneWidget);
    expect(checks.asked.single.$2, 'c-fun');
  });

  testWidgets('RF-14 another currency is asked in it, not converted', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.scenarios);
    await tapVisible(tester, find.byKey(const Key('afford_currency')));
    await tapVisible(tester, find.text('USD').last);
    await analyze(tester, '100');

    expect(checks.asked.single.$1.currency, 'USD');
    expect(find.text(r'Te quedarían $ 250 después de todo'), findsOneWidget);
  });

  testWidgets('RF-14 only Mis monedas are offered', (tester) async {
    await app.pump(tester, location: AppRoutes.scenarios);
    await tapVisible(tester, find.byKey(const Key('afford_currency')));

    // The demo has BOB (main) and USD in Mis monedas; EUR and CLP not.
    expect(find.byKey(const Key('currency_option_USD')), findsOneWidget);
    expect(find.byKey(const Key('currency_option_EUR')), findsNothing);
    expect(find.byKey(const Key('currency_option_CLP')), findsNothing);
  });

  testWidgets('RF-16 nothing stays after leaving the tab', (tester) async {
    await app.pump(tester, location: AppRoutes.scenarios);
    await analyze(tester, '800');
    expect(find.byKey(const Key('afford_result')), findsOneWidget);

    app.container.read(routerProvider).go(AppRoutes.home);
    await tester.pumpAndSettle();
    app.container.read(routerProvider).go(AppRoutes.scenarios);
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('afford_result')), findsNothing);
  });

  testWidgets('RF-18 a failure offers to retry and keeps the price', (
    tester,
  ) async {
    checks.failNext = true;
    await app.pump(tester, location: AppRoutes.scenarios);
    await analyze(tester, '800');

    expect(find.text('Sin conexión'), findsOneWidget);
    expect(fieldText(tester, const Key('afford_amount')), '800');

    await tapVisible(tester, find.byKey(const Key('afford_retry')));

    expect(find.text('Sí te alcanza'), findsOneWidget);
    expect(checks.asked, hasLength(2));
  });

  testWidgets('renders without overflow at 200 % text', (tester) async {
    await app.pump(tester, location: AppRoutes.scenarios, textScale: 2);
    await analyze(tester, '4400');

    expect(tester.takeException(), isNull);
  });
}
