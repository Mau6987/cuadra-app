import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';

/// The two expense groups that open their categories (spec 004, RF-7).
enum MoneyFlowGroup {
  needs,
  lifestyle;

  String get api => name;
}

/// `GET /v1/reports/money-flow`: the five nodes of one currency and the
/// range they cover. Income = needs + lifestyle + goals + available (RF-8):
/// the API makes them add up; the app never computes a node.
@immutable
class MoneyFlowReport {
  const MoneyFlowReport({
    required this.periodStartsOn,
    required this.periodEndsOn,
    required this.nodes,
  });

  factory MoneyFlowReport.fromJson(
    Map<String, dynamic> json, {
    required int decimals,
  }) => MoneyFlowReport(
    periodStartsOn: DateTime.parse(json['period_starts_on'] as String),
    periodEndsOn: DateTime.parse(json['period_ends_on'] as String),
    nodes: MoneyFlowSummary.fromJson({
      'currency': json['currency'],
      ...json['nodes'] as Map<String, dynamic>,
    }, decimals: decimals),
  );

  final DateTime periodStartsOn;
  final DateTime periodEndsOn;
  final MoneyFlowSummary nodes;
}

/// One category of a group, from the largest; a null [name] is "Sin
/// categoría" (the movements of deleted categories).
@immutable
class MoneyFlowCategory {
  const MoneyFlowCategory({required this.amount, this.categoryId, this.name});

  factory MoneyFlowCategory.fromJson(
    Map<String, dynamic> json, {
    required String currency,
    required int decimals,
  }) => MoneyFlowCategory(
    categoryId: json['category_id'] as String?,
    name: json['name'] as String?,
    amount: Money.fromApi(
      json['amount'] as String,
      currency,
      decimals: decimals,
    ),
  );

  final String? categoryId;
  final String? name;
  final Money amount;
}
