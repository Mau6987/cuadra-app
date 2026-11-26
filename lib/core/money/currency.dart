import 'package:flutter/foundation.dart' show immutable;

/// A currency of the catalog as `GET /v1/currencies` returns it: Mis monedas
/// first, then the other active ones (spec 002, RF-2).
@immutable
class CurrencyInfo {
  const CurrencyInfo({
    required this.code,
    required this.name,
    required this.symbol,
    required this.decimals,
    this.isMine = false,
    this.isMain = false,
    this.isActive = true,
  });

  factory CurrencyInfo.fromJson(Map<String, dynamic> json) => CurrencyInfo(
    code: json['code'] as String,
    name: json['name'] as String? ?? '',
    symbol: json['symbol'] as String? ?? json['code'] as String,
    decimals: json['decimals'] as int? ?? 2,
    isMine: json['is_mine'] as bool? ?? false,
    isMain: json['is_main_currency'] as bool? ?? false,
    isActive: json['is_active'] as bool? ?? true,
  );

  final String code;
  final String name;
  final String symbol;
  final int decimals;
  final bool isMine;
  final bool isMain;
  final bool isActive;

  @override
  bool operator ==(Object other) =>
      other is CurrencyInfo &&
      other.code == code &&
      other.name == name &&
      other.symbol == symbol &&
      other.decimals == decimals &&
      other.isMine == isMine &&
      other.isMain == isMain &&
      other.isActive == isActive;

  @override
  int get hashCode =>
      Object.hash(code, name, symbol, decimals, isMine, isMain, isActive);
}

/// The catalog with what the screens ask of it: the label before each
/// amount and the decimals of each currency.
@immutable
class CurrencyCatalog {
  CurrencyCatalog(List<CurrencyInfo> currencies)
    : currencies = List.unmodifiable(currencies),
      _byCode = {for (final c in currencies) c.code: c};

  final List<CurrencyInfo> currencies;
  final Map<String, CurrencyInfo> _byCode;

  CurrencyInfo? operator [](String code) => _byCode[code];

  /// The main currency, or the first one when none is marked.
  CurrencyInfo? get main =>
      currencies.where((c) => c.isMain).firstOrNull ?? currencies.firstOrNull;

  int decimalsOf(String code) => _byCode[code]?.decimals ?? 2;

  /// Only Mis monedas (with the main one): what a goal or a budget may be
  /// in. A currency the user did not add is not offered.
  CurrencyCatalog get mine => CurrencyCatalog([
    for (final c in currencies)
      if (c.isMine || c.isMain) c,
  ]);

  /// What goes before an amount (spec 002, RF-10): the symbol, or the code
  /// when another of the user's currencies shares that symbol ($ of USD and
  /// of ARS).
  String labelOf(String code) {
    final currency = _byCode[code];
    if (currency == null) return code;
    final shared = currencies
        .where(
          (c) => (c.isMine || c.code == code) && c.symbol == currency.symbol,
        )
        .length;
    return shared > 1 ? code : currency.symbol;
  }

  /// The order of the currency picker (RF-2): the main one, Mis monedas,
  /// and then the rest of the active catalog. Inactive ones are left out.
  List<CurrencyInfo> get pickerOrder {
    final active = currencies.where((c) => c.isActive);
    return [
      ...active.where((c) => c.isMain),
      ...active.where((c) => c.isMine && !c.isMain),
      ...active.where((c) => !c.isMine && !c.isMain),
    ];
  }
}
