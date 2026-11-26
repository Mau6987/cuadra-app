import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/budgets/data/budgets_repository.dart';
import 'package:moneymap_app/features/budgets/data/demo_budgets_repository.dart';
import 'package:moneymap_app/features/budgets/domain/budget.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

/// The demo budgets on the test clock's month, with one load that fails.
class _Budgets extends DemoBudgetsRepository {
  _Budgets() : super(now: () => DateTime(2026, 10, 15));

  bool failNext = false;

  @override
  Future<List<Budget>> budgets(CurrencyCatalog catalog) {
    if (failNext) {
      failNext = false;
      throw const ApiException(ApiException.network);
    }
    return super.budgets(catalog);
  }
}

void main() {
  final budgetJson = {
    'id': 'b1',
    'category_id': 'c-food',
    'category_name': 'Comida',
    'currency': 'BOB',
    'amount': '400.00',
    'spent': '480.50',
    'remaining': '-80.50',
    'percent_used': 120,
    'pace': {'status': 'too_fast', 'projected_total': '993.03'},
    'period_starts_on': '2026-10-01',
    'period_ends_on': '2026-10-31',
  };
  final catalog = CurrencyCatalog(const [
    CurrencyInfo(code: 'BOB', name: 'Boliviano', symbol: 'Bs', decimals: 2),
  ]);

  group('domain and repository', () {
    test('RF-3 RF-6 reads the month, the pace and the projection', () async {
      final adapter = RoutedStubAdapter({
        'GET /v1/budgets': (200, [budgetJson]),
      });

      final budget = (await DioBudgetsRepository(
        stubDio(adapter),
      ).budgets(catalog)).single;

      expect(budget.spent, Money(Decimal.parse('480.50'), 'BOB'));
      expect(budget.percentUsed, 120);
      expect(budget.usedShare, 1);
      expect(budget.isOverspent, isTrue);
      expect(budget.pace, BudgetPace.tooFast);
      expect(budget.projected.toApi(), '993.03');
      expect(budget.monthDay(DateTime(2026, 10, 15)), (15, 31));
    });

    test('RF-7 no pace in the first days of the month', () {
      final budget = Budget.fromJson({
        ...budgetJson,
        'pace': const {'status': null, 'projected_total': '0.00'},
      });

      expect(budget.pace, isNull);
    });

    test(
      'RF-1 RF-2 creates with its currency; an edit sends only the limit',
      () async {
        final adapter = RoutedStubAdapter({
          'POST /v1/budgets': (201, budgetJson),
          'PATCH /v1/budgets/b1': (200, budgetJson),
          'DELETE /v1/budgets/b1': (204, null),
        });
        final repository = DioBudgetsRepository(stubDio(adapter));
        final amount = Money(Decimal.parse('400'), 'BOB');

        await repository.create(
          BudgetDraft(categoryId: 'c-food', amount: amount),
        );
        await repository.update('b1', amount);
        await repository.delete('b1');

        expect(adapter.sentTo('POST /v1/budgets'), {
          'category_id': 'c-food',
          'amount': '400.00',
          'currency': 'BOB',
        });
        expect(adapter.sentTo('PATCH /v1/budgets/b1'), {'amount': '400.00'});
      },
    );

    test('a limit must be positive with the currency decimals', () {
      expect(parseBudgetAmount('1.500', decimals: 2), Decimal.parse('1500'));
      expect(parseBudgetAmount('0', decimals: 2), isNull);
      expect(parseBudgetAmount('10,555', decimals: 2), isNull);
    });
  });

  group('screens', () {
    late _Budgets budgets;
    late AppHarness app;

    setUp(() {
      budgets = _Budgets();
      app = AppHarness(
        extraOverrides: [
          accountsRepositoryProvider.overrideWithValue(
            DemoAccountsRepository(),
          ),
          categoriesRepositoryProvider.overrideWithValue(
            DemoCategoriesRepository(),
          ),
          budgetsRepositoryProvider.overrideWithValue(budgets),
        ],
      );
    });
    tearDown(() => app.dispose());

    testWidgets('RF-3 RF-4 RF-6 lists them by currency with their pace', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.budgets);

      expect(find.text('Mes: día 15 de 31 · 48 %'), findsOneWidget);
      expect(find.text('Boliviano · BOB'), findsOneWidget);
      expect(find.text('Dólar estadounidense · USD'), findsOneWidget);
      expect(find.text('Comida'), findsOneWidget);
      expect(find.text('Bs 1.200'), findsOneWidget);
      expect(find.text('Muy rápido'), findsOneWidget);
      expect(find.text('En ritmo'), findsOneWidget);
      expect(find.text('Un poco rápido'), findsOneWidget);
    });

    testWidgets('RF-1 creates one for a free expense category', (tester) async {
      budgets.rows.removeLast();
      await app.pump(tester, location: AppRoutes.budgets);
      await tapVisible(tester, find.byKey(const Key('budgets_new')));

      // Comida and Transporte already have one in BOB; incomes never show.
      expect(
        find.byKey(const Key('budget_form_category_c-food')),
        findsNothing,
      );
      expect(
        find.byKey(const Key('budget_form_category_c-salary')),
        findsNothing,
      );
      await tapVisible(
        tester,
        find.byKey(const Key('budget_form_category_c-fun')),
      );
      await tester.enterText(
        find.byKey(const Key('budget_form_amount')),
        '300',
      );
      await tapVisible(tester, find.byKey(const Key('budget_form_save')));

      final saved = budgets.rows.last;
      expect((saved.$2, saved.$4, saved.$5), ('c-fun', 'BOB', '300.00'));
      expect(find.text('Ocio'), findsOneWidget);
    });

    testWidgets('a budget can only be in one of Mis monedas', (tester) async {
      await app.pump(tester, location: AppRoutes.budgetsNew);
      await tapVisible(tester, find.byKey(const Key('budget_form_currency')));

      expect(find.byKey(const Key('currency_option_USD')), findsOneWidget);
      expect(find.byKey(const Key('currency_option_EUR')), findsNothing);
    });

    testWidgets('asks for a category and a limit before saving', (
      tester,
    ) async {
      budgets.rows.removeLast();
      await app.pump(tester, location: AppRoutes.budgetsNew);
      await tapVisible(tester, find.byKey(const Key('budget_form_save')));

      expect(find.text('Elige una categoría de gasto'), findsOneWidget);
      expect(budgets.rows, hasLength(2));
    });

    testWidgets('RF-8 the plan limit is explained and the form stays', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.budgetsNew);
      await tapVisible(
        tester,
        find.byKey(const Key('budget_form_category_c-fun')),
      );
      await tester.enterText(
        find.byKey(const Key('budget_form_amount')),
        '100',
      );
      await tapVisible(tester, find.byKey(const Key('budget_form_save')));

      expect(find.text('Tu plan no permite más presupuestos'), findsOneWidget);
      expect(find.byKey(const Key('budget_form_save')), findsOneWidget);
    });

    testWidgets('RF-6 the detail says where it would close and what is left', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.budgets);
      await tapVisible(tester, find.byKey(const Key('budget_b1')));

      expect(find.text('Bs 1.200'), findsOneWidget);
      expect(find.text(' · 60 %'), findsOneWidget);
      expect(find.text('Bs 3.000'), findsOneWidget);
      expect(find.text('Bs 800'), findsOneWidget);
      expect(find.text('Mes al 48 %'), findsOneWidget);
    });

    testWidgets('RF-2 edits only the limit', (tester) async {
      await app.pump(tester, location: AppRoutes.budgetEdit('b1'));

      expect(
        find.byKey(const Key('budget_form_category_fixed')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('budget_form_currency')), findsNothing);
      await tester.enterText(
        find.byKey(const Key('budget_form_amount')),
        '2500',
      );
      await tapVisible(tester, find.byKey(const Key('budget_form_save')));

      expect(budgets.rows.first.$5, '2500.00');
    });

    testWidgets('RF-2 deletes after confirming', (tester) async {
      await app.pump(tester, location: AppRoutes.budgets);
      await tapVisible(tester, find.byKey(const Key('budget_b2')));

      await tapVisible(tester, find.byKey(const Key('budget_delete')));
      await tapVisible(tester, find.byKey(const Key('budget_delete_confirm')));

      expect(budgets.rows.any((r) => r.$1 == 'b2'), isFalse);
      expect(find.text('Transporte'), findsNothing);
    });

    testWidgets('without budgets it invites to create the first', (
      tester,
    ) async {
      budgets.rows.clear();
      await app.pump(tester, location: AppRoutes.budgets);

      expect(find.byKey(const Key('budgets_empty_new')), findsOneWidget);
    });

    testWidgets('a failed load offers to retry', (tester) async {
      budgets.failNext = true;
      await app.pump(tester, location: AppRoutes.budgets);
      expect(find.text('Sin conexión'), findsOneWidget);

      await tapVisible(tester, find.byKey(const Key('budgets_retry')));

      expect(find.text('Comida'), findsOneWidget);
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(tester, location: AppRoutes.budgets, textScale: 2);
      expect(tester.takeException(), isNull);

      await app.pump(tester, location: AppRoutes.budget('b1'), textScale: 2);
      expect(tester.takeException(), isNull);

      await app.pump(tester, location: AppRoutes.budgetsNew, textScale: 2);
      expect(tester.takeException(), isNull);
    });
  });
}
