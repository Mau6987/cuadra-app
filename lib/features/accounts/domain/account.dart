import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

/// Only two kinds of account exist (constitution §2).
enum AccountType {
  cash,
  card;

  static AccountType fromApi(String value) =>
      value == 'card' ? AccountType.card : AccountType.cash;
}

/// One row of `GET /v1/accounts`. The balance is the one the database
/// keeps: the app never computes it.
@immutable
class Account {
  const Account({
    required this.id,
    required this.name,
    required this.type,
    required this.balance,
    this.isDefault = false,
    this.institutionCode,
    this.last4,
  });

  factory Account.fromJson(Map<String, dynamic> json, {int decimals = 2}) =>
      Account(
        id: json['id'] as String,
        name: json['name'] as String,
        type: AccountType.fromApi(json['type'] as String),
        balance: Money.fromApi(
          json['current_balance'] as String,
          json['currency'] as String,
          decimals: decimals,
        ),
        isDefault: json['is_default'] as bool? ?? false,
        institutionCode: json['institution_code'] as String?,
        last4: json['last4'] as String?,
      );

  final String id;
  final String name;
  final AccountType type;
  final Money balance;
  final bool isDefault;
  final String? institutionCode;
  final String? last4;

  String get currency => balance.currency;
}

/// What `POST /v1/accounts` receives. The currency is chosen once, here.
@immutable
class AccountDraft {
  const AccountDraft({
    required this.name,
    required this.type,
    required this.openingBalance,
    this.institutionCode,
    this.last4,
  });

  final String name;
  final AccountType type;
  final Money openingBalance;
  final String? institutionCode;
  final String? last4;

  Map<String, dynamic> toJson() => {
    'name': name,
    'type': type.name,
    'currency': openingBalance.currency,
    'opening_balance': openingBalance.toApi(),
    if (type == AccountType.card && institutionCode != null)
      'institution_code': institutionCode,
    if (type == AccountType.card && last4 != null) 'last4': last4,
  };
}

/// A bank or wallet of `GET /v1/institutions`.
@immutable
class Institution {
  const Institution({
    required this.code,
    required this.name,
    required this.shortName,
  });

  factory Institution.fromJson(Map<String, dynamic> json) => Institution(
    code: json['code'] as String,
    name: json['name'] as String,
    shortName: json['short_name'] as String? ?? json['name'] as String,
  );

  final String code;
  final String name;
  final String shortName;
}
