import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/features/what_if/data/what_if_repository.dart';
import 'package:moneymap_app/features/what_if/domain/what_if_base.dart';

import '../../helpers/stub_adapter.dart';

void main() {
  test(
    'RF-20 sends the period, currency and account and reads the base',
    () async {
      final adapter = RoutedStubAdapter({
        'GET /v1/what-if/baseline': (
          200,
          {
            'currency': 'BOB',
            'period_type': 'monthly',
            'periods_per_year': 12,
            'period_starts_on': '2026-10-01',
            'period_ends_on': '2026-10-31',
            'account_id': null,
            'income': [
              {
                'category_id': null,
                'name': 'Salario',
                'group': 'income',
                'amount': '1000.00',
              },
            ],
            'expenses': [
              {
                'category_id': 'c-food',
                'name': 'Comida',
                'group': 'needs',
                'amount': '250.00',
              },
            ],
            'goals': [
              {
                'goal_id': 'g1',
                'name': 'Fondo',
                'target_amount': '1000.00',
                'current_amount': '100.00',
                'monthly_contribution': null,
                'period_contribution': '0.00',
              },
            ],
          },
        ),
      });

      final base = await DioWhatIfRepository(stubDio(adapter)).baseline(
        currency: 'BOB',
        period: WhatIfPeriod.monthly,
        accountId: 'a1',
        decimals: 2,
      );

      expect(adapter.requests.single.uri.queryParameters, {
        'currency': 'BOB',
        'period_type': 'monthly',
        'account_id': 'a1',
      });
      expect(base.periodsPerYear, 12);
      expect(base.income.single.amount.toApi(), '1000.00');
      expect(base.expenses.single.name, 'Comida');
      expect(base.goals.single.monthlyContribution, isNull);
    },
  );

  test('the rows are 3 categories plus Otros and the goals', () async {
    final base = await const DemoWhatIfRepository().baseline(
      currency: 'BOB',
      period: WhatIfPeriod.monthly,
      accountId: null,
      decimals: 2,
    );
    final rows = whatIfRowsOf(base);

    expect(
      [
        for (final row in rows)
          if (row.kind == WhatIfRowKind.expense) row.name,
      ],
      ['Vivienda', 'Ocio', 'Comida', null],
    );
    expect(
      [
        for (final row in rows)
          if (row.kind == WhatIfRowKind.income) row.name,
      ],
      ['Salario', 'Ventas', 'Intereses', null],
    );
    expect(whatIfTotalOf(rows, {}), Decimal.parse('7650'));
  });

  test('the slider moves the amount and the total', () async {
    final base = await const DemoWhatIfRepository().baseline(
      currency: 'BOB',
      period: WhatIfPeriod.monthly,
      accountId: null,
      decimals: 2,
    );
    final rows = whatIfRowsOf(base);
    final home = rows.firstWhere(
      (row) => row.key == 'expense:demo-expense-home',
    );

    final amount = whatIfAmountAt(home, 150, 2);

    expect(amount, Decimal.parse('3750'));
    expect(whatIfPositionFor(home, amount), 150);
    expect(whatIfTotalOf(rows, {home.key: amount}), Decimal.parse('6400'));
  });

  test('the goals say how many months are left', () async {
    final base = await const DemoWhatIfRepository().baseline(
      currency: 'BOB',
      period: WhatIfPeriod.monthly,
      accountId: null,
      decimals: 2,
    );

    expect(whatIfGoalMonthsLeft(base.goals[0], Decimal.parse('500'), 12), 15);
    expect(whatIfGoalMonthsLeft(base.goals[1], Decimal.parse('300'), 12), 54);
    expect(whatIfGoalMonthsLeft(base.goals[0], Decimal.zero, 12), isNull);
  });
}
