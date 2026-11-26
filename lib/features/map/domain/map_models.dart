import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

/// A currency the Map shows: one with accounts (`GET /v1/balances`), with
/// what `GET /v1/currencies` says about it.
@immutable
class MapCurrency {
  const MapCurrency({
    required this.code,
    required this.label,
    required this.decimals,
    required this.isMain,
    this.name = '',
  });

  final String code;

  /// The catalog's name ("Dólar estadounidense").
  final String name;

  /// What goes before each amount: the symbol, or the code when another of
  /// the user's currencies shares that symbol (`$` of USD and of ARS).
  final String label;
  final int decimals;
  final bool isMain;

  @override
  bool operator ==(Object other) =>
      other is MapCurrency &&
      other.code == code &&
      other.name == name &&
      other.label == label &&
      other.decimals == decimals &&
      other.isMain == isMain;

  @override
  int get hashCode => Object.hash(code, name, label, decimals, isMain);
}

/// A currency of the catalog as `GET /v1/currencies` returns it.
@immutable
class CatalogCurrency {
  const CatalogCurrency({
    required this.code,
    required this.symbol,
    required this.decimals,
    this.name = '',
    this.isMine = false,
  });

  factory CatalogCurrency.fromJson(Map<String, dynamic> json) =>
      CatalogCurrency(
        code: json['code'] as String,
        symbol: json['symbol'] as String,
        decimals: json['decimals'] as int,
        name: json['name'] as String? ?? '',
        isMine: json['is_mine'] as bool? ?? false,
      );

  final String code;
  final String symbol;
  final int decimals;
  final String name;
  final bool isMine;
}

/// One row of `GET /v1/balances`: the total of one currency's accounts.
@immutable
class CurrencyBalance {
  const CurrencyBalance({
    required this.currency,
    required this.isMainCurrency,
    required this.accounts,
  });

  factory CurrencyBalance.fromJson(Map<String, dynamic> json) =>
      CurrencyBalance(
        currency: json['currency'] as String,
        isMainCurrency: json['is_main_currency'] as bool? ?? false,
        accounts: json['accounts'] as int? ?? 0,
      );

  final String currency;
  final bool isMainCurrency;
  final int accounts;
}

/// The Map's currencies, the main one first (spec 004, RF-3): the ones with
/// accounts, labeled with their symbol unless two of the user's currencies
/// share it (RF-12).
List<MapCurrency> mapCurrencies(
  List<CurrencyBalance> balances,
  List<CatalogCurrency> catalog,
) {
  final byCode = {for (final c in catalog) c.code: c};
  final mine = catalog.where((c) => c.isMine).map((c) => c.code).toSet()
    ..addAll(balances.map((b) => b.currency));
  final symbolCount = <String, int>{};
  for (final code in mine) {
    final symbol = byCode[code]?.symbol;
    if (symbol != null) symbolCount[symbol] = (symbolCount[symbol] ?? 0) + 1;
  }
  final rows = [...balances]
    ..sort((a, b) {
      if (a.isMainCurrency == b.isMainCurrency) return 0;
      return a.isMainCurrency ? -1 : 1;
    });
  return [
    for (final row in rows)
      if (row.accounts > 0)
        MapCurrency(
          code: row.currency,
          label: switch (byCode[row.currency]) {
            final CatalogCurrency c when (symbolCount[c.symbol] ?? 0) < 2 =>
              c.symbol,
            _ => row.currency,
          },
          decimals: byCode[row.currency]?.decimals ?? 2,
          isMain: row.isMainCurrency,
          name: byCode[row.currency]?.name ?? '',
        ),
  ];
}

/// `GET /v1/safe-to-spend?currency=XXX` (backend spec 003, RF-1): how much
/// is free in the current period and the four concepts it comes from.
@immutable
class SafeToSpend {
  const SafeToSpend({
    required this.periodStartsOn,
    required this.periodEndsOn,
    required this.amount,
    required this.currentBalance,
    required this.pendingRecurring,
    required this.plannedSavings,
    required this.goalContributions,
    this.plannedSavingsDefined = true,
  });

  factory SafeToSpend.fromJson(
    Map<String, dynamic> json, {
    required int decimals,
  }) {
    final currency = json['currency'] as String;
    Money money(String key) => Money.fromApi(
      json[key] as String? ?? '0',
      currency,
      decimals: decimals,
    );
    return SafeToSpend(
      periodStartsOn: DateTime.parse(json['period_starts_on'] as String),
      periodEndsOn: DateTime.parse(json['period_ends_on'] as String),
      amount: money('safe_to_spend'),
      currentBalance: money('current_balance'),
      pendingRecurring: money('pending_recurring'),
      // `null` while the user never set it: it counts as zero (RF-4).
      plannedSavings: money('planned_savings'),
      goalContributions: money('goal_contributions'),
      plannedSavingsDefined: json['planned_savings'] != null,
    );
  }

  final DateTime periodStartsOn;
  final DateTime periodEndsOn;
  final Money amount;
  final Money currentBalance;
  final Money pendingRecurring;
  final Money plannedSavings;
  final Money goalContributions;

  /// Whether the user ever set the planned savings. A zero set on purpose is
  /// not offered again (spec 003, RF-4).
  final bool plannedSavingsDefined;

  /// Days left in the period after [today], by calendar date (the period's
  /// last day counts as left until it ends).
  int daysLeft(DateTime today) {
    final day = DateTime(today.year, today.month, today.day);
    final end = DateTime(
      periodEndsOn.year,
      periodEndsOn.month,
      periodEndsOn.day,
    );
    final days = end.difference(day).inDays;
    return days < 0 ? 0 : days;
  }

  /// From 0 to 1, how much of the period went by on [today] (the mark on
  /// the budgets' bars).
  double periodElapsed(DateTime today) {
    final day = DateTime(today.year, today.month, today.day);
    final total = periodEndsOn.difference(periodStartsOn).inDays + 1;
    final gone = day.difference(periodStartsOn).inDays + 1;
    return total <= 0 ? 0 : (gone / total).clamp(0.0, 1.0);
  }

  /// The obligations of the period are larger than the balance (spec 003,
  /// RF-9): shown negative, never rounded to zero.
  bool get isNegative => amount.isNegative;

  /// From 0 to 1, how much of the balance is still free. Only for the ring;
  /// every amount on screen is the API's.
  double get freeShare {
    final balance = currentBalance.amount;
    if (balance <= Decimal.zero || amount.amount <= Decimal.zero) return 0;
    return (amount.amount / balance).toDouble().clamp(0.0, 1.0);
  }
}

/// `GET /v1/reports/position?currency=XXX` (backend spec 004, RF-1): the
/// month in one currency.
@immutable
class FinancialPosition {
  const FinancialPosition({
    required this.balance,
    required this.income,
    required this.expenses,
    required this.saved,
  });

  factory FinancialPosition.fromJson(
    Map<String, dynamic> json, {
    required int decimals,
  }) {
    final currency = json['currency'] as String;
    Money money(String key) => Money.fromApi(
      json[key] as String? ?? '0',
      currency,
      decimals: decimals,
    );
    return FinancialPosition(
      balance: money('balance'),
      income: money('income'),
      expenses: money('expenses'),
      saved: money('saved'),
    );
  }

  final Money balance;
  final Money income;
  final Money expenses;
  final Money saved;

  /// The month has no movements yet (spec 004, RF-5).
  bool get hasNoMovements =>
      income.amount == Decimal.zero &&
      expenses.amount == Decimal.zero &&
      saved.amount == Decimal.zero;

  /// Nothing to show yet: no movements and no money in the accounts. A new
  /// user with opening balances has no movements but does have money: the
  /// Map shows what is available, not the empty card (BUG-038).
  bool get isEmpty => hasNoMovements && balance.amount == Decimal.zero;
}

/// What the Map shows for one currency: its Safe to Spend and its month.
@immutable
class MapOverview {
  const MapOverview({
    required this.currency,
    required this.safeToSpend,
    required this.position,
  });

  final MapCurrency currency;
  final SafeToSpend safeToSpend;
  final FinancialPosition position;

  /// The ring around the total (pedido de QA, 2026-10-30), from 0 to 1:
  /// red, the fixed payments still to pay over the total; green, the rest
  /// of what the user has. The red is never thinner than [minShare] while
  /// something is due, so it is always seen; with nothing in the accounts it
  /// is the whole ring. Only for the drawing: the amounts are the API's.
  ({double payables, double have}) get ringParts => ringShares(
    safeToSpend.currentBalance.amount,
    safeToSpend.pendingRecurring.amount,
  );

  static const double minShare = ringMinShare;
}

/// Who is signed in (`GET /v1/me`), for the Map's avatar.
@immutable
class MapProfile {
  const MapProfile({required this.firstName, required this.lastName});

  factory MapProfile.fromJson(Map<String, dynamic> json) => MapProfile(
    firstName: json['first_name'] as String? ?? '',
    lastName: json['last_name'] as String? ?? '',
  );

  final String firstName;
  final String lastName;

  /// "AL" for Ana López, as the mockup's avatar.
  String get initials {
    String first(String text) {
      final trimmed = text.trim();
      return trimmed.isEmpty
          ? ''
          : String.fromCharCode(trimmed.runes.first).toUpperCase();
    }

    return '${first(firstName)}${first(lastName)}';
  }
}

/// One account of `GET /v1/accounts`, for "Mis cuentas" in the empty Map.
@immutable
class MapAccount {
  const MapAccount({
    required this.id,
    required this.name,
    required this.isCard,
    required this.balance,
    this.isDefault = false,
    this.last4,
    this.institutionShortName,
  });

  factory MapAccount.fromJson(
    Map<String, dynamic> json, {
    required int decimals,
  }) => MapAccount(
    id: json['id'] as String,
    name: json['name'] as String,
    isCard: json['type'] == 'card',
    balance: Money.fromApi(
      json['current_balance'] as String,
      json['currency'] as String,
      decimals: decimals,
    ),
    isDefault: json['is_default'] as bool? ?? false,
    last4: json['last4'] as String?,
    institutionShortName: json['institution_short_name'] as String?,
  );

  final String id;
  final String name;
  final bool isCard;

  /// The balance the database keeps; the app never computes it.
  final Money balance;

  /// The account movements go to by default (the first one created).
  final bool isDefault;
  final String? last4;

  /// "BNB", for the card's tile.
  final String? institutionShortName;

  /// What a card's tile shows: the bank's short name, or the first letters
  /// of the account's name.
  String get badge {
    final short = institutionShortName;
    if (short != null && short.isNotEmpty) return short;
    final letters = name.replaceAll(RegExp('[^A-Za-zÁÉÍÓÚÑáéíóúñ]'), '');
    return (letters.length <= 3 ? letters : letters.substring(0, 3))
        .toUpperCase();
  }
}

/// What the user already set up (`GET /v1/onboarding`), for "Completa tu
/// mapa" in the empty Map.
@immutable
class MapSetup {
  const MapSetup({required this.incomeRules, required this.expenseRules});

  factory MapSetup.fromJson(Map<String, dynamic> json) => MapSetup(
    incomeRules: json['income_rules'] as int? ?? 0,
    expenseRules: json['expense_rules'] as int? ?? 0,
  );

  final int incomeRules;
  final int expenseRules;

  bool get hasIncome => incomeRules > 0;
  bool get hasFixedExpenses => expenseRules > 0;
}

/// `GET /v1/reports/money-flow?currency=XXX` (backend spec 004, RF-6): the
/// month's income and its four groups, which add up to it (RF-7).
@immutable
class MoneyFlowSummary {
  const MoneyFlowSummary({
    required this.income,
    required this.needs,
    required this.lifestyle,
    required this.goals,
    required this.available,
  });

  factory MoneyFlowSummary.fromJson(
    Map<String, dynamic> json, {
    required int decimals,
  }) {
    final currency = json['currency'] as String;
    Money money(String key) => Money.fromApi(
      json[key] as String? ?? '0',
      currency,
      decimals: decimals,
    );
    return MoneyFlowSummary(
      income: money('income'),
      needs: money('needs'),
      lifestyle: money('lifestyle'),
      goals: money('goals'),
      available: money('available'),
    );
  }

  final Money income;
  final Money needs;
  final Money lifestyle;
  final Money goals;

  /// Negative when the month spent more than came in.
  final Money available;

  /// From 0 to 1, a group over the income, for its bar.
  double shareOf(Money group) {
    final income = this.income.amount;
    if (income <= Decimal.zero || group.amount <= Decimal.zero) return 0;
    return (group.amount / income).toDouble().clamp(0.0, 1.0);
  }
}

/// The smallest red slice of the Safe to Spend ring, so a small bill is seen.
const ringMinShare = 0.06;

/// The two slices of the Safe to Spend ring, from 0 to 1: what is still to
/// pay ([due], red) and what the user has (green) out of [total]. Ratios for
/// the drawing only; the amounts are the API's. The Map and the end of the
/// onboarding draw the same ring with it (BUG-048).
({double payables, double have}) ringShares(Decimal total, Decimal due) {
  final payables = due <= Decimal.zero
      ? 0.0
      : total <= Decimal.zero
      ? 1.0
      : (due / total).toDouble().clamp(ringMinShare, 1.0);
  final have = total <= Decimal.zero ? 0.0 : 1.0 - payables;
  return (payables: payables, have: have);
}
