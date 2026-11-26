import 'package:flutter/foundation.dart' show immutable;

/// Whether a category is for money that comes in or goes out.
enum CategoryType {
  expense,
  income;

  static CategoryType fromApi(String value) =>
      value == 'income' ? CategoryType.income : CategoryType.expense;
}

/// One of the user's categories (`GET /v1/categories`; spec 007, RF-14),
/// with its icon and color.
@immutable
class TransactionCategory {
  const TransactionCategory({
    required this.id,
    required this.name,
    required this.type,
    required this.icon,
    required this.color,
    this.moneyFlowGroup,
  });

  factory TransactionCategory.fromJson(Map<String, dynamic> json) =>
      TransactionCategory(
        id: json['id'] as String,
        name: json['name'] as String,
        type: CategoryType.fromApi(json['type'] as String),
        icon: json['icon'] as String? ?? '',
        color: json['color'] as String? ?? '',
        moneyFlowGroup: json['money_flow_group'] as String?,
      );

  final String id;
  final String name;
  final CategoryType type;
  final String icon;

  /// `#RRGGBB`.
  final String color;

  /// `needs` or `lifestyle` for an expense; null for an income.
  final String? moneyFlowGroup;
}

/// What "Nueva categoría" or its edit sends (spec 007, RF-16). An expense
/// goes in Necesidades or Estilo de vida; an income has no group (RF-13).
@immutable
class CategoryDraft {
  const CategoryDraft({
    required this.name,
    required this.type,
    required this.icon,
    required this.color,
    this.moneyFlowGroup,
  });

  final String name;
  final CategoryType type;
  final String icon;
  final String color;
  final String? moneyFlowGroup;

  Map<String, Object?> toJson() => {
    'name': name.trim(),
    'type': type.name,
    'money_flow_group': type == CategoryType.expense
        ? moneyFlowGroup ?? 'needs'
        : null,
    'icon': icon,
    'color': color,
  };

  TransactionCategory toCategory(String id) => TransactionCategory(
    id: id,
    name: name.trim(),
    type: type,
    icon: icon,
    color: color,
    moneyFlowGroup: type == CategoryType.expense
        ? moneyFlowGroup ?? 'needs'
        : null,
  );
}
