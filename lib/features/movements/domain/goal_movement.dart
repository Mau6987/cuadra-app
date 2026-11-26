import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

/// REQ-056: one item of `GET /v1/goals/movements`. A contribution left
/// [accountId] for the goal; a withdrawal came back to it. [amount] is
/// always positive, in the goal's currency.
@immutable
class GoalMovement {
  const GoalMovement({
    required this.id,
    required this.isContribution,
    required this.goalName,
    required this.amount,
    required this.occurredOn,
    this.accountId,
  });

  factory GoalMovement.fromJson(
    Map<String, dynamic> json, {
    int decimals = 2,
  }) => GoalMovement(
    id: json['id'] as String,
    isContribution: json['kind'] == 'contribution',
    goalName: json['goal_name'] as String,
    accountId: json['account_id'] as String?,
    amount: Money.fromApi(
      json['amount'] as String,
      json['currency'] as String,
      decimals: decimals,
    ),
    occurredOn: DateTime.parse(json['occurred_on'] as String),
  );

  final String id;
  final bool isContribution;
  final String goalName;

  /// Null in the contributions from before they left an account.
  final String? accountId;
  final Money amount;

  /// The calendar day, with no time.
  final DateTime occurredOn;
}

@immutable
class GoalMovementsPage {
  const GoalMovementsPage({required this.items, this.nextCursor});

  final List<GoalMovement> items;
  final String? nextCursor;
}
