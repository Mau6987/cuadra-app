import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

/// The period the simulator asks for (backend spec 009, RF-20).
enum WhatIfPeriod {
  monthly('monthly', 12),
  semiMonthly('semi_monthly', 24),
  weekly('weekly', 52);

  WhatIfPeriod(this.api, this.periodsPerYear);
  final String api;
  final int periodsPerYear;

  static WhatIfPeriod fromApi(String value) => switch (value) {
    'weekly' => weekly,
    'semi_monthly' => semiMonthly,
    _ => monthly,
  };
}

/// One category with movements in the period (RF-21). `categoryId` and `name`
/// are null for "Sin categoría" (the deleted ones, together).
@immutable
class WhatIfBaseCategory {
  const WhatIfBaseCategory({
    required this.categoryId,
    required this.name,
    required this.group,
    required this.amount,
  });

  factory WhatIfBaseCategory.fromJson(
    Map<String, dynamic> json, {
    required String currency,
    required int decimals,
  }) => WhatIfBaseCategory(
    categoryId: json['category_id'] as String?,
    name: json['name'] as String?,
    group: json['group'] as String? ?? 'needs',
    amount: Money.fromApi(
      json['amount'] as String,
      currency,
      decimals: decimals,
    ),
  );

  final String? categoryId;
  final String? name;

  /// `income`, `needs` or `lifestyle`.
  final String group;
  final Money amount;
}

/// An active goal of the currency and its pace (RF-22).
@immutable
class WhatIfBaseGoal {
  const WhatIfBaseGoal({
    required this.goalId,
    required this.name,
    required this.targetAmount,
    required this.currentAmount,
    required this.monthlyContribution,
    required this.periodContribution,
  });

  factory WhatIfBaseGoal.fromJson(
    Map<String, dynamic> json, {
    required String currency,
    required int decimals,
  }) {
    Money money(Object? value) =>
        Money.fromApi(value! as String, currency, decimals: decimals);
    final monthly = json['monthly_contribution'] as String?;
    return WhatIfBaseGoal(
      goalId: json['goal_id'] as String,
      name: json['name'] as String,
      targetAmount: money(json['target_amount']),
      currentAmount: money(json['current_amount']),
      monthlyContribution: monthly == null ? null : money(monthly),
      periodContribution: money(json['period_contribution']),
    );
  }

  final String goalId;
  final String name;
  final Money targetAmount;
  final Money currentAmount;

  /// The average monthly contribution; null when it has none.
  final Money? monthlyContribution;

  /// That pace passed to the requested period; zero when it has none.
  final Money periodContribution;
}

/// `GET /v1/what-if/baseline` (RF-20 to RF-23): the starting point of the
/// simulator. Nothing is saved.
@immutable
class WhatIfBase {
  const WhatIfBase({
    required this.currency,
    required this.period,
    required this.periodsPerYear,
    required this.startsOn,
    required this.endsOn,
    required this.accountId,
    required this.income,
    required this.expenses,
    required this.goals,
  });

  factory WhatIfBase.fromJson(
    Map<String, dynamic> json, {
    required int decimals,
  }) {
    final currency = json['currency'] as String;
    return WhatIfBase(
      currency: currency,
      period: WhatIfPeriod.fromApi(json['period_type'] as String),
      periodsPerYear: json['periods_per_year'] as int? ?? 12,
      startsOn: DateTime.parse(json['period_starts_on'] as String),
      endsOn: DateTime.parse(json['period_ends_on'] as String),
      accountId: json['account_id'] as String?,
      income: [
        for (final row in (json['income'] as List).cast<Map<String, dynamic>>())
          WhatIfBaseCategory.fromJson(
            row,
            currency: currency,
            decimals: decimals,
          ),
      ],
      expenses: [
        for (final row
            in (json['expenses'] as List).cast<Map<String, dynamic>>())
          WhatIfBaseCategory.fromJson(
            row,
            currency: currency,
            decimals: decimals,
          ),
      ],
      goals: [
        for (final row in (json['goals'] as List).cast<Map<String, dynamic>>())
          WhatIfBaseGoal.fromJson(row, currency: currency, decimals: decimals),
      ],
    );
  }

  final String currency;
  final WhatIfPeriod period;
  final int periodsPerYear;
  final DateTime startsOn;
  final DateTime endsOn;
  final String? accountId;
  final List<WhatIfBaseCategory> income;
  final List<WhatIfBaseCategory> expenses;
  final List<WhatIfBaseGoal> goals;
}

/// What a row of the simulator moves.
enum WhatIfRowKind { expense, income, goal }

/// One slider of the simulator: a category, "Otros" or a goal.
@immutable
class WhatIfRow {
  const WhatIfRow({
    required this.key,
    required this.kind,
    required this.name,
    required this.others,
    required this.base,
    required this.reference,
    required this.start,
  });

  /// Stable between periods: `expense:<id>`, `expense:others`, `goal:<id>`.
  final String key;
  final WhatIfRowKind kind;

  /// Null for "Otros" or "Sin categoría"; the view resolves its text.
  final String? name;
  final bool others;
  final Decimal base;

  /// The amount the slider measures against: [base], or the largest of its
  /// kind when [base] is zero.
  final Decimal reference;

  /// Where the slider starts: 100 (the base) or 0 when the base is zero.
  final int start;
}

typedef WhatIfAmounts = Map<String, Decimal>;

/// The 3 biggest categories of each kind; the rest goes into "Otros".
const whatIfTop = 3;

/// The slider is a multiplier of the reference in hundredths: 0 to ×3.
const whatIfSliderMax = 300;

List<WhatIfRow> _grouped(WhatIfRowKind kind, List<WhatIfBaseCategory> items) {
  final sorted = [...items]
    ..sort((a, b) => b.amount.amount.compareTo(a.amount.amount));
  final top = [
    for (final (i, item) in sorted.take(whatIfTop).indexed)
      WhatIfRow(
        key: '${kind.name}:${item.categoryId ?? 'none-$i'}',
        kind: kind,
        name: item.name,
        others: false,
        base: item.amount.amount,
        reference: item.amount.amount,
        start: 100,
      ),
  ];
  final rest = sorted
      .skip(whatIfTop)
      .fold(Decimal.zero, (sum, item) => sum + item.amount.amount);
  return [
    ...top,
    WhatIfRow(
      key: '${kind.name}:others',
      kind: kind,
      name: null,
      others: true,
      base: rest,
      reference: rest,
      start: 100,
    ),
  ];
}

/// The simulator rows: 3 expenses + Otros, 3 incomes + Otros, and the goals.
List<WhatIfRow> whatIfRowsOf(WhatIfBase base) {
  final rows = [
    ..._grouped(WhatIfRowKind.expense, base.expenses),
    ..._grouped(WhatIfRowKind.income, base.income),
    for (final goal in base.goals)
      WhatIfRow(
        key: 'goal:${goal.goalId}',
        kind: WhatIfRowKind.goal,
        name: goal.name,
        others: false,
        base: goal.periodContribution.amount,
        reference: goal.periodContribution.amount,
        start: 100,
      ),
  ];
  Decimal largest(WhatIfRowKind kind) {
    final values = rows.where((r) => r.kind == kind).map((r) => r.base);
    final max = values.fold(Decimal.zero, (a, b) => a > b ? a : b);
    return max < Decimal.one ? Decimal.one : max;
  }

  return [
    for (final row in rows)
      if (row.base == Decimal.zero)
        WhatIfRow(
          key: row.key,
          kind: row.kind,
          name: row.name,
          others: row.others,
          base: row.base,
          reference: largest(row.kind),
          start: 0,
        )
      else
        row,
  ];
}

/// The amount of a row with the slider at [position] (hundredths of its
/// reference); [decimals] is the currency's.
Decimal whatIfAmountAt(WhatIfRow row, int position, int decimals) {
  if (position == row.start) return row.base;
  final value =
      row.reference * Decimal.fromInt(position) / Decimal.fromInt(100);
  return value
      .toDecimal(scaleOnInfinitePrecision: decimals + 1)
      .round(scale: decimals);
}

/// What the user moved or typed on each row; the missing ones keep their base.
Decimal whatIfAmountOf(WhatIfRow row, WhatIfAmounts amounts) =>
    amounts[row.key] ?? row.base;

/// Where the slider goes for an amount. An amount outside the range leaves
/// the slider at the edge but still counts in the total.
int whatIfPositionFor(WhatIfRow row, Decimal amount) {
  if (amount == row.base) return row.start;
  if (row.reference == Decimal.zero) return 0;
  final position = (amount * Decimal.fromInt(100) / row.reference)
      .toDecimal(scaleOnInfinitePrecision: 2)
      .round()
      .toBigInt()
      .toInt();
  return position.clamp(0, whatIfSliderMax);
}

/// What a kind of row adds up to (income, expenses or goals).
Decimal whatIfSumOf(
  List<WhatIfRow> rows,
  WhatIfAmounts amounts,
  WhatIfRowKind kind,
) => rows
    .where((row) => row.kind == kind)
    .fold(Decimal.zero, (sum, row) => sum + whatIfAmountOf(row, amounts));

/// Income − expenses − goals, with what every row marks.
Decimal whatIfTotalOf(List<WhatIfRow> rows, WhatIfAmounts amounts) => rows.fold(
  Decimal.zero,
  (total, row) => row.kind == WhatIfRowKind.income
      ? total + whatIfAmountOf(row, amounts)
      : total - whatIfAmountOf(row, amounts),
);

/// When a goal arrives contributing [periodAmount] each period: what is left
/// divided by the monthly pace, rounded up. Null when it contributes nothing
/// or would take more than 100 years (like the API).
int? whatIfGoalMonthsLeft(
  WhatIfBaseGoal goal,
  Decimal periodAmount,
  int periodsPerYear,
) {
  final remaining = goal.targetAmount.amount - goal.currentAmount.amount;
  if (remaining <= Decimal.zero) return 0;
  final monthly =
      (periodAmount * Decimal.fromInt(periodsPerYear) / Decimal.fromInt(12))
          .toDecimal(scaleOnInfinitePrecision: 6);
  if (monthly <= Decimal.zero) return null;
  final months = (remaining / monthly)
      .toDecimal(scaleOnInfinitePrecision: 4)
      .ceil()
      .toBigInt()
      .toInt();
  return months > 1200 ? null : months;
}
