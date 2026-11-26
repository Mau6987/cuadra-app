import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/billing/data/plans_repository.dart';
import 'package:moneymap_app/features/billing/presentation/plans_screen.dart';
import 'package:moneymap_app/features/goals/data/demo_goals_repository.dart';
import 'package:moneymap_app/features/goals/data/goals_repository.dart';

import '../../helpers/app_harness.dart';

/// The demo's free plan: 1 of 1 cards and currencies, 1 of 2 goals.
void main() {
  late DemoPlansRepository plans;
  late AppHarness app;

  setUp(() {
    plans = DemoPlansRepository();
    app = AppHarness(
      extraOverrides: [
        plansRepositoryProvider.overrideWithValue(plans),
        accountsRepositoryProvider.overrideWithValue(DemoAccountsRepository()),
        goalsRepositoryProvider.overrideWithValue(DemoGoalsRepository()),
      ],
    );
  });
  tearDown(() => app.dispose());

  testWidgets('MM-187 a card past the plan shows the way to Planes', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.accountsNew);

    await tapVisible(
      tester,
      find.byKey(ValueKey('segment_${AccountType.card}')),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('plan_limit_finance.cards')), findsOneWidget);
    expect(find.byKey(const Key('account_form_save')), findsNothing);

    await tapVisible(tester, find.byKey(const Key('plan_limit_see_plans')));
    await tester.pumpAndSettle();
    expect(find.byType(PlansScreen), findsOneWidget);
  });

  testWidgets('a bigger plan lets the card through', (tester) async {
    await plans.changePlan('paid_3');
    await app.pump(tester, location: AppRoutes.accountsNew);

    await tapVisible(
      tester,
      find.byKey(ValueKey('segment_${AccountType.card}')),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('plan_limit_finance.cards')), findsNothing);
    expect(find.byKey(const Key('account_form_save')), findsOneWidget);
  });

  testWidgets('a goal within the plan opens the form', (tester) async {
    await app.pump(tester, location: AppRoutes.goalsNew);

    expect(find.byKey(const Key('plan_limit_goals.active')), findsNothing);
  });
}
