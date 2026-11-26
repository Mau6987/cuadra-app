import 'package:flutter/foundation.dart' show immutable;

/// How the user plans their money, chosen in the onboarding (`period_type`
/// of `PUT /v1/me/settings`).
enum PeriodKind { weekly, semiMonthly, monthly }

/// The current financial period, as Safe to Spend sends it
/// (`period_starts_on` and `period_ends_on`). The API has no way to read
/// `period_type` back, so its kind comes from its length: a week, a half
/// month or a month. Only days are worked out here, never money.
@immutable
class FinancialPeriod {
  const FinancialPeriod({required this.start, required this.end});

  /// Both days included.
  final DateTime start;
  final DateTime end;

  PeriodKind get kind {
    final days = end.difference(start).inDays + 1;
    if (days <= 7) return PeriodKind.weekly;
    if (days <= 16) return PeriodKind.semiMonthly;
    return PeriodKind.monthly;
  }

  /// A calendar month (it starts on day 1): "Este mes" already covers it.
  bool get isCalendarMonth => kind == PeriodKind.monthly && start.day == 1;

  /// The period right before this one, of the same kind.
  FinancialPeriod previous() {
    final end = start.subtract(const Duration(days: 1));
    final from = switch (kind) {
      PeriodKind.weekly => start.subtract(const Duration(days: 7)),
      // Halves start on day d (1 to 13) and d + 15.
      PeriodKind.semiMonthly =>
        start.day > 15
            ? DateTime(start.year, start.month, start.day - 15)
            : DateTime(start.year, start.month - 1, start.day + 15),
      PeriodKind.monthly => DateTime(start.year, start.month - 1, start.day),
    };
    return FinancialPeriod(start: from, end: end);
  }

  @override
  bool operator ==(Object other) =>
      other is FinancialPeriod && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);
}
