import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/recurring/data/demo_recurring_repository.dart';
import 'package:moneymap_app/features/recurring/data/recurring_repository.dart';
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

void main() {
  final ruleJson = {
    'id': 'r1',
    'account_id': 'a1',
    'category_id': 'c1',
    'type': 'expense',
    'amount': '2500.00',
    'currency': 'BOB',
    'description': 'Alquiler',
    'frequency': 'monthly',
    'next_due_on': '2026-11-01',
    'auto_post': false,
  };
  final catalog = CurrencyCatalog(const [
    CurrencyInfo(code: 'BOB', name: 'Boliviano', symbol: 'Bs', decimals: 2),
  ]);

  group('repository', () {
    test('RF-29 reads each rule in the currency of its account', () async {
      final adapter = RoutedStubAdapter({
        'GET /v1/recurring-rules': (200, [ruleJson]),
      });

      final rule = (await DioRecurringRepository(
        stubDio(adapter),
      ).rules(catalog)).single;

      expect(rule.amount, Money(Decimal.parse('2500'), 'BOB'));
      expect(rule.type, CategoryType.expense);
      expect(rule.frequency, RecurringFrequency.monthly);
      expect(rule.nextDueOn, DateTime(2026, 11));
    });

    test('RF-23 reads the times to pay; an old backend sends none', () {
      final rule = RecurringRule.fromJson({
        ...ruleJson,
        'next_due_on': '2026-10-29',
        'pending_dates': const ['2026-10-29', '2026-11-29'],
      });

      expect(rule.pendingDates, [
        DateTime(2026, 10, 29),
        DateTime(2026, 11, 29),
      ]);
      expect(RecurringRule.fromJson(ruleJson).pendingDates, isEmpty);
    });

    test('RF-23 every time to pay, the oldest first', () {
      RecurringRule rule(String id, List<String> dates) =>
          RecurringRule.fromJson({
            ...ruleJson,
            'id': id,
            'next_due_on': dates.first,
            'pending_dates': dates,
          });

      final occurrences = recurringOccurrences([
        rule('internet', ['2026-10-30', '2026-11-30']),
        rule('transporte', ['2026-10-29', '2026-11-29']),
        RecurringRule.fromJson({...ruleJson, 'id': 'old'}),
      ]);

      expect(
        [for (final o in occurrences) (o.rule.id, o.dueOn, o.after)],
        [
          ('transporte', DateTime(2026, 10, 29), null),
          ('internet', DateTime(2026, 10, 30), null),
          ('old', DateTime(2026, 11), null),
          ('transporte', DateTime(2026, 11, 29), DateTime(2026, 10, 29)),
          ('internet', DateTime(2026, 11, 30), DateTime(2026, 10, 30)),
        ],
      );
    });

    test(
      'RF-21 RF-30 creates without a currency; an edit sends the change',
      () async {
        final adapter = RoutedStubAdapter({
          'POST /v1/recurring-rules': (201, ruleJson),
          'PATCH /v1/recurring-rules/r1': (200, ruleJson),
        });
        final repository = DioRecurringRepository(stubDio(adapter));
        final rule = RecurringRule.fromJson(ruleJson);
        final draft = RecurringDraft(
          accountId: 'a1',
          categoryId: 'c1',
          amount: Money(Decimal.parse('2700'), 'BOB'),
          description: 'Alquiler',
          frequency: RecurringFrequency.monthly,
          startDate: DateTime(2026, 11),
        );

        await repository.create(draft);
        await repository.update(rule, draft);

        expect(adapter.sentTo('POST /v1/recurring-rules'), {
          'account_id': 'a1',
          'category_id': 'c1',
          'amount': '2700.00',
          'description': 'Alquiler',
          'frequency': 'monthly',
          'start_date': '2026-11-01',
        });
        expect(adapter.sentTo('PATCH /v1/recurring-rules/r1'), {
          'amount': '2700.00',
        });
      },
    );

    test('spec 003 RF-17 a payment goes with its key', () async {
      final adapter = RoutedStubAdapter({
        'POST /v1/recurring-rules/r1/payments': (201, <String, dynamic>{}),
      });

      await DioRecurringRepository(stubDio(adapter))
          .pay('r1', accountId: 'a1', idempotencyKey: 'k1');

      expect(adapter.requests.single.headers['Idempotency-Key'], 'k1');
      // BUG-027: the account is picked when paying.
      expect(adapter.requests.single.data, {'account_id': 'a1'});
    });
  });

  group('screens', () {
    late DemoRecurringRepository recurring;
    late AppHarness app;

    setUp(() {
      recurring = DemoRecurringRepository(now: () => DateTime(2026, 10, 15));
      app = AppHarness(
        extraOverrides: [
          accountsRepositoryProvider.overrideWithValue(
            DemoAccountsRepository(),
          ),
          categoriesRepositoryProvider.overrideWithValue(
            DemoCategoriesRepository(),
          ),
          recurringRepositoryProvider.overrideWithValue(recurring),
        ],
      );
    });
    tearDown(() => app.dispose());

    testWidgets('lists the fixed expenses by currency, never added up', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.recurringExpenses);

      expect(find.text('Alquiler'), findsOneWidget);
      expect(find.text('Streaming'), findsOneWidget);
      // The income is on its own screen.
      expect(find.text('Sueldo'), findsNothing);
      expect(find.text('Boliviano · BOB'), findsOneWidget);
      expect(find.text('Dólar estadounidense · USD'), findsOneWidget);
    });

    for (final name in ['-', '🐶', '🐶🐱']) {
      testWidgets('BUG-003 a fixed expense named "$name" is not saved', (
        tester,
      ) async {
        recurring.rows.clear();
        await app.pump(tester, location: AppRoutes.recurringIncome);
        await tapVisible(tester, find.byKey(const Key('recurring_empty_new')));
        await tester.enterText(
          find.byKey(const Key('recurring_form_description')),
          name,
        );
        await tester.enterText(
          find.byKey(const Key('recurring_form_amount')),
          '20',
        );
        await tapVisible(
          tester,
          find.byKey(const Key('recurring_form_category_c-freelance')),
        );
        await tapVisible(tester, find.byKey(const Key('recurring_form_save')));

        expect(recurring.rows, isEmpty);
        expect(
          find.text(
            'Escribe un nombre con letras o números, no solo símbolos o emojis',
          ),
          findsOneWidget,
        );
      });
    }

    testWidgets('BUG-027 creates a fixed income in a currency, no account', (
      tester,
    ) async {
      recurring.rows.clear();
      await app.pump(tester, location: AppRoutes.recurringIncome);
      await tapVisible(tester, find.byKey(const Key('recurring_empty_new')));

      await tester.enterText(
        find.byKey(const Key('recurring_form_description')),
        'Freelance',
      );
      await tapVisible(
        tester,
        find.byKey(const Key('recurring_form_currency_USD')),
      );
      await tester.enterText(
        find.byKey(const Key('recurring_form_amount')),
        '400',
      );
      await tapVisible(
        tester,
        find.byKey(const Key('recurring_form_frequency_biweekly')),
      );
      // Only income categories are offered.
      expect(
        find.byKey(const Key('recurring_form_category_c-food')),
        findsNothing,
      );
      await tapVisible(
        tester,
        find.byKey(const Key('recurring_form_category_c-freelance')),
      );
      await tapVisible(tester, find.byKey(const Key('recurring_form_save')));

      final row = recurring.rows.single;
      expect(row['account_id'], isNull);
      expect(row['currency'], 'USD');
      expect(row['amount'], '400.00');
      expect(row['frequency'], 'biweekly');
      expect(find.text('Freelance'), findsOneWidget);
    });

    testWidgets('BUG-058 a category deleted elsewhere is not offered', (
      tester,
    ) async {
      final categories = DemoCategoriesRepository();
      app.dispose();
      app = AppHarness(
        extraOverrides: [
          accountsRepositoryProvider.overrideWithValue(
            DemoAccountsRepository(),
          ),
          categoriesRepositoryProvider.overrideWithValue(categories),
          recurringRepositoryProvider.overrideWithValue(recurring),
        ],
      );
      // The list loads the categories, as the Map does.
      await app.pump(tester, location: AppRoutes.recurringExpenses);
      // Deleted from the web while the app is open.
      categories.rows.removeWhere((c) => c.id == 'c-food');

      await tapVisible(tester, find.byKey(const Key('recurring_new')));

      expect(
        find.byKey(const Key('recurring_form_category_c-food')),
        findsNothing,
      );
      expect(
        find.byKey(const Key('recurring_form_category_c-home')),
        findsOneWidget,
      );
    });

    testWidgets('asks for what it is and its category', (tester) async {
      await app.pump(
        tester,
        location: AppRoutes.recurringNew(CategoryType.expense),
      );
      await tapVisible(tester, find.byKey(const Key('recurring_form_save')));

      expect(find.text('Escribe qué es'), findsOneWidget);
      expect(find.text('Elige una categoría'), findsOneWidget);
      expect(recurring.rows, hasLength(3));
    });

    testWidgets('RF-30 edits the amount', (tester) async {
      await app.pump(
        tester,
        location: AppRoutes.recurringEdit(CategoryType.expense, 'r2'),
      );
      await tester.enterText(
        find.byKey(const Key('recurring_form_amount')),
        '2700',
      );
      await tester.pumpAndSettle();
      await tapVisible(tester, find.byKey(const Key('recurring_form_save')));

      expect(recurring.rows[1]['amount'], '2700.00');
    });

    testWidgets('RF-31 gives it up after confirming', (tester) async {
      await app.pump(tester, location: AppRoutes.recurringExpenses);
      await tapVisible(tester, find.byKey(const Key('recurring_r2')));
      await tapVisible(tester, find.byKey(const Key('recurring_delete')));
      await tapVisible(
        tester,
        find.byKey(const Key('recurring_delete_confirm')),
      );

      expect(recurring.rows.any((r) => r['id'] == 'r2'), isFalse);
      expect(find.text('Alquiler'), findsNothing);
    });

    testWidgets('spec 003 RF-17 marks it as paid with the account picked', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.recurringExpenses);
      await tapVisible(tester, find.byKey(const Key('recurring_pay_r2')));
      await tapVisible(
        tester,
        find.byKey(const Key('recurring_pay_account_demo-bnb')),
      );
      await tapVisible(tester, find.byKey(const Key('recurring_pay_confirm')));

      expect(recurring.payments, ['r2']);
      // BUG-027: the account is picked when paying.
      expect(recurring.paidFrom, ['demo-bnb']);
      expect(find.text('Registrado'), findsOneWidget);
    });

    testWidgets('BUG-028 an account without enough balance cannot pay it', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.recurringExpenses);
      // Alquiler is Bs 2.500 and Efectivo, the default, has Bs 900.
      await tapVisible(tester, find.byKey(const Key('recurring_pay_r2')));

      expect(find.text('La cuenta no tiene saldo suficiente'), findsOneWidget);
      final confirm = tester.widget<TextButton>(
        find.byKey(const Key('recurring_pay_confirm')),
      );
      expect(confirm.onPressed, isNull);
    });

    testWidgets('RF-22 paid outside the app moves on without registering', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.recurringExpenses);
      // Even without enough balance: it was already paid elsewhere.
      await tapVisible(tester, find.byKey(const Key('recurring_pay_r2')));
      await tapVisible(tester, find.byKey(const Key('recurring_pay_skip')));

      expect(recurring.skipped, ['r2']);
      expect(recurring.payments, isEmpty);
      expect(find.text('Pasó al siguiente vencimiento'), findsOneWidget);
    });

    Future<void> newExpense(
      WidgetTester tester, {
      required String amount,
    }) async {
      await app.pump(
        tester,
        location: AppRoutes.recurringNew(CategoryType.expense),
      );
      await tester.enterText(
        find.byKey(const Key('recurring_form_description')),
        'alquiler ',
      );
      await tester.enterText(
        find.byKey(const Key('recurring_form_amount')),
        amount,
      );
      await tapVisible(
        tester,
        find.byKey(const Key('recurring_form_category_c-home')),
      );
      await tapVisible(tester, find.byKey(const Key('recurring_form_save')));
    }

    testWidgets('BUG-012 the same fixed expense twice is not saved', (
      tester,
    ) async {
      final before = recurring.rows.length;
      // "Alquiler", Bs 2.500 every month already exists.
      await newExpense(tester, amount: '2500');

      expect(recurring.rows.length, before);
      expect(
        find.text('Ya tienes uno igual: mismo nombre, monto y frecuencia'),
        findsOneWidget,
      );
    });

    testWidgets('BUG-012 another amount is a different one', (tester) async {
      final before = recurring.rows.length;

      await newExpense(tester, amount: '2600');

      expect(recurring.rows.length, before + 1);
    });

    testWidgets('BUG-014 one past its date says it is overdue', (tester) async {
      // The test clock is 15 Oct 2026.
      recurring.rows[1]['next_due_on'] = '2026-10-10';
      recurring.rows[2]['next_due_on'] = '2026-10-15';
      await app.pump(tester, location: AppRoutes.recurringExpenses);

      Text due(String id) =>
          tester.widget<Text>(find.byKey(Key('recurring_due_$id')));
      expect(due('r2').data, contains('Vencido el'));
      expect(due('r3').data, contains('Vence hoy'));
    });

    testWidgets('RF-23 lists what is overdue and this month, paying the old', (
      tester,
    ) async {
      // The test clock is 15 Oct 2026.
      recurring.rows[1]
        ..['next_due_on'] = '2026-09-10'
        ..['pending_dates'] = ['2026-09-10', '2026-10-10', '2026-10-31'];
      await app.pump(tester, location: AppRoutes.recurringExpenses);

      Text text(String key) => tester.widget<Text>(find.byKey(Key(key)));
      expect(text('recurring_due_r2').data, contains('Vencido el'));
      expect(text('recurring_due_r2_2026-10-10').data, contains('Vencido el'));
      expect(text('recurring_due_r2_2026-10-31').data, contains('Vence el'));
      expect(
        text('recurring_after_r2_2026-10-31').data,
        contains('Se paga después'),
      );
      // Only the oldest can be paid: one button, whatever the times.
      expect(find.byKey(const Key('recurring_pay_r2')), findsOneWidget);
      expect(find.text('Alquiler'), findsNWidgets(3));

      await tapVisible(tester, find.byKey(const Key('recurring_pay_r2')));
      await tapVisible(
        tester,
        find.byKey(const Key('recurring_pay_account_demo-bnb')),
      );
      await tapVisible(tester, find.byKey(const Key('recurring_pay_confirm')));

      // Paid: the next one is the one to pay and the list has one less.
      expect(find.text('Alquiler'), findsNWidgets(2));
      expect(text('recurring_due_r2').data, contains('Vencido el'));
      expect(find.byKey(const Key('recurring_r2_2026-10-10')), findsNothing);
      expect(find.byKey(const Key('recurring_r2_2026-10-31')), findsOneWidget);
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(
        tester,
        location: AppRoutes.recurringExpenses,
        textScale: 2,
      );
      expect(tester.takeException(), isNull);

      await app.pump(
        tester,
        location: AppRoutes.recurringNew(CategoryType.income),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });
}
