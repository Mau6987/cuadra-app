import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart' show DateUtils, immutable;
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/what_if/domain/what_if_base.dart';

enum GoalStatus {
  active,
  paused,
  achieved,
  archived;

  static GoalStatus fromApi(String value) => GoalStatus.values.firstWhere(
    (s) => s.name == value,
    orElse: () => GoalStatus.active,
  );
}

/// Priorities go from 1 (the highest) to 5 in the API; the app offers
/// Alta, Media and Baja (mockup "Nueva meta") as 1, 3 and 5. Without one, 3.
const goalPriorities = [1, 3, 5];
const defaultGoalPriority = 3;

/// The option of the three that a priority of the API falls in.
int goalPriorityLevel(int priority) => priority <= 2
    ? 1
    : priority >= 4
    ? 5
    : 3;

/// One goal of `GET /v1/goals`, in its own currency. What is saved and the
/// progress come from the API (the database keeps them).
@immutable
class Goal {
  const Goal({
    required this.id,
    required this.name,
    required this.target,
    required this.saved,
    required this.progressPercent,
    this.targetDate,
    this.priority = defaultGoalPriority,
    this.status = GoalStatus.active,
    this.estimatedCompletion,
    this.suggestedContribution,
    this.periodType = WhatIfPeriod.monthly,
  });

  factory Goal.fromJson(Map<String, dynamic> json, {int decimals = 2}) {
    final currency = json['currency'] as String;
    final date = json['target_date'] as String?;
    final estimated = json['estimated_completion'] as String?;
    final suggested = json['suggested_contribution'] as String?;
    return Goal(
      id: json['id'] as String,
      name: json['name'] as String,
      target: Money.fromApi(
        json['target_amount'] as String,
        currency,
        decimals: decimals,
      ),
      saved: Money.fromApi(
        json['current_amount'] as String,
        currency,
        decimals: decimals,
      ),
      progressPercent: json['progress_percent'] as int? ?? 0,
      targetDate: date == null ? null : DateTime.parse(date),
      priority: json['priority'] as int? ?? defaultGoalPriority,
      status: GoalStatus.fromApi(json['status'] as String? ?? 'active'),
      estimatedCompletion: estimated == null ? null : DateTime.parse(estimated),
      suggestedContribution: suggested == null
          ? null
          : Money.fromApi(suggested, currency, decimals: decimals),
      periodType: WhatIfPeriod.fromApi(
        json['period_type'] as String? ?? WhatIfPeriod.monthly.api,
      ),
    );
  }

  final String id;
  final String name;
  final Money target;
  final Money saved;

  /// 0 to 100, rounded down by the API.
  final int progressPercent;
  final DateTime? targetDate;
  final int priority;
  final GoalStatus status;

  /// Goal Forecast: when it is reached at the pace of its contributions,
  /// as the API estimates it (spec 005, RF-4). Null without contributions
  /// or when the goal is no longer active (RF-6).
  final DateTime? estimatedCompletion;

  /// How much to contribute each savings period to reach [targetDate], as
  /// the API works it out (spec 005, RF-23). Null without a date, when the
  /// date passed or when the goal is no longer active.
  final Money? suggestedContribution;

  /// The user's savings period: the one [suggestedContribution] is for.
  final WhatIfPeriod periodType;

  /// RF-7: the target date passed and the goal is not reached yet.
  bool isLate(DateTime today) =>
      status != GoalStatus.achieved &&
      targetDate != null &&
      targetDate!.isBefore(DateUtils.dateOnly(today));

  String get currency => target.currency;
}

/// What `POST /v1/goals` and `PATCH /v1/goals/{id}` receive. The currency
/// is chosen once: the contributions are in it.
@immutable
class GoalDraft {
  const GoalDraft({
    required this.name,
    required this.target,
    this.targetDate,
    this.priority = defaultGoalPriority,
  });

  final String name;
  final Money target;
  final DateTime? targetDate;
  final int priority;

  Map<String, dynamic> toJson({bool withCurrency = true}) => {
    'name': name,
    'target_amount': target.toApi(),
    if (withCurrency) 'currency': target.currency,
    'target_date': ?targetDate?.toIso8601String().substring(0, 10),
    'priority': priority,
  };
}

/// The target typed in the form: positive and with the currency's
/// decimals; null when it is not.
Decimal? parseGoalTarget(String text, {required int decimals}) {
  final value = MoneyFormat.parse(text, decimals: decimals);
  if (value == null || value <= Decimal.zero) return null;
  final scaled = value.shift(decimals);
  return scaled == scaled.truncate() ? value : null;
}
