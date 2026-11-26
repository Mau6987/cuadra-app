import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';

part 'onboarding_models.freezed.dart';
part 'onboarding_models.g.dart';

/// A country of the catalog with its local currency (`GET /v1/countries`).
/// The onboarding suggests that currency and that country's banks.
@freezed
abstract class Country with _$Country {
  const factory Country({
    required String code,
    required String name,
    String? currency,
  }) = _Country;

  factory Country.fromJson(Map<String, dynamic> json) =>
      _$CountryFromJson(json);
}

/// A bank or wallet that issues cards (`GET /v1/institutions`).
@freezed
abstract class Institution with _$Institution {
  const factory Institution({
    required String code,
    required String name,
    required String shortName,
    required String kind,
  }) = _Institution;

  factory Institution.fromJson(Map<String, dynamic> json) =>
      _$InstitutionFromJson(json);
}

/// A currency of the picker (`GET /v1/currencies`; spec 002, RF-2).
@freezed
abstract class CurrencyOption with _$CurrencyOption {
  const factory CurrencyOption({
    required String code,
    required String name,
    required String symbol,
    required int decimals,
    @Default(true) bool isActive,
    @Default(false) bool isMine,
    @Default(false) bool isMainCurrency,
  }) = _CurrencyOption;

  factory CurrencyOption.fromJson(Map<String, dynamic> json) =>
      _$CurrencyOptionFromJson(json);
}

/// Initial categories the onboarding uses, by `template_key` (spec 007).
/// Matching by key and not by name: the user can rename them.
abstract final class CategoryKeys {
  static const salary = 'salary';
  static const freelance = 'freelance';
  static const familySupport = 'family_support';
  static const otherIncome = 'other_income';
  static const housing = 'housing';
  static const utilities = 'utilities';
  static const transport = 'transport';
  static const otherExpense = 'other_expense';
}

/// One of the user's categories (`GET /v1/categories`; spec 007, RF-6).
@freezed
abstract class Category with _$Category {
  const factory Category({
    required String id,
    required String name,
    required String type,
    required String icon,
    required String color,
    String? moneyFlowGroup,
    String? templateKey,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

/// How far the onboarding got (`GET /v1/onboarding`; spec 007, RF-10).
@freezed
abstract class OnboardingStatus with _$OnboardingStatus {
  const factory OnboardingStatus({
    required bool completed,
    String? mainCurrency,
    @Default(0) int accounts,
    @Default(0) int incomeRules,
    @Default(0) int expenseRules,
  }) = _OnboardingStatus;

  factory OnboardingStatus.fromJson(Map<String, dynamic> json) =>
      _$OnboardingStatusFromJson(json);
}

/// "Your MoneyMap is ready" (`POST /v1/onboarding/complete`; spec 007, RF-7):
/// everything in the main currency, as the API calculated it.
class OnboardingSummary {
  const OnboardingSummary({
    required this.income,
    required this.committed,
    required this.balance,
    required this.safeToSpend,
  });

  factory OnboardingSummary.fromJson(
    Map<String, dynamic> json, {
    required int decimals,
  }) {
    final currency = json['currency'] as String;
    Money money(String key) =>
        Money.fromApi(json[key] as String, currency, decimals: decimals);
    return OnboardingSummary(
      income: money('income'),
      committed: money('committed'),
      balance: money('balance'),
      safeToSpend: money('safe_to_spend'),
    );
  }

  final Money income;
  final Money committed;
  final Money balance;
  final Money safeToSpend;
}

/// A cash or card account to create (`POST /v1/accounts`).
class NewAccount {
  const NewAccount.cash({required this.name, required this.openingBalance})
    : type = 'cash',
      institutionCode = null,
      last4 = null;

  const NewAccount.card({
    required this.name,
    required this.openingBalance,
    this.institutionCode,
    this.last4,
  }) : type = 'card';

  final String name;
  final String type;
  final Money openingBalance;
  final String? institutionCode;
  final String? last4;

  Map<String, dynamic> toJson() => {
    'name': name,
    'type': type,
    'currency': openingBalance.currency,
    'opening_balance': openingBalance.toApi(),
    'institution_code': ?institutionCode,
    'last4': ?last4,
  };
}

/// An income or expense that repeats, on the default account. Every month
/// unless [frequency] says otherwise; first due on [startDate] (BUG-032),
/// or today.
class NewRecurringRule {
  const NewRecurringRule({
    required this.categoryId,
    required this.amount,
    required this.description,
    this.frequency = RecurringFrequency.monthly,
    this.startDate,
  });

  final String categoryId;
  final Money amount;
  final String description;
  final RecurringFrequency frequency;
  final DateTime? startDate;

  Map<String, dynamic> toJson() => {
    'category_id': categoryId,
    'amount': amount.toApi(),
    'description': description,
    'frequency': frequency.name,
    'start_date': ?startDate?.toIso8601String().substring(0, 10),
  };
}

/// How often the user plans ("¿Cada cuánto planificas?"): the financial
/// period of `finance.user_settings` (spec 003, RF-7). The API does not take
/// it yet (`PUT /v1/me/settings` only has `main_currency`), so it stays in
/// the app; spec 003 sends it as `weekly`, `semi_monthly` or `monthly`.
enum PeriodType { weekly, semiMonthly, monthly }
