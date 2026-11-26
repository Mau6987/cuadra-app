import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

/// The balance the API projects for one of the three horizons.
@immutable
class ForecastPoint {
  const ForecastPoint({
    required this.days,
    required this.on,
    required this.balance,
  });

  factory ForecastPoint.fromJson(
    Map<String, dynamic> json, {
    required String currency,
    required int decimals,
  }) => ForecastPoint(
    days: json['days'] as int,
    on: DateTime.parse(json['on'] as String),
    balance: Money.fromApi(
      json['balance'] as String,
      currency,
      decimals: decimals,
    ),
  );

  /// 30, 60 or 90.
  final int days;
  final DateTime on;

  /// Negative when the balance would go below zero.
  final Money balance;
}

/// `GET /v1/forecast?currency=` (backend spec 010): the balance of one
/// currency in 30, 60 and 90 days. An estimate, never a recommendation;
/// every amount comes from the API.
@immutable
class Forecast {
  const Forecast({
    required this.balance,
    required this.points,
    required this.goesNegativeOn,
    required this.limitedHistory,
    required this.recurringIncome,
    required this.recurringExpenses,
    required this.goalContributions,
    required this.variableSpending,
    required this.historyMonths,
  });

  factory Forecast.fromJson(
    Map<String, dynamic> json, {
    required int decimals,
  }) {
    final currency = json['currency'] as String;
    Money money(Object? value) =>
        Money.fromApi(value as String? ?? '0', currency, decimals: decimals);
    final assumptions = json['assumptions'] as Map<String, dynamic>? ?? {};
    final negative = json['goes_negative_on'] as String?;
    return Forecast(
      balance: money(json['balance']),
      points: [
        for (final row in (json['points'] as List).cast<Map<String, dynamic>>())
          ForecastPoint.fromJson(row, currency: currency, decimals: decimals),
      ]..sort((a, b) => a.days.compareTo(b.days)),
      goesNegativeOn: negative == null ? null : DateTime.parse(negative),
      limitedHistory: json['limited_history'] as bool? ?? false,
      recurringIncome: money(assumptions['recurring_income']),
      recurringExpenses: money(assumptions['recurring_expenses']),
      goalContributions: money(assumptions['goal_contributions']),
      variableSpending: money(assumptions['variable_spending']),
      historyMonths: assumptions['history_months'] as int? ?? 0,
    );
  }

  /// Today's balance: the sum of the accounts in this currency.
  final Money balance;

  /// 30, 60 and 90 days, in that order.
  final List<ForecastPoint> points;

  /// When the balance would go below zero within the 90 days (RF-4).
  final DateTime? goesNegativeOn;

  /// Less than one full month of data: the estimate gets better with more
  /// history (RF-6).
  final bool limitedHistory;

  // The assumptions (RF-5): recurring ones of the next 30 days, the rest a
  // month.
  final Money recurringIncome;
  final Money recurringExpenses;
  final Money goalContributions;
  final Money variableSpending;
  final int historyMonths;

  String get currency => balance.currency;

  /// The point of [days], or the first one.
  ForecastPoint at(int days) =>
      points.firstWhere((p) => p.days == days, orElse: () => points.first);
}
