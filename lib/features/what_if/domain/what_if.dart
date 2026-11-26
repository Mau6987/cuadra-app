import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

/// What a change of What If? moves (backend spec 009, RF-13).
enum WhatIfKind {
  /// The monthly income goes up or down.
  income('income'),

  /// A fixed expense is added or taken away.
  recurringExpense('recurring_expense'),

  /// The new monthly contribution to one goal.
  goalContribution('goal_contribution'),

  /// The new planned savings of the period.
  plannedSavings('planned_savings');

  WhatIfKind(this.api);

  final String api;

  /// Income and fixed expenses go either way; the other two are the new
  /// amount.
  bool get hasDirection => this == income || this == recurringExpense;
}

/// One change to simulate, always with a positive [amount]: [lowers] says
/// whether the income goes down or the fixed expense is taken away.
@immutable
class WhatIfChange {
  const WhatIfChange({
    required this.kind,
    required this.amount,
    this.lowers = false,
    this.goalId,
  });

  final WhatIfKind kind;
  final Money amount;
  final bool lowers;

  /// Only for [WhatIfKind.goalContribution].
  final String? goalId;

  /// One item of `changes` in `POST /v1/what-if`.
  Map<String, dynamic> toJson() {
    final signed = lowers ? '-${amount.toApi()}' : amount.toApi();
    return switch (kind) {
      WhatIfKind.income || WhatIfKind.recurringExpense => {
        'type': kind.api,
        'monthly_change': signed,
      },
      WhatIfKind.goalContribution => {
        'type': kind.api,
        'goal_id': goalId,
        'monthly_amount': amount.toApi(),
      },
      WhatIfKind.plannedSavings => {'type': kind.api, 'amount': amount.toApi()},
    };
  }
}

/// A goal's estimated date before and after; null when it has no pace.
@immutable
class WhatIfGoal {
  const WhatIfGoal({
    required this.goalId,
    required this.name,
    required this.estimatedCompletion,
    required this.estimatedCompletionAfter,
    required this.delayMonths,
  });

  final String goalId;
  final String name;
  final DateTime? estimatedCompletion;
  final DateTime? estimatedCompletionAfter;

  /// Positive when it moves later, negative when earlier; null when one of
  /// the two dates is missing.
  final int? delayMonths;
}

/// One horizon of the Forecast, before and after the changes.
@immutable
class WhatIfPoint {
  const WhatIfPoint({
    required this.days,
    required this.on,
    required this.balance,
    required this.balanceAfter,
  });

  final int days;
  final DateTime on;
  final Money balance;
  final Money balanceAfter;
}

/// `POST /v1/what-if`: everything before and after, in one currency.
/// Nothing is saved (RF-12).
@immutable
class WhatIfResult {
  const WhatIfResult({
    required this.safeToSpend,
    required this.safeToSpendAfter,
    required this.goals,
    required this.forecast,
    required this.goesNegativeOn,
    required this.goesNegativeOnAfter,
    required this.periodStartsOn,
    required this.periodEndsOn,
    required this.monthlySavings,
    required this.monthlySavingsAfter,
  });

  factory WhatIfResult.fromJson(
    Map<String, dynamic> json, {
    required int decimals,
  }) {
    final currency = json['currency'] as String;
    Money money(Object? value) =>
        Money.fromApi(value as String? ?? '0', currency, decimals: decimals);
    DateTime? day(Object? value) =>
        value == null ? null : DateTime.parse(value as String);
    final assumptions = json['assumptions'] as Map<String, dynamic>;
    return WhatIfResult(
      safeToSpend: money(json['safe_to_spend']),
      safeToSpendAfter: money(json['safe_to_spend_after']),
      goals: [
        for (final row in (json['goals'] as List).cast<Map<String, dynamic>>())
          WhatIfGoal(
            goalId: row['goal_id'] as String,
            name: row['name'] as String,
            estimatedCompletion: day(row['estimated_completion']),
            estimatedCompletionAfter: day(row['estimated_completion_after']),
            delayMonths: row['delay_months'] as int?,
          ),
      ],
      forecast: [
        for (final row
            in (json['forecast'] as List).cast<Map<String, dynamic>>())
          WhatIfPoint(
            days: row['days'] as int,
            on: DateTime.parse(row['on'] as String),
            balance: money(row['balance']),
            balanceAfter: money(row['balance_after']),
          ),
      ]..sort((a, b) => a.days.compareTo(b.days)),
      goesNegativeOn: day(json['goes_negative_on']),
      goesNegativeOnAfter: day(json['goes_negative_on_after']),
      periodStartsOn: DateTime.parse(assumptions['period_starts_on'] as String),
      periodEndsOn: DateTime.parse(assumptions['period_ends_on'] as String),
      monthlySavings: money(assumptions['monthly_savings']),
      monthlySavingsAfter: money(assumptions['monthly_savings_after']),
    );
  }

  final Money safeToSpend;

  /// Negative when the changes take it below zero.
  final Money safeToSpendAfter;
  final List<WhatIfGoal> goals;

  /// 30, 60 and 90 days, in that order.
  final List<WhatIfPoint> forecast;
  final DateTime? goesNegativeOn;
  final DateTime? goesNegativeOnAfter;

  // The assumptions shown next to the result (RF-14).
  final DateTime periodStartsOn;
  final DateTime periodEndsOn;
  final Money monthlySavings;
  final Money monthlySavingsAfter;

  String get currency => safeToSpend.currency;

  /// How much Safe to Spend moves, for "+Bs 200" next to it.
  Money get safeToSpendChange => Money(
    safeToSpendAfter.amount - safeToSpend.amount,
    currency,
    decimals: safeToSpend.decimals,
  );

  bool get changesSafeToSpend => safeToSpendChange.amount != Decimal.zero;
}
