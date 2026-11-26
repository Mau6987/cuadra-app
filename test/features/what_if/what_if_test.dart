import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/what_if/data/what_if_repository.dart';
import 'package:moneymap_app/features/what_if/domain/what_if.dart';

Money bs(String amount) => Money(Decimal.parse(amount), 'BOB');

void main() {
  test('RF-13 each change goes as docs/api.md asks', () {
    expect(WhatIfChange(kind: WhatIfKind.income, amount: bs('500')).toJson(), {
      'type': 'income',
      'monthly_change': '500.00',
    });
    expect(
      WhatIfChange(
        kind: WhatIfKind.income,
        amount: bs('500'),
        lowers: true,
      ).toJson(),
      {'type': 'income', 'monthly_change': '-500.00'},
    );
    expect(
      WhatIfChange(
        kind: WhatIfKind.recurringExpense,
        amount: bs('200'),
        lowers: true,
      ).toJson(),
      {'type': 'recurring_expense', 'monthly_change': '-200.00'},
    );
    expect(
      WhatIfChange(
        kind: WhatIfKind.goalContribution,
        amount: bs('300'),
        goalId: 'g1',
      ).toJson(),
      {
        'type': 'goal_contribution',
        'goal_id': 'g1',
        'monthly_amount': '300.00',
      },
    );
    expect(
      WhatIfChange(kind: WhatIfKind.plannedSavings, amount: bs('0')).toJson(),
      {'type': 'planned_savings', 'amount': '0.00'},
    );
  });

  test('reads POST /v1/what-if as docs/api.md returns it', () {
    final result = WhatIfResult.fromJson(const {
      'currency': 'BOB',
      'safe_to_spend': '500.00',
      'safe_to_spend_after': '-200.00',
      'goals': [
        {
          'goal_id': 'g1',
          'name': 'Viaje',
          'estimated_completion': '2028-10-21',
          'estimated_completion_after': null,
          'delay_months': null,
        },
      ],
      'forecast': [
        {
          'days': 60,
          'on': '2026-12-20',
          'balance': '0.00',
          'balance_after': '-1000.00',
        },
        {
          'days': 30,
          'on': '2026-11-20',
          'balance': '500.00',
          'balance_after': '0.00',
        },
      ],
      'goes_negative_on': '2026-12-21',
      'goes_negative_on_after': '2026-11-21',
      'assumptions': {
        'period_starts_on': '2026-10-01',
        'period_ends_on': '2026-10-31',
        'monthly_savings': '500.00',
        'monthly_savings_after': '300.00',
      },
    }, decimals: 2);

    expect(result.safeToSpend, bs('500'));
    expect(result.safeToSpendAfter.isNegative, isTrue);
    expect(result.changesSafeToSpend, isTrue);
    expect(result.goals.single.estimatedCompletion, DateTime(2028, 10, 21));
    expect(result.goals.single.estimatedCompletionAfter, isNull);
    expect([for (final p in result.forecast) p.days], [30, 60]);
    expect(result.forecast.last.balanceAfter, bs('-1000'));
    expect(result.goesNegativeOnAfter, DateTime(2026, 11, 21));
    expect(result.monthlySavingsAfter, bs('300'));
  });

  test('the demo moves Safe to Spend by the change', () async {
    final result = await const DemoWhatIfRepository().simulate('BOB', [
      WhatIfChange(kind: WhatIfKind.recurringExpense, amount: bs('200')),
    ], decimals: 2);

    expect(result.safeToSpend, bs('4200'));
    expect(result.safeToSpendAfter, bs('4000'));
    expect(result.forecast.first.balanceAfter, bs('2800'));
  });
}
