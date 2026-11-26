import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/billing/data/plans_repository.dart';
import 'package:moneymap_app/features/billing/domain/plan.dart';
import 'package:moneymap_app/features/billing/presentation/plans_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

/// The demo plans, or an error the first time when [failFirst].
class _Plans extends DemoPlansRepository {
  bool failFirst = false;
  int calls = 0;

  @override
  Future<List<Plan>> plans() {
    calls++;
    if (failFirst) {
      failFirst = false;
      throw const ApiException(ApiException.network);
    }
    return super.plans();
  }
}

/// The list builds only what is on screen: scroll down to [key] first.
Future<void> scrollTo(WidgetTester tester, Key key) async {
  await tester.dragUntilVisible(
    find.byKey(key),
    find.byType(Scrollable).first,
    const Offset(0, -200),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('data', () {
    test('reads the plans with their prices and limits', () async {
      final adapter = RoutedStubAdapter({
        'GET /v1/plans': (
          200,
          [
            {
              'code': 'free',
              'name': 'Gratuito',
              'description': null,
              'tier': 0,
              'prices': <dynamic>[],
              'features': [
                {
                  'key': 'finance.cards',
                  'description': 'Tarjetas activas',
                  'enabled': true,
                  'limit': 1,
                  'period': 'total',
                },
              ],
            },
            {
              'code': 'paid_1',
              'name': 'Plus',
              'description': 'Más tarjetas.',
              'tier': 1,
              'prices': [
                {
                  'currency': 'BOB',
                  'monthly': '29.00',
                  'yearly': null,
                  'yearly_per_month': null,
                  'yearly_saving_pct': null,
                  'purchasable': false,
                },
              ],
              'features': [
                {
                  'key': 'finance.cards',
                  'description': 'Tarjetas activas',
                  'enabled': true,
                  'limit': null,
                  'period': 'total',
                },
              ],
            },
          ],
        ),
      });

      final plans = await DioPlansRepository(stubDio(adapter)).plans();

      expect(plans.map((p) => p.code), ['free', 'paid_1']);
      expect(plans.first.isFree, isTrue);
      final price = plans.last.priceIn('BOB')!;
      expect(price.monthly.toApi(), '29.00');
      expect(price.yearly, isNull);
      expect(price.purchasable, isFalse);
      expect(plans.last.feature('finance.cards')!.limit, isNull);
    });

    test('my plan says which limits are full', () async {
      final mine = await DemoPlansRepository().myPlan();

      expect(mine.full.map((f) => f.key), [
        'finance.currencies',
        'finance.cards',
      ]);
    });

    test('the rows are every feature once, in order', () async {
      final plans = await DemoPlansRepository().plans();

      expect(comparisonRows(plans).map((r) => r.$1), [
        'finance.currencies',
        'finance.cards',
        'goals.active',
        'planning.budgets',
        'ai.voice',
        'planning.affordability_checks',
        'reports.money_story',
      ]);
    });
  });

  group('screen', () {
    late _Plans plans;
    late AppHarness app;

    setUp(() {
      plans = _Plans();
      app = AppHarness(
        extraOverrides: [
          plansRepositoryProvider.overrideWithValue(plans),
          accountsRepositoryProvider.overrideWithValue(
            DemoAccountsRepository(),
          ),
        ],
      );
    });
    tearDown(() => app.dispose());

    testWidgets("compares the plans from the API with the user's own", (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settingsPlans);

      expect(find.text('Tu plan: Gratuito'), findsOneWidget);
      expect(find.text('Tarjetas: 1 de 1'), findsOneWidget);
      expect(find.byKey(const Key('plans_limit_reached')), findsOneWidget);
      // Every name and limit comes from the API.
      expect(find.text('Premium'), findsOneWidget);
      expect(find.byKey(const Key('plan_paid_1')), findsNothing);
      expect(find.byKey(const Key('plan_paid_2')), findsNothing);
      expect(
        tester
            .widget<Text>(find.byKey(const Key('plan_free_finance.cards')))
            .data,
        '1',
      );
      expect(
        tester
            .widget<Text>(find.byKey(const Key('plan_free_goals.active')))
            .data,
        'Sin límite',
      );
      expect(
        tester
            .widget<Text>(find.byKey(const Key('plan_paid_3_finance.cards')))
            .data,
        'Sin límite',
      );
      expect(
        tester
            .widget<Text>(
              find.byKey(const Key('plan_free_reports.money_story')),
            )
            .data,
        'No incluido',
      );
      // BUG-042: every plan says cash has no limit.
      expect(find.text('Efectivo'), findsOneWidget);
      for (final code in ['free', 'paid_3']) {
        expect(
          tester.widget<Text>(find.byKey(Key('plan_${code}_cash'))).data,
          'Sin límite',
        );
      }
    });

    testWidgets('starts on the next plan; the free one has nothing to '
        'choose', (tester) async {
      await app.pump(tester, location: AppRoutes.settingsPlans);
      await scrollTo(tester, const Key('plans_keep_free'));

      expect(find.text('Elegir Premium'), findsOneWidget);
      expect(isEnabled(tester, const Key('plans_choose')), isTrue);
      expect(find.byKey(const Key('plans_note')), findsOneWidget);

      // The free plan, the user's own, has nothing to choose.
      await tapVisible(tester, find.byKey(const Key('plan_free')));
      await scrollTo(tester, const Key('plans_keep_free'));
      expect(find.byKey(const Key('plans_choose')), findsNothing);
    });

    testWidgets('MM-187 choosing a plan changes it at once, with no charge', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settingsPlans);
      await scrollTo(tester, const Key('plans_keep_free'));

      await tapVisible(tester, find.byKey(const Key('plans_choose')));
      await tester.pumpAndSettle();

      expect(find.text('Listo: ahora tienes el plan Premium'), findsOneWidget);
      expect((await plans.myPlan()).code, 'paid_3');

      // Going back down says nothing is deleted.
      await tapVisible(tester, find.byKey(const Key('plan_free')));
      await scrollTo(tester, const Key('plans_keep_free'));
      expect(find.text('Volver a Gratuito'), findsOneWidget);
      expect(find.textContaining('no se borra nada'), findsOneWidget);
    });

    testWidgets('yearly shows the price a year and the saving', (tester) async {
      await app.pump(tester, location: AppRoutes.settingsPlans);
      expect(find.text('Bs 79'), findsOneWidget);
      expect(find.text('al mes'), findsWidgets);

      await tapVisible(tester, find.text('Anual'));

      expect(find.text('Bs 790'), findsOneWidget);
      expect(find.text('al año'), findsWidgets);
      expect(find.text('Ahorras 16,7 %'), findsOneWidget);
    });

    testWidgets('a failure can be retried', (tester) async {
      plans.failFirst = true;
      await app.pump(tester, location: AppRoutes.settingsPlans);
      expect(find.byKey(const Key('plans_retry')), findsOneWidget);

      await tapVisible(tester, find.byKey(const Key('plans_retry')));

      expect(find.text('Tu plan: Gratuito'), findsOneWidget);
      expect(plans.calls, 2);
    });

    testWidgets('"Seguir con Gratis" closes it', (tester) async {
      await app.pump(tester, location: AppRoutes.settingsPlans);
      await scrollTo(tester, const Key('plans_keep_free'));
      await tapVisible(tester, find.byKey(const Key('plans_keep_free')));

      expect(find.byType(PlansScreen), findsNothing);
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(tester, location: AppRoutes.settingsPlans, textScale: 2);
      expect(tester.takeException(), isNull);
    });
  });
}
