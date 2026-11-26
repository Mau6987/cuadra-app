import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

/// The decimals an amount comes with ("29.00" → 2, "990" → 0).
int _decimalsOf(String amount) {
  final dot = amount.indexOf('.');
  return dot < 0 ? 0 : amount.length - dot - 1;
}

Money _money(String amount, String currency) =>
    Money.fromApi(amount, currency, decimals: _decimalsOf(amount));

/// One limit or switch of a plan (`features` of `GET /v1/plans`). Its
/// name is the API's `description`: the plans are data, never in the app.
@immutable
class PlanFeature {
  const PlanFeature({
    required this.key,
    required this.description,
    required this.enabled,
    required this.limit,
    required this.period,
    this.used,
  });

  factory PlanFeature.fromJson(Map<String, dynamic> json) => PlanFeature(
    key: json['key'] as String,
    description: json['description'] as String? ?? json['key'] as String,
    enabled: json['enabled'] as bool? ?? false,
    limit: json['limit'] as int?,
    period: json['period'] as String?,
    used: json['used'] as int?,
  );

  final String key;
  final String description;
  final bool enabled;

  /// Null: unlimited.
  final int? limit;

  /// `total` (how many at once), `month` (uses a month) or null (yes or no).
  final String? period;

  /// How much of it is used, only in `GET /v1/me/plan`.
  final int? used;

  bool get isSwitch => period == null;

  /// Reached its limit: nothing more of it until the plan grows (MM-187).
  bool get isFull => limit != null && used != null && used! >= limit!;

  /// Turned off in the plan (a yes-or-no feature like the Money Story).
  bool get isOff => !enabled;
}

/// The price of a plan in one currency.
@immutable
class PlanPrice {
  const PlanPrice({
    required this.monthly,
    required this.yearly,
    required this.yearlyPerMonth,
    required this.yearlySavingPct,
    required this.purchasable,
  });

  factory PlanPrice.fromJson(Map<String, dynamic> json) {
    final currency = json['currency'] as String;
    Money? optional(String key) {
      final value = json[key] as String?;
      return value == null ? null : _money(value, currency);
    }

    final saving = json['yearly_saving_pct'] as String?;
    return PlanPrice(
      monthly: _money(json['monthly'] as String, currency),
      yearly: optional('yearly'),
      yearlyPerMonth: optional('yearly_per_month'),
      yearlySavingPct: saving == null ? null : Decimal.parse(saving),
      purchasable: json['purchasable'] as bool? ?? false,
    );
  }

  final Money monthly;

  /// Null when the plan is only sold by the month.
  final Money? yearly;
  final Money? yearlyPerMonth;
  final Decimal? yearlySavingPct;

  /// False while the price is not in the App Store or Google Play.
  final bool purchasable;
}

/// One plan of `GET /v1/plans`, from the free one (`tier` 0) up.
@immutable
class Plan {
  const Plan({
    required this.code,
    required this.name,
    required this.description,
    required this.tier,
    required this.prices,
    required this.features,
  });

  factory Plan.fromJson(Map<String, dynamic> json) => Plan(
    code: json['code'] as String,
    name: json['name'] as String,
    description: json['description'] as String?,
    tier: json['tier'] as int? ?? 0,
    prices: [
      for (final p in json['prices'] as List<dynamic>? ?? const [])
        PlanPrice.fromJson(p as Map<String, dynamic>),
    ],
    features: [
      for (final f in json['features'] as List<dynamic>? ?? const [])
        PlanFeature.fromJson(f as Map<String, dynamic>),
    ],
  );

  final String code;
  final String name;
  final String? description;
  final int tier;

  /// Empty in the free plan.
  final List<PlanPrice> prices;
  final List<PlanFeature> features;

  bool get isFree => tier == 0;

  /// The price in [currency] or, without one, the first the API gives.
  PlanPrice? priceIn(String currency) =>
      prices.where((p) => p.monthly.currency == currency).firstOrNull ??
      prices.firstOrNull;

  PlanFeature? feature(String key) =>
      features.where((f) => f.key == key).firstOrNull;
}

/// `GET /v1/me/plan`: the plan that applies today and how much is used.
@immutable
class MyPlan {
  const MyPlan({
    required this.code,
    required this.name,
    required this.tier,
    required this.status,
    required this.features,
  });

  factory MyPlan.fromJson(Map<String, dynamic> json) => MyPlan(
    code: json['code'] as String,
    name: json['name'] as String,
    tier: json['tier'] as int? ?? 0,
    status: json['status'] as String? ?? 'free',
    features: [
      for (final f in json['features'] as List<dynamic>? ?? const [])
        PlanFeature.fromJson(f as Map<String, dynamic>),
    ],
  );

  final String code;
  final String name;
  final int tier;

  /// `free`, `trialing`, `active`, `grace_period`, `on_hold` or `paused`.
  final String status;
  final List<PlanFeature> features;

  /// The limits already reached ("1 de 1 tarjetas").
  List<PlanFeature> get full => [
    for (final f in features)
      if (f.isFull) f,
  ];

  /// The feature [key] (`goals.active`, `finance.cards`…), if the plan has it.
  PlanFeature? feature(String key) =>
      features.where((f) => f.key == key).firstOrNull;
}

/// The rows of the comparison: every feature of every plan, in the order
/// the plans list them, once.
List<(String, String)> comparisonRows(List<Plan> plans) {
  final seen = <String>{};
  return [
    for (final plan in plans)
      for (final f in plan.features)
        if (seen.add(f.key)) (f.key, f.description),
  ];
}
