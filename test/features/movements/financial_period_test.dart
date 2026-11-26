import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/features/movements/domain/financial_period.dart';
import 'package:moneymap_app/features/movements/domain/movements_query.dart';

FinancialPeriod period(DateTime start, DateTime end) =>
    FinancialPeriod(start: start, end: end);

void main() {
  test('a week goes back seven days', () {
    final week = period(DateTime(2026, 10, 19), DateTime(2026, 10, 25));

    expect(week.kind, PeriodKind.weekly);
    expect(
      week.previous(),
      period(DateTime(2026, 10, 12), DateTime(2026, 10, 18)),
    );
  });

  test('the second half goes back to the first of the same month', () {
    final half = period(DateTime(2026, 10, 16), DateTime(2026, 10, 31));

    expect(half.kind, PeriodKind.semiMonthly);
    expect(half.previous(), period(DateTime(2026, 10), DateTime(2026, 10, 15)));
  });

  test('the first half goes back to the second of last month', () {
    final half = period(DateTime(2026, 10, 5), DateTime(2026, 10, 19));

    expect(half.kind, PeriodKind.semiMonthly);
    expect(
      half.previous(),
      period(DateTime(2026, 9, 20), DateTime(2026, 10, 4)),
    );
  });

  test('a month from payday goes back one month', () {
    final month = period(DateTime(2026, 10, 25), DateTime(2026, 11, 24));

    expect(month.kind, PeriodKind.monthly);
    expect(month.isCalendarMonth, isFalse);
    expect(
      month.previous(),
      period(DateTime(2026, 9, 25), DateTime(2026, 10, 24)),
    );
  });

  test('a calendar month is already "Este mes"', () {
    expect(
      period(DateTime(2026, 10), DateTime(2026, 10, 31)).isCalendarMonth,
      isTrue,
    );
  });

  test('the query asks for the days of the period', () {
    final half = period(DateTime(2026, 10, 16), DateTime(2026, 10, 31));
    final today = DateTime(2026, 10, 18);

    final current = const MovementsQuery().withDates(
      MovementsDates.thisPeriod,
      today: today,
      period: half,
    );
    final last = current.withDates(
      MovementsDates.lastPeriod,
      today: today,
      period: half,
    );

    expect(current.toParameters(), {'from': '2026-10-16', 'to': '2026-10-31'});
    expect(last.toParameters(), {'from': '2026-10-01', 'to': '2026-10-15'});
  });
}
