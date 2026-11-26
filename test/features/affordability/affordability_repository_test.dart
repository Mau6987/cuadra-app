import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/affordability/data/affordability_repository.dart';
import 'package:moneymap_app/features/affordability/data/demo_affordability_repository.dart';
import 'package:moneymap_app/features/affordability/domain/affordability.dart';

import '../../helpers/stub_adapter.dart';

void main() {
  final notYet = {
    'verdict': 'not_yet',
    'currency': 'BOB',
    'amount': '4000.00',
    'safe_to_spend': '500.00',
    'breakdown': {
      'current_balance': '1000.00',
      'pending_recurring': '300.00',
      'planned_savings': '0.00',
      'goal_contributions': '200.00',
    },
    'income_in_period': '3000.00',
    'remaining_variable_spending': '340.00',
    'available': '3160.00',
    'available_after': '-840.00',
    'goal_impacts': [
      {'goal_id': 'g1', 'name': 'Viaje', 'amount': '200.00', 'delay_months': 1},
      {'goal_id': 'g2', 'name': 'Fondo', 'amount': '140.00', 'delay_months': 0},
    ],
    'estimated_on': '2026-11-15',
    'projection': [
      {'on': '2026-10-30', 'balance': '1000.00'},
      {'on': '2026-11-30', 'balance': '2200.00'},
    ],
    'assumptions': {
      'period_starts_on': '2026-10-01',
      'period_ends_on': '2026-10-31',
      'monthly_income': '3000.00',
      'monthly_expenses': '1300.00',
      'monthly_goals': '500.00',
      'monthly_planned_savings': '0.00',
      'monthly_surplus': '1200.00',
      'limited_history': false,
    },
  };

  Money bob(String value) => Money(Decimal.parse(value), 'BOB');

  test('RF-12 asks without saving and reads what is available', () async {
    final adapter = RoutedStubAdapter({
      'POST /v1/affordability-checks': (200, notYet),
    });

    final result = await DioAffordabilityRepository(stubDio(adapter))
        .check(bob('4000'), categoryId: 'c-food');

    expect(adapter.sentTo('POST /v1/affordability-checks'), {
      'amount': '4000.00',
      'currency': 'BOB',
      'category_id': 'c-food',
    });
    expect(result.verdict, AffordabilityVerdict.notYet);
    expect(result.incomeInPeriod.toApi(), '3000.00');
    expect(result.remainingVariableSpending.toApi(), '340.00');
    expect(result.available.toApi(), '3160.00');
    expect(result.availableAfter.toApi(), '-840.00');
    expect(result.breakdown.currentBalance.toApi(), '1000.00');
    expect(result.breakdown.goalContributions.toApi(), '200.00');
    expect(result.projection, hasLength(2));
    expect(result.goalImpacts.map((g) => g.delayMonths), [1, 0]);
    expect(result.monthlySurplus.toApi(), '1200.00');
  });

  test('RF-13 reads when it could be done and a missing amount', () async {
    final result = await DioAffordabilityRepository(
      stubDio(
        RoutedStubAdapter({'POST /v1/affordability-checks': (200, notYet)}),
      ),
    ).check(bob('4000'));

    expect(result.verdict, AffordabilityVerdict.notYet);
    expect(result.estimatedOn, DateTime(2026, 11, 15));
    expect(result.monthlyIncome.toApi(), '3000.00');
    expect(result.monthlyExpenses.toApi(), '1300.00');
    expect(result.monthlyGoals.toApi(), '500.00');
    expect(result.limitedHistory, isFalse);
  });

  test('RF-12 fits when the amount is within what is available', () async {
    final result = await DioAffordabilityRepository(
      stubDio(
        RoutedStubAdapter({
          'POST /v1/affordability-checks': (
            200,
            {...notYet, 'verdict': 'affordable', 'available_after': '60.00'},
          ),
        }),
      ),
    ).check(bob('3100'));

    expect(result.verdict, AffordabilityVerdict.affordable);
    expect(result.availableAfter.toApi(), '60.00');
  });

  test('the demo gives both answers of the API', () async {
    const demo = DemoAffordabilityRepository();

    final fits = await demo.check(bob('800'));
    final later = await demo.check(bob('7000'));
    final far = await demo.check(bob('10000'));

    expect(fits.verdict, AffordabilityVerdict.affordable);
    expect(fits.available.toApi(), '6860.00');
    expect(fits.availableAfter.toApi(), '6060.00');
    expect(fits.breakdown.currentBalance.toApi(), '6000.00');
    expect(later.verdict, AffordabilityVerdict.notYet);
    expect(later.goalImpacts.single.amount.toApi(), '140.00');
    expect(later.estimatedOn, DateTime(2026, 11));
    expect(later.projection.first.balance.toApi(), '6860.00');
    expect(far.verdict, AffordabilityVerdict.notYet);
    expect(far.estimatedOn, DateTime(2027));
    expect(
      far.projection.last.balance.amount,
      greaterThanOrEqualTo(Decimal.parse('10000')),
    );
  });
}
