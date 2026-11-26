import 'package:decimal/decimal.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/affordability/data/affordability_repository.dart';
import 'package:moneymap_app/features/affordability/domain/affordability.dart';

/// [AffordabilityRepository] for the demo mode, with the demo Map's numbers:
/// Safe to Spend of Bs 4.200, Bs 3.000 of income still to arrive this period
/// and Bs 340 of variable spending still to be spent (Bs 6.860 available).
/// At Bs 1.200 of monthly surplus, it is one month for every Bs 1.200 missing.
class DemoAffordabilityRepository implements AffordabilityRepository {
  const DemoAffordabilityRepository();

  static const _safeToSpend = {'BOB': '4200.00', 'USD': '350.00'};
  static const _currentBalance = {'BOB': '6000.00', 'USD': '350.00'};
  static const _pendingRecurring = {'BOB': '1500.00', 'USD': '0.00'};
  static const _plannedSavings = {'BOB': '0.00', 'USD': '0.00'};
  static const _incomeInPeriod = {'BOB': '3000.00', 'USD': '0.00'};
  static const _remainingVariable = {'BOB': '340.00', 'USD': '0.00'};
  static const _goalContributions = {'BOB': '300.00'};
  static const _monthlyIncome = {'BOB': '3000.00', 'USD': '0.00'};
  static const _monthlyExpenses = {'BOB': '1300.00', 'USD': '350.00'};
  static const _monthlyGoals = {'BOB': '500.00', 'USD': '0.00'};
  static const _monthlySurplus = {'BOB': '1200.00', 'USD': '0.00'};

  @override
  Future<AffordabilityResult> check(Money amount, {String? categoryId}) async {
    final code = amount.currency;
    final safe = Decimal.parse(_safeToSpend[code] ?? '0');
    final currentBalance = Decimal.parse(_currentBalance[code] ?? '0');
    final income = Decimal.parse(_incomeInPeriod[code] ?? '0');
    final variable = Decimal.parse(_remainingVariable[code] ?? '0');
    final goals = Decimal.parse(_goalContributions[code] ?? '0');
    final surplus = Decimal.parse(_monthlySurplus[code] ?? '0');
    final available = safe + income - variable;
    final missing = amount.amount - available;
    String text(Decimal value) => value.toStringAsFixed(amount.decimals);

    final affordable = missing <= Decimal.zero;
    var months = 0;
    String? estimatedOn;
    if (!affordable && surplus > Decimal.zero) {
      months = (missing / surplus)
          .toDecimal(scaleOnInfinitePrecision: 4)
          .ceil()
          .toBigInt()
          .toInt();
      estimatedOn = DateTime(
        2026,
        10 + months,
      ).toIso8601String().substring(0, 10);
    }
    final projection = <Map<String, String>>[];
    if (!affordable && months > 0) {
      projection.add({'on': '2026-10-30', 'balance': text(available)});
      var balance = available;
      for (var month = 1; month <= months; month++) {
        balance += surplus;
        projection.add({
          'on': DateTime(2026, 10 + month).toIso8601String().substring(0, 10),
          'balance': text(balance < amount.amount ? amount.amount : balance),
        });
      }
    }
    final fromGoals = missing > goals ? goals : missing;
    return AffordabilityResult.fromJson({
      'verdict': affordable ? 'affordable' : 'not_yet',
      'currency': code,
      'amount': amount.toApi(),
      'safe_to_spend': text(safe),
      'breakdown': {
        'current_balance': text(currentBalance),
        'pending_recurring': text(
          Decimal.parse(_pendingRecurring[code] ?? '0'),
        ),
        'planned_savings': text(Decimal.parse(_plannedSavings[code] ?? '0')),
        'goal_contributions': text(goals),
      },
      'income_in_period': text(income),
      'remaining_variable_spending': text(variable),
      'available': text(available),
      'available_after': text(-missing),
      'goal_impacts': [
        if (!affordable && fromGoals > Decimal.zero)
          {
            'goal_id': 'g1',
            'name': 'Fondo de emergencia',
            'amount': text(fromGoals),
            'delay_months': 1,
          },
      ],
      'estimated_on': estimatedOn,
      'projection': projection,
      'assumptions': {
        'period_starts_on': '2026-10-01',
        'period_ends_on': '2026-10-31',
        'monthly_income': text(Decimal.parse(_monthlyIncome[code] ?? '0')),
        'monthly_expenses': text(Decimal.parse(_monthlyExpenses[code] ?? '0')),
        'monthly_goals': text(Decimal.parse(_monthlyGoals[code] ?? '0')),
        'monthly_planned_savings': text(Decimal.zero),
        'monthly_surplus': text(surplus),
        'limited_history': false,
      },
    }, decimals: amount.decimals);
  }
}
