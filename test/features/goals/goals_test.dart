import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/goals/data/demo_goals_repository.dart';
import 'package:moneymap_app/features/goals/data/goals_repository.dart';
import 'package:moneymap_app/features/goals/domain/goal.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

/// The demo goals, with one load that fails.
class _Goals extends DemoGoalsRepository {
  _Goals() : super(activeLimit: 3);

  bool failNext = false;

  /// The code the next contribution fails with, as the API would answer.
  String? contributionError;

  @override
  Future<Goal> contribute(
    String id,
    Money amount, {
    required String accountId,
    required DateTime on,
    required String idempotencyKey,
  }) {
    final error = contributionError;
    if (error != null) {
      contributionError = null;
      throw ApiException(error);
    }
    return super.contribute(
      id,
      amount,
      accountId: accountId,
      on: on,
      idempotencyKey: idempotencyKey,
    );
  }

  @override
  Future<List<Goal>> goals(CurrencyCatalog catalog) {
    if (failNext) {
      failNext = false;
      throw const ApiException(ApiException.network);
    }
    return super.goals(catalog);
  }
}

void main() {
  final goalJson = {
    'id': 'g1',
    'name': 'Viaje a Cusco',
    'target_amount': '5000.00',
    'current_amount': '2500.00',
    'currency': 'BOB',
    'target_date': '2027-06-30',
    'priority': 1,
    'status': 'active',
    'progress_percent': 50,
  };

  group('repository', () {
    test('RF-9 reads each goal in its own currency', () async {
      final adapter = RoutedStubAdapter({
        'GET /v1/goals': (200, [goalJson]),
      });

      final goals = await DioGoalsRepository(stubDio(adapter)).goals(
        CurrencyCatalog(const [
          CurrencyInfo(
            code: 'BOB',
            name: 'Boliviano',
            symbol: 'Bs',
            decimals: 2,
          ),
        ]),
      );

      expect(goals.single.saved, Money(Decimal.parse('2500'), 'BOB'));
      expect(goals.single.progressPercent, 50);
      expect(goals.single.targetDate, DateTime(2027, 6, 30));
      expect(goals.single.estimatedCompletion, isNull);
    });

    test(
      'RF-1 creates a goal with its currency; an edit never sends it',
      () async {
        final adapter = RoutedStubAdapter({
          'POST /v1/goals': (201, goalJson),
          'PATCH /v1/goals/g1': (200, goalJson),
        });
        final repository = DioGoalsRepository(stubDio(adapter));
        final draft = GoalDraft(
          name: 'Viaje a Cusco',
          target: Money(Decimal.parse('5000'), 'BOB'),
          targetDate: DateTime(2027, 6, 30),
          priority: 1,
        );

        await repository.create(draft);
        await repository.update('g1', draft);

        expect(adapter.sentTo('POST /v1/goals'), {
          'name': 'Viaje a Cusco',
          'target_amount': '5000.00',
          'currency': 'BOB',
          'target_date': '2027-06-30',
          'priority': 1,
        });
        expect(
          (adapter.sentTo('PATCH /v1/goals/g1')! as Map).containsKey(
            'currency',
          ),
          isFalse,
        );
      },
    );

    test(
      'RF-3 a contribution goes with its key and returns the goal',
      () async {
        final adapter = RoutedStubAdapter({
          'POST /v1/goals/g1/contributions': (
            201,
            {
              'contribution': {'id': 'c1', 'amount': '100.00'},
              'goal': {...goalJson, 'current_amount': '2600.00'},
            },
          ),
        });

        final goal = await DioGoalsRepository(stubDio(adapter)).contribute(
          'g1',
          Money(Decimal.parse('100'), 'BOB'),
          accountId: 'a1',
          on: DateTime(2026, 10, 15),
          idempotencyKey: 'k1',
        );

        final request = adapter.requests.single;
        expect(request.headers['Idempotency-Key'], 'k1');
        expect(request.data, {
          'amount': '100.00',
          'account_id': 'a1',
          'contributed_on': '2026-10-15',
        });
        expect(goal.saved.toApi(), '2600.00');
      },
    );

    test('a target must be positive with the currency decimals', () {
      expect(parseGoalTarget('5.000', decimals: 2), Decimal.parse('5000'));
      expect(parseGoalTarget('0', decimals: 2), isNull);
      expect(parseGoalTarget('10,555', decimals: 2), isNull);
    });
  });

  group('screens', () {
    late _Goals goals;
    late AppHarness app;

    setUp(() {
      goals = _Goals();
      app = AppHarness(
        extraOverrides: [
          accountsRepositoryProvider.overrideWithValue(
            DemoAccountsRepository(),
          ),
          goalsRepositoryProvider.overrideWithValue(goals),
        ],
      );
    });
    tearDown(() => app.dispose());

    testWidgets('RF-2 RF-9 lists the goals by currency with their progress', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goals);

      expect(find.text('Boliviano · BOB'), findsOneWidget);
      expect(find.text('Dólar estadounidense · USD'), findsOneWidget);
      expect(find.text('50%'), findsOneWidget);
      expect(find.text('Bs 2.500'), findsOneWidget);
      expect(find.text(r'$ 1.200'), findsOneWidget);
    });

    testWidgets('RF-5 shows when the goal is reached at this pace', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goal('g1'));

      expect(
        find.text(
          'Al ritmo actual, alcanzarás Fondo de emergencia en Marzo 2027.',
        ),
        findsOneWidget,
      );
      expect(find.text('5 meses'), findsOneWidget);
    });

    testWidgets('RF-23 says how much to contribute each savings period', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goal('g1'));

      expect(
        find.text('Para llegar a tu fecha, aporta Bs 313 por quincena.'),
        findsOneWidget,
      );
    });

    testWidgets('RF-23 names the period the user chose', (tester) async {
      goals.rows.first['period_type'] = 'weekly';
      await app.pump(tester, location: AppRoutes.goal('g1'));

      expect(
        find.text('Para llegar a tu fecha, aporta Bs 313 por semana.'),
        findsOneWidget,
      );
    });

    testWidgets('RF-23 private mode hides the amount', (tester) async {
      app.container
          .read(preferencesProvider.notifier)
          .apply(const UserPreferences(privateMode: true));
      await app.pump(tester, location: AppRoutes.goal('g1'));

      expect(
        find.text('Para llegar a tu fecha, aporta ••• por quincena.'),
        findsOneWidget,
      );
    });

    testWidgets('RF-23 without a suggestion the line does not show', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goal('g2'));

      expect(find.byKey(const Key('goal_suggested')), findsNothing);
    });

    testWidgets('RF-6 without contributions it says why there is no date', (
      tester,
    ) async {
      goals.rows[1]['current_amount'] = '0.00';
      await app.pump(tester, location: AppRoutes.goal('g2'));

      expect(
        find.text('Haz un aporte para estimar cuándo la alcanzas.'),
        findsOneWidget,
      );
    });

    testWidgets('a goal with savings but no estimate explains the pace', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goal('g2'));

      expect(
        find.text(
          'Con este ritmo la fecha está muy lejos. Aporta más para estimar.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('RF-7 a goal past its date shows as late', (tester) async {
      goals.rows.first['target_date'] = '2026-01-31';
      await app.pump(tester, location: AppRoutes.goal('g1'));

      expect(find.textContaining('Atrasada'), findsOneWidget);
    });

    testWidgets('the target date shows its day and month', (tester) async {
      goals.rows.first['target_date'] = '2026-12-31';
      goals.rows.first['suggested_contribution'] = null;
      await app.pump(tester, location: AppRoutes.goal('g1'));

      expect(find.textContaining('31'), findsOneWidget);
      expect(find.text('Fecha objetivo'), findsOneWidget);
    });

    testWidgets('the list shows each goal with its estimated month', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goals);

      expect(find.textContaining('Marzo 2027'), findsOneWidget);
    });

    testWidgets('a goal can only be in one of Mis monedas', (tester) async {
      await app.pump(tester, location: AppRoutes.goalsNew);
      await tapVisible(tester, find.byKey(const Key('goal_form_currency')));

      // The demo has BOB (main) and USD in Mis monedas; EUR and CLP not.
      expect(find.byKey(const Key('currency_option_BOB')), findsOneWidget);
      expect(find.byKey(const Key('currency_option_USD')), findsOneWidget);
      expect(find.byKey(const Key('currency_option_EUR')), findsNothing);
      expect(find.byKey(const Key('currency_option_CLP')), findsNothing);
    });

    testWidgets('RF-1 creates a goal in the main currency', (tester) async {
      await app.pump(tester, location: AppRoutes.goals);
      await tapVisible(tester, find.byKey(const Key('goals_new')));

      await tester.enterText(find.byKey(const Key('goal_form_name')), 'Auto');
      await tester.enterText(
        find.byKey(const Key('goal_form_target')),
        '30000',
      );
      await tapVisible(tester, find.text('Alta'));
      await tapVisible(tester, find.byKey(const Key('goal_form_save')));

      final saved = goals.rows.last;
      expect(saved['name'], 'Auto');
      expect(saved['currency'], 'BOB');
      expect(saved['priority'], 1);
      expect(find.text('Auto'), findsOneWidget);
    });

    testWidgets('the plan limit is explained and the form stays', (
      tester,
    ) async {
      goals.rows.add({...goals.rows.first, 'id': 'g3'});
      await app.pump(tester, location: AppRoutes.goalsNew);
      await tester.enterText(find.byKey(const Key('goal_form_name')), 'Otra');
      await tester.enterText(find.byKey(const Key('goal_form_target')), '100');
      await tapVisible(tester, find.byKey(const Key('goal_form_save')));

      expect(find.text('Tu plan no permite más metas activas'), findsOneWidget);
      expect(fieldText(tester, const Key('goal_form_name')), 'Otra');
    });

    testWidgets('BUG-006 an emoji alone is not a goal name', (tester) async {
      await app.pump(tester, location: AppRoutes.goalsNew);
      await tester.enterText(find.byKey(const Key('goal_form_name')), '🏠');
      await tester.enterText(find.byKey(const Key('goal_form_target')), '100');
      await tapVisible(tester, find.byKey(const Key('goal_form_save')));

      expect(
        find.text(
          'Escribe un nombre con letras o números, no solo símbolos o emojis',
        ),
        findsOneWidget,
      );
      expect(goals.rows.any((r) => r['name'] == '🏠'), isFalse);
    });

    testWidgets('BUG-030 a name another goal has is not saved', (tester) async {
      await app.pump(tester, location: AppRoutes.goalsNew);
      await tester.enterText(
        find.byKey(const Key('goal_form_name')),
        ' fondo de EMERGENCIA ',
      );
      await tester.enterText(find.byKey(const Key('goal_form_target')), '100');
      await tester.pump();

      expect(find.text('Ya tienes una meta con ese nombre'), findsOneWidget);
      expect(isEnabled(tester, const Key('goal_form_save')), isFalse);
    });

    testWidgets('RF-3 a contribution updates the progress', (tester) async {
      await app.pump(tester, location: AppRoutes.goal('g1'));
      expect(find.text('50%'), findsOneWidget);

      await tapVisible(tester, find.byKey(const Key('goal_contribute')));
      await tester.enterText(
        find.byKey(const Key('contribution_amount')),
        '500',
      );
      await tapVisible(tester, find.byKey(const Key('contribution_save')));

      expect(find.text('60%'), findsOneWidget);
      expect(goals.contributions.single.$2.toApi(), '500.00');
      // RF-21: the money leaves an account in the goal's currency.
      expect(goals.accounts, hasLength(1));
    });

    testWidgets('RF-19 it does not take more than the account has', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goal('g1'));

      await tapVisible(tester, find.byKey(const Key('goal_contribute')));
      // Efectivo tiene Bs 900 y a la meta le faltan Bs 2.500.
      await tester.enterText(
        find.byKey(const Key('contribution_amount')),
        '1000',
      );
      await tester.pump();

      expect(find.text('La cuenta no tiene saldo suficiente'), findsOneWidget);
      final save = tester.widget<PrimaryButton>(
        find.ancestor(
          of: find.byKey(const Key('contribution_save')),
          matching: find.byType(PrimaryButton),
        ),
      );
      expect(save.onPressed, isNull);
    });

    testWidgets('BUG-049 a contribution never goes past what the goal needs', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goal('g1'));

      await tapVisible(tester, find.byKey(const Key('goal_contribute')));
      // A la meta (Bs 5.000) le faltan Bs 2.500.
      expect(find.text('Bs 2.500'), findsWidgets);
      await tester.enterText(
        find.byKey(const Key('contribution_amount')),
        '2600',
      );
      await tester.pump();

      expect(
        find.text(
          'La meta solo necesita lo que le falta: no puedes aportar más',
        ),
        findsOneWidget,
      );
      final save = tester.widget<PrimaryButton>(
        find.ancestor(
          of: find.byKey(const Key('contribution_save')),
          matching: find.byType(PrimaryButton),
        ),
      );
      expect(save.onPressed, isNull);
      expect(goals.contributions, isEmpty);
    });

    testWidgets('BUG-049 "Completar meta" puts exactly what is left', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goal('g1'));

      await tapVisible(tester, find.byKey(const Key('goal_contribute')));
      await tapVisible(tester, find.byKey(const Key('contribution_complete')));

      final field = tester.widget<EditableText>(
        find.descendant(
          of: find.byKey(const Key('contribution_amount')),
          matching: find.byType(EditableText),
        ),
      );
      expect(field.controller.text, '2.500');
      // Efectivo solo tiene Bs 900: ahora frena el saldo de la cuenta.
      expect(find.text('La cuenta no tiene saldo suficiente'), findsOneWidget);
    });

    testWidgets(
      'BUG-049 the API error is shown if the goal changed meanwhile',
      (tester) async {
        goals.contributionError = 'contribution_exceeds_remaining';
        await app.pump(tester, location: AppRoutes.goal('g1'));

        await tapVisible(tester, find.byKey(const Key('goal_contribute')));
        await tester.enterText(
          find.byKey(const Key('contribution_amount')),
          '100',
        );
        await tapVisible(tester, find.byKey(const Key('contribution_save')));

        expect(
          find.text(
            'La meta solo necesita lo que le falta: no puedes aportar más',
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets('RF-20 a withdrawal goes back to an account', (tester) async {
      await app.pump(tester, location: AppRoutes.goal('g1'));

      await tapVisible(tester, find.byKey(const Key('goal_withdraw')));
      await tester.enterText(
        find.byKey(const Key('contribution_amount')),
        '500',
      );
      await tapVisible(tester, find.byKey(const Key('contribution_save')));

      expect(find.text('40%'), findsOneWidget);
      expect(goals.contributions.single.$2.toApi(), '-500.00');
    });

    testWidgets('RF-20 it does not take out more than the goal has', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goal('g1'));

      await tapVisible(tester, find.byKey(const Key('goal_withdraw')));
      await tester.enterText(
        find.byKey(const Key('contribution_amount')),
        '999999',
      );
      await tester.pump();

      expect(
        find.text('No puedes sacar más de lo que tiene la meta'),
        findsOneWidget,
      );
      final save = tester.widget<PrimaryButton>(
        find.ancestor(
          of: find.byKey(const Key('contribution_save')),
          matching: find.byType(PrimaryButton),
        ),
      );
      expect(save.onPressed, isNull);
    });

    testWidgets('RF-8 deletes a goal with savings after sending it back', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goals);
      await tapVisible(tester, find.byKey(const Key('goal_g2')));

      await tapVisible(tester, find.byKey(const Key('goal_delete')));
      expect(
        find.text('Elegí a qué cuenta vuelve el saldo antes de borrarla.'),
        findsOneWidget,
      );
      await tapVisible(
        tester,
        find.byKey(const Key('goal_delete_account_demo-usd')),
      );
      await tapVisible(
        tester,
        find.byKey(const Key('goal_delete_withdraw_and_delete')),
      );

      expect(goals.rows.any((r) => r['id'] == 'g2'), isFalse);
      expect(find.text('Laptop nueva'), findsNothing);
      expect(goals.accounts, contains('demo-usd'));
    });

    testWidgets('RF-8 edits a goal; its currency cannot change', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.goalEdit('g1'));

      final currency = tester.widget<OutlinedButton>(
        find.byKey(const Key('goal_form_currency')),
      );
      expect(currency.onPressed, isNull);
      await tester.enterText(
        find.byKey(const Key('goal_form_name')),
        'Colchón',
      );
      await tapVisible(tester, find.byKey(const Key('goal_form_save')));

      expect(goals.rows.first['name'], 'Colchón');
    });

    testWidgets('a failed load offers to retry', (tester) async {
      goals.failNext = true;
      await app.pump(tester, location: AppRoutes.goals);
      expect(find.text('Sin conexión'), findsOneWidget);

      await tapVisible(tester, find.byKey(const Key('goals_retry')));

      expect(find.text('Fondo de emergencia'), findsOneWidget);
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(tester, location: AppRoutes.goals, textScale: 2);
      expect(tester.takeException(), isNull);

      await app.pump(tester, location: AppRoutes.goal('g1'), textScale: 2);
      expect(tester.takeException(), isNull);
    });

    testWidgets('the delete sheet renders at 200 % text', (tester) async {
      await app.pump(tester, location: AppRoutes.goal('g2'), textScale: 2);
      await tester.scrollUntilVisible(
        find.byKey(const Key('goal_delete')),
        200,
      );
      await tapVisible(tester, find.byKey(const Key('goal_delete')));

      expect(tester.takeException(), isNull);
    });
  });
}
