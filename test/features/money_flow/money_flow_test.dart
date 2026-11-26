import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/goals/data/demo_goals_repository.dart';
import 'package:moneymap_app/features/goals/data/goals_repository.dart';
import 'package:moneymap_app/features/goals/presentation/goals_screen.dart';
import 'package:moneymap_app/features/money_flow/data/money_flow_repository.dart';
import 'package:moneymap_app/features/money_flow/domain/money_flow.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

void main() {
  const bob = CurrencyInfo(
    code: 'BOB',
    name: 'Boliviano',
    symbol: 'Bs',
    decimals: 2,
    isMain: true,
  );

  group('repository', () {
    test('RF-6 reads the five nodes of one currency', () async {
      final adapter = RoutedStubAdapter({
        'GET /v1/reports/money-flow': (
          200,
          {
            'currency': 'BOB',
            'period_starts_on': '2026-03-01',
            'period_ends_on': '2026-03-31',
            'nodes': {
              'income': '6000.00',
              'needs': '2000.00',
              'lifestyle': '800.00',
              'goals': '1000.00',
              'available': '2200.00',
            },
          },
        ),
      });

      final report = await DioMoneyFlowRepository(stubDio(adapter)).report(bob);

      expect(adapter.requests.single.queryParameters, {'currency': 'BOB'});
      expect(report.nodes.income.toApi(), '6000.00');
      expect(report.nodes.available.toApi(), '2200.00');
      expect(report.periodEndsOn, DateTime(2026, 3, 31));
    });

    test('RF-7 reads a group with "Sin categoría" as a null name', () async {
      final adapter = RoutedStubAdapter({
        'GET /v1/reports/money-flow/categories': (
          200,
          {
            'currency': 'BOB',
            'period_starts_on': '2026-03-01',
            'period_ends_on': '2026-03-31',
            'group': 'needs',
            'items': [
              {'category_id': 'c1', 'name': 'Vivienda', 'amount': '1500.00'},
              {'category_id': null, 'name': null, 'amount': '500.00'},
            ],
          },
        ),
      });

      final items = await DioMoneyFlowRepository(stubDio(adapter))
          .categories(MoneyFlowGroup.needs, bob);

      expect(adapter.requests.single.queryParameters, {
        'group': 'needs',
        'currency': 'BOB',
      });
      expect(items.last.name, isNull);
      expect(items.first.amount.toApi(), '1500.00');
    });

    test('asks for one month as period=YYYY-MM', () async {
      final adapter = RoutedStubAdapter({
        'GET /v1/reports/money-flow': (
          200,
          {
            'currency': 'BOB',
            'period_starts_on': '2026-03-01',
            'period_ends_on': '2026-03-31',
            'nodes': {
              'income': '0.00',
              'needs': '0.00',
              'lifestyle': '0.00',
              'goals': '0.00',
              'available': '0.00',
            },
          },
        ),
        'GET /v1/reports/money-flow/categories': (200, {'items': <Object>[]}),
      });
      final repository = DioMoneyFlowRepository(stubDio(adapter));

      await repository.report(bob, month: DateTime(2026, 3));
      await repository.categories(
        MoneyFlowGroup.lifestyle,
        bob,
        month: DateTime(2026, 3),
      );

      expect(adapter.requests.first.queryParameters['period'], '2026-03');
      expect(adapter.requests.last.queryParameters['period'], '2026-03');
    });
  });

  group('screen', () {
    late AppHarness app;

    setUp(() {
      app = AppHarness(
        extraOverrides: [
          accountsRepositoryProvider.overrideWithValue(
            DemoAccountsRepository(),
          ),
          moneyFlowRepositoryProvider.overrideWithValue(_MonthsRepository()),
          categoriesRepositoryProvider.overrideWithValue(
            DemoCategoriesRepository(),
          ),
          goalsRepositoryProvider.overrideWithValue(DemoGoalsRepository()),
        ],
      );
    });
    tearDown(() => app.dispose());

    testWidgets('RF-6 shows the income and the four nodes', (tester) async {
      await app.pump(tester, location: AppRoutes.moneyFlow);

      expect(find.text('Bs 3.000'), findsOneWidget);
      expect(find.text('Bs 820'), findsOneWidget);
      expect(find.text('Bs 420'), findsOneWidget);
      expect(find.text('Bs 800'), findsOneWidget);
      expect(find.text('Bs 960'), findsOneWidget);
    });

    testWidgets('RF-7 opens the categories of a group, largest first', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.moneyFlow);
      expect(find.text('Vivienda'), findsOneWidget);
      expect(find.text('Sin categoría'), findsOneWidget);
      // The catalog's icon for each category.
      expect(
        find.descendant(
          of: find.byKey(const Key('money_flow_categories')),
          matching: find.byIcon(Icons.home_outlined),
        ),
        findsOneWidget,
      );

      await tapVisible(tester, find.byKey(const Key('money_flow_lifestyle')));

      expect(find.text('Ocio'), findsOneWidget);
      expect(find.text('Vivienda'), findsNothing);
    });

    testWidgets('picks another month from the pill', (tester) async {
      app.now = DateTime(2026, 10, 21);
      await app.pump(tester, location: AppRoutes.moneyFlow);
      expect(find.text('Oct'), findsOneWidget);

      await tester.tap(find.byKey(const Key('money_flow_month')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('money_flow_month_2026_8')));
      await tester.pumpAndSettle();

      expect(find.text('Ago'), findsOneWidget);
      expect(_MonthsRepository.asked.last, DateTime(2026, 8));
    });

    testWidgets('Metas opens the goals', (tester) async {
      await app.pump(tester, location: AppRoutes.moneyFlow);

      await tapVisible(tester, find.byKey(const Key('money_flow_goals')));

      expect(find.byType(GoalsScreen), findsOneWidget);
    });

    testWidgets('RF-10 RF-17 opens in the currency asked, with a picker', (
      tester,
    ) async {
      await app.pump(tester, location: '${AppRoutes.moneyFlow}?currency=USD');

      expect(find.byKey(const Key('money_flow_currency_BOB')), findsOneWidget);
      // RF-13: a node in zero still shows.
      expect(find.text(r'$ 0'), findsNWidgets(3));
      expect(find.text(r'$ −15'), findsOneWidget);

      await tapVisible(
        tester,
        find.byKey(const Key('money_flow_currency_BOB')),
      );
      expect(find.text('Bs 3.000'), findsOneWidget);
    });

    testWidgets('RF-11 hides the amounts in private mode', (tester) async {
      app.container
          .read(preferencesProvider.notifier)
          .apply(const UserPreferences(privateMode: true));

      await app.pump(tester, location: AppRoutes.moneyFlow);

      expect(find.textContaining('Bs '), findsNothing);
      expect(find.text('•••'), findsWidgets);
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(tester, location: AppRoutes.moneyFlow, textScale: 2);

      expect(tester.takeException(), isNull);
    });
  });
}

/// The demo numbers, remembering the months asked.
class _MonthsRepository extends DemoMoneyFlowRepository {
  _MonthsRepository() {
    asked.clear();
  }

  static final asked = <DateTime?>[];

  @override
  Future<MoneyFlowReport> report(CurrencyInfo currency, {DateTime? month}) {
    asked.add(month);
    return super.report(currency, month: month);
  }
}
