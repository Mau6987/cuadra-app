import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

/// What the API answers for a purchase (PRD §6.13). The app only shows it:
/// the rules live in the API (spec 005, RF-11 to RF-13).
enum AffordabilityVerdict {
  /// It fits in what is available (RF-12).
  affordable,

  /// It does not fit: how much is missing and, when possible, when it could
  /// be bought (RF-13 and RF-14).
  notYet;

  static AffordabilityVerdict fromApi(String value) => switch (value) {
    'affordable' => affordable,
    _ => notYet,
  };
}

/// How much of a goal's contributions the purchase would take if it were paid
/// with them, and how many months its estimated date moves (null when the goal
/// has no pace). It is information, not a way to pay (RF-13).
@immutable
class GoalImpact {
  const GoalImpact({
    required this.goalId,
    required this.name,
    required this.amount,
    required this.delayMonths,
  });

  final String goalId;
  final String name;
  final Money amount;
  final int? delayMonths;
}

/// A point of the savings projection: the balance at [on] (RF-14).
@immutable
class AffordabilityProjectionPoint {
  const AffordabilityProjectionPoint({required this.on, required this.balance});

  final DateTime on;
  final Money balance;
}

/// How the Safe to Spend is made (spec 003, RF-1): the numbers behind the
/// available amount, so the card can show the whole sum.
@immutable
class AffordabilityBreakdown {
  const AffordabilityBreakdown({
    required this.currentBalance,
    required this.pendingRecurring,
    required this.plannedSavings,
    required this.goalContributions,
  });

  final Money currentBalance;
  final Money pendingRecurring;
  final Money plannedSavings;
  final Money goalContributions;
}

/// The result of `POST /v1/affordability-checks`, all in the purchase's
/// currency (RF-16). Nothing is saved (RF-15).
@immutable
class AffordabilityResult {
  const AffordabilityResult({
    required this.verdict,
    required this.amount,
    required this.safeToSpend,
    required this.breakdown,
    required this.incomeInPeriod,
    required this.remainingVariableSpending,
    required this.available,
    required this.availableAfter,
    required this.goalImpacts,
    required this.estimatedOn,
    required this.projection,
    required this.periodStartsOn,
    required this.periodEndsOn,
    required this.monthlyIncome,
    required this.monthlyExpenses,
    required this.monthlyGoals,
    required this.monthlyPlannedSavings,
    required this.monthlySurplus,
    required this.limitedHistory,
  });

  factory AffordabilityResult.fromJson(
    Map<String, dynamic> json, {
    required int decimals,
  }) {
    final currency = json['currency'] as String;
    Money money(Object? value) =>
        Money.fromApi(value! as String, currency, decimals: decimals);
    final assumptions = json['assumptions'] as Map<String, dynamic>;
    final breakdown = json['breakdown'] as Map<String, dynamic>;
    final estimatedOn = json['estimated_on'] as String?;
    return AffordabilityResult(
      verdict: AffordabilityVerdict.fromApi(json['verdict'] as String),
      amount: money(json['amount']),
      safeToSpend: money(json['safe_to_spend']),
      breakdown: AffordabilityBreakdown(
        currentBalance: money(breakdown['current_balance']),
        pendingRecurring: money(breakdown['pending_recurring']),
        plannedSavings: money(breakdown['planned_savings']),
        goalContributions: money(breakdown['goal_contributions']),
      ),
      incomeInPeriod: money(json['income_in_period']),
      remainingVariableSpending: money(json['remaining_variable_spending']),
      available: money(json['available']),
      availableAfter: money(json['available_after']),
      goalImpacts: [
        for (final row
            in (json['goal_impacts'] as List).cast<Map<String, dynamic>>())
          GoalImpact(
            goalId: row['goal_id'] as String,
            name: row['name'] as String,
            amount: money(row['amount']),
            delayMonths: row['delay_months'] as int?,
          ),
      ],
      estimatedOn: estimatedOn == null ? null : DateTime.parse(estimatedOn),
      projection: [
        for (final row
            in (json['projection'] as List? ?? const [])
                .cast<Map<String, dynamic>>())
          AffordabilityProjectionPoint(
            on: DateTime.parse(row['on'] as String),
            balance: money(row['balance']),
          ),
      ],
      periodStartsOn: DateTime.parse(assumptions['period_starts_on'] as String),
      periodEndsOn: DateTime.parse(assumptions['period_ends_on'] as String),
      monthlyIncome: money(assumptions['monthly_income']),
      monthlyExpenses: money(assumptions['monthly_expenses']),
      monthlyGoals: money(assumptions['monthly_goals']),
      monthlyPlannedSavings: money(assumptions['monthly_planned_savings']),
      monthlySurplus: money(assumptions['monthly_surplus']),
      limitedHistory: assumptions['limited_history'] as bool? ?? false,
    );
  }

  final AffordabilityVerdict verdict;
  final Money amount;

  /// The Safe to Spend of the period, before adding what is still to come.
  final Money safeToSpend;

  /// The numbers behind [safeToSpend].
  final AffordabilityBreakdown breakdown;

  /// Recurring income still to arrive until the end of the period.
  final Money incomeInPeriod;

  /// Variable spending still to be spent until the end of the period.
  final Money remainingVariableSpending;

  /// What is really available for the purchase: [safeToSpend] plus
  /// [incomeInPeriod], minus [remainingVariableSpending].
  final Money available;

  /// After the purchase; negative when it does not fit.
  final Money availableAfter;

  /// Information only: where the missing amount would come from if the
  /// purchase were paid with the goals' contributions (RF-13).
  final List<GoalImpact> goalImpacts;

  /// Only with [AffordabilityVerdict.notYet] and a positive monthly surplus.
  final DateTime? estimatedOn;

  /// The balance from today to [estimatedOn], for the curve. Empty when it
  /// fits or when there is no date.
  final List<AffordabilityProjectionPoint> projection;

  // The assumptions shown next to the result (RF-15).
  final DateTime periodStartsOn;
  final DateTime periodEndsOn;
  final Money monthlyIncome;
  final Money monthlyExpenses;
  final Money monthlyGoals;
  final Money monthlyPlannedSavings;
  final Money monthlySurplus;
  final bool limitedHistory;
}
