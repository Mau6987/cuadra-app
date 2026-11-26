import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/features/forecast/data/forecast_repository.dart';
import 'package:moneymap_app/features/forecast/domain/forecast.dart';

void main() {
  Map<String, dynamic> json() => {
    'currency': 'BOB',
    'balance': '2500.00',
    'points': [
      {'days': 90, 'on': '2027-01-19', 'balance': '-500.00'},
      {'days': 30, 'on': '2026-11-20', 'balance': '3000.00'},
      {'days': 60, 'on': '2026-12-20', 'balance': '0.00'},
    ],
    'goes_negative_on': '2026-12-21',
    'limited_history': true,
    'assumptions': {
      'recurring_income': '3000.00',
      'recurring_expenses': '700.00',
      'goal_contributions': '300.00',
      'variable_spending': '1500.00',
      'history_months': 0,
    },
  };

  test('reads GET /v1/forecast as docs/api.md returns it', () {
    final forecast = Forecast.fromJson(json(), decimals: 2);

    expect(forecast.currency, 'BOB');
    expect(forecast.balance.toApi(), '2500.00');
    expect([for (final p in forecast.points) p.days], [30, 60, 90]);
    expect(forecast.at(90).balance.isNegative, isTrue);
    expect(forecast.at(30).on, DateTime(2026, 11, 20));
    expect(forecast.goesNegativeOn, DateTime(2026, 12, 21));
    expect(forecast.limitedHistory, isTrue);
    expect(forecast.recurringIncome.toApi(), '3000.00');
    expect(forecast.recurringExpenses.toApi(), '700.00');
    expect(forecast.goalContributions.toApi(), '300.00');
    expect(forecast.variableSpending.toApi(), '1500.00');
    expect(forecast.historyMonths, 0);
  });

  test('without goes_negative_on the balance stays above zero', () {
    final forecast = Forecast.fromJson(
      json()..['goes_negative_on'] = null,
      decimals: 2,
    );

    expect(forecast.goesNegativeOn, isNull);
  });

  test('the demo gives the PRD §6.18 example: Bs 3.000 in 30 days', () async {
    final forecast = await const DemoForecastRepository().forecast(
      'BOB',
      decimals: 2,
    );

    expect(forecast.balance.toApi(), '2500.00');
    expect(forecast.at(30).balance.toApi(), '3000.00');
    expect(forecast.at(60).balance.toApi(), '3500.00');
    expect(forecast.at(90).balance.toApi(), '4000.00');
  });
}
