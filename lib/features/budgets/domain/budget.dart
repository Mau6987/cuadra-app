import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

/// The Spending Pace of a budget (backend spec 009, RF-6 and RF-7). The API
/// gives none in the first 3 days of the month.
enum BudgetPace {
  onTrack,
  aBitFast,
  tooFast;

  static BudgetPace? fromApi(String? value) => switch (value) {
    'on_track' => BudgetPace.onTrack,
    'a_bit_fast' => BudgetPace.aBitFast,
    'too_fast' => BudgetPace.tooFast,
    _ => null,
  };
}

/// One budget of `GET /v1/budgets`: a monthly limit for an expense
/// category in one currency. What is spent, what is left, the percentage
/// and the pace come from the API; the app never adds them up.
@immutable
class Budget {
  const Budget({
    required this.id,
    required this.categoryId,
    required this.categoryName,
    required this.amount,
    required this.spent,
    required this.remaining,
    required this.percentUsed,
    required this.projected,
    required this.periodStartsOn,
    required this.periodEndsOn,
    this.pace,
  });

  factory Budget.fromJson(Map<String, dynamic> json, {int decimals = 2}) {
    final currency = json['currency'] as String;
    Money money(Object? value) =>
        Money.fromApi(value! as String, currency, decimals: decimals);
    final pace = json['pace'] as Map<String, dynamic>? ?? const {};
    return Budget(
      id: json['id'] as String,
      categoryId: json['category_id'] as String,
      categoryName: json['category_name'] as String,
      amount: money(json['amount']),
      spent: money(json['spent']),
      remaining: money(json['remaining']),
      percentUsed: json['percent_used'] as int? ?? 0,
      pace: BudgetPace.fromApi(pace['status'] as String?),
      projected: money(pace['projected_total'] ?? json['spent']),
      periodStartsOn: DateTime.parse(json['period_starts_on'] as String),
      periodEndsOn: DateTime.parse(json['period_ends_on'] as String),
    );
  }

  final String id;
  final String categoryId;
  final String categoryName;

  /// The monthly limit.
  final Money amount;

  /// Spent in the month, only in this currency (RF-4).
  final Money spent;

  /// Negative when overspent.
  final Money remaining;

  /// Rounded down; above 100 when overspent.
  final int percentUsed;
  final BudgetPace? pace;

  /// What would be spent at the close of the month at this pace.
  final Money projected;
  final DateTime periodStartsOn;
  final DateTime periodEndsOn;

  String get currency => amount.currency;

  bool get isOverspent => remaining.isNegative;

  /// From 0 to 1, for the bars.
  double get usedShare => (percentUsed / 100).clamp(0.0, 1.0);

  /// From 0 to 1, how much of the month went by on [today]: the mark on
  /// the bars. Only for drawing; every amount is the API's.
  double monthElapsed(DateTime today) {
    final day = DateTime(today.year, today.month, today.day);
    final total = periodEndsOn.difference(periodStartsOn).inDays + 1;
    final gone = day.difference(periodStartsOn).inDays + 1;
    return total <= 0 ? 0 : (gone / total).clamp(0.0, 1.0);
  }

  /// The day of the month on [today] and how many it has ("día 12 de 30").
  (int, int) monthDay(DateTime today) {
    final day = DateTime(today.year, today.month, today.day);
    final total = periodEndsOn.difference(periodStartsOn).inDays + 1;
    final gone = day.difference(periodStartsOn).inDays + 1;
    return (gone.clamp(1, total), total);
  }
}

/// What "Nuevo presupuesto" sends. Its category and currency are chosen
/// once: to change them, another budget is created (RF-2).
@immutable
class BudgetDraft {
  const BudgetDraft({required this.categoryId, required this.amount});

  final String categoryId;
  final Money amount;

  Map<String, dynamic> toJson() => {
    'category_id': categoryId,
    'amount': amount.toApi(),
    'currency': amount.currency,
  };
}

/// The limit typed in the form: positive and with the currency's decimals;
/// null when it is not.
Decimal? parseBudgetAmount(String text, {required int decimals}) {
  final value = MoneyFormat.parse(text, decimals: decimals);
  if (value == null || value <= Decimal.zero) return null;
  final scaled = value.shift(decimals);
  return scaled == scaled.truncate() ? value : null;
}
