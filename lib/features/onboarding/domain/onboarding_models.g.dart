// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Country _$CountryFromJson(Map<String, dynamic> json) => _Country(
  code: json['code'] as String,
  name: json['name'] as String,
  currency: json['currency'] as String?,
);

Map<String, dynamic> _$CountryToJson(_Country instance) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'currency': instance.currency,
};

_Institution _$InstitutionFromJson(Map<String, dynamic> json) => _Institution(
  code: json['code'] as String,
  name: json['name'] as String,
  shortName: json['short_name'] as String,
  kind: json['kind'] as String,
);

Map<String, dynamic> _$InstitutionToJson(_Institution instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'short_name': instance.shortName,
      'kind': instance.kind,
    };

_CurrencyOption _$CurrencyOptionFromJson(Map<String, dynamic> json) =>
    _CurrencyOption(
      code: json['code'] as String,
      name: json['name'] as String,
      symbol: json['symbol'] as String,
      decimals: (json['decimals'] as num).toInt(),
      isActive: json['is_active'] as bool? ?? true,
      isMine: json['is_mine'] as bool? ?? false,
      isMainCurrency: json['is_main_currency'] as bool? ?? false,
    );

Map<String, dynamic> _$CurrencyOptionToJson(_CurrencyOption instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'symbol': instance.symbol,
      'decimals': instance.decimals,
      'is_active': instance.isActive,
      'is_mine': instance.isMine,
      'is_main_currency': instance.isMainCurrency,
    };

_Category _$CategoryFromJson(Map<String, dynamic> json) => _Category(
  id: json['id'] as String,
  name: json['name'] as String,
  type: json['type'] as String,
  icon: json['icon'] as String,
  color: json['color'] as String,
  moneyFlowGroup: json['money_flow_group'] as String?,
  templateKey: json['template_key'] as String?,
);

Map<String, dynamic> _$CategoryToJson(_Category instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': instance.type,
  'icon': instance.icon,
  'color': instance.color,
  'money_flow_group': instance.moneyFlowGroup,
  'template_key': instance.templateKey,
};

_OnboardingStatus _$OnboardingStatusFromJson(Map<String, dynamic> json) =>
    _OnboardingStatus(
      completed: json['completed'] as bool,
      mainCurrency: json['main_currency'] as String?,
      accounts: (json['accounts'] as num?)?.toInt() ?? 0,
      incomeRules: (json['income_rules'] as num?)?.toInt() ?? 0,
      expenseRules: (json['expense_rules'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$OnboardingStatusToJson(_OnboardingStatus instance) =>
    <String, dynamic>{
      'completed': instance.completed,
      'main_currency': instance.mainCurrency,
      'accounts': instance.accounts,
      'income_rules': instance.incomeRules,
      'expense_rules': instance.expenseRules,
    };
