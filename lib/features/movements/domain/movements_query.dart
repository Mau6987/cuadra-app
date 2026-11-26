import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/features/movements/domain/financial_period.dart';

/// Which days the history shows (mockup "Filtros" → "Fecha"). The two
/// periods follow how the user plans their money: a week, a half month or
/// a month from their start day.
enum MovementsDates { all, thisPeriod, lastPeriod, thisMonth, lastMonth, range }

/// What `GET /v1/transactions` is asked for: the account, the category,
/// the days and the text of the description (spec 002, RF-32 of the
/// backend). "Todo · Gastos · Ingresos" is not here: it filters what is
/// already loaded.
@immutable
class MovementsQuery {
  const MovementsQuery({
    this.accountId,
    this.categoryId,
    this.dates = MovementsDates.all,
    this.from,
    this.to,
    this.search = '',
  });

  final String? accountId;
  final String? categoryId;
  final MovementsDates dates;

  /// Both days included; null is open.
  final DateTime? from;
  final DateTime? to;
  final String search;

  /// How many filters of the sheet are on, for the badge of its button.
  int get activeFilters =>
      (accountId == null ? 0 : 1) +
      (categoryId == null ? 0 : 1) +
      (dates == MovementsDates.all ? 0 : 1);

  /// The query parameters, only those that are set.
  Map<String, Object> toParameters() {
    String day(DateTime d) => d.toIso8601String().substring(0, 10);
    final text = search.trim();
    return {
      'account_id': ?accountId,
      'category_id': ?categoryId,
      if (from != null) 'from': day(from!),
      if (to != null) 'to': day(to!),
      if (text.isNotEmpty) 'q': text,
    };
  }

  /// "Este mes" or "Mes pasado" as of [today], the current or previous
  /// financial [period], or a range of days.
  MovementsQuery withDates(
    MovementsDates dates, {
    required DateTime today,
    FinancialPeriod? period,
    DateTime? from,
    DateTime? to,
  }) {
    final previous = period?.previous();
    final (start, end) = switch (dates) {
      MovementsDates.all => (null, null),
      MovementsDates.thisPeriod => (period?.start, period?.end),
      MovementsDates.lastPeriod => (previous?.start, previous?.end),
      MovementsDates.thisMonth => (
        DateTime(today.year, today.month),
        DateTime(today.year, today.month + 1, 0),
      ),
      MovementsDates.lastMonth => (
        DateTime(today.year, today.month - 1),
        DateTime(today.year, today.month, 0),
      ),
      MovementsDates.range => (from, to),
    };
    return _copy(dates: dates, from: start, to: end);
  }

  MovementsQuery withAccount(String? accountId) =>
      _copy(accountId: () => accountId);

  MovementsQuery withCategory(String? categoryId) =>
      _copy(categoryId: () => categoryId);

  MovementsQuery withSearch(String search) => _copy(search: search);

  MovementsQuery _copy({
    String? Function()? accountId,
    String? Function()? categoryId,
    MovementsDates? dates,
    DateTime? from,
    DateTime? to,
    String? search,
  }) {
    final changesDates = dates != null;
    return MovementsQuery(
      accountId: accountId == null ? this.accountId : accountId(),
      categoryId: categoryId == null ? this.categoryId : categoryId(),
      dates: dates ?? this.dates,
      from: changesDates ? from : this.from,
      to: changesDates ? to : this.to,
      search: search ?? this.search,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is MovementsQuery &&
      other.accountId == accountId &&
      other.categoryId == categoryId &&
      other.dates == dates &&
      other.from == from &&
      other.to == to &&
      other.search == search;

  @override
  int get hashCode =>
      Object.hash(accountId, categoryId, dates, from, to, search);
}
