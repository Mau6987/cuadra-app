import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;

/// An exact amount in one currency (constitution §2): a [Decimal], never a
/// `double`, with the decimals that currency accepts (`minor_units`: BOB 2,
/// CLP and PYG 0).
@immutable
class Money {
  const Money(this.amount, this.currency, {this.decimals = 2});

  /// Parses an amount the API sent as text ("2500.00").
  factory Money.fromApi(String amount, String currency, {int decimals = 2}) =>
      Money(Decimal.parse(amount), currency, decimals: decimals);

  final Decimal amount;
  final String currency;
  final int decimals;

  bool get isNegative => amount < Decimal.zero;

  /// As the API expects it: text with the currency's decimals ("2500.00").
  String toApi() => amount.toStringAsFixed(decimals);

  @override
  bool operator ==(Object other) =>
      other is Money && other.amount == amount && other.currency == currency;

  @override
  int get hashCode => Object.hash(amount, currency);

  @override
  String toString() => '${toApi()} $currency';
}

/// Formats and reads amounts the es-BO way: dot for thousands, comma for
/// decimals ("2.500,50").
abstract final class MoneyFormat {
  /// "2.500,50", or "2.500" when [dropZeroDecimals] and the cents are zero
  /// (the mockup's big numbers). Negative amounts start with "−".
  static String number(Money money, {bool dropZeroDecimals = false}) {
    final fixed = money.amount.abs().toStringAsFixed(money.decimals);
    final parts = fixed.split('.');
    final integer = _group(parts.first);
    final cents = parts.length > 1 ? parts[1] : '';
    final showCents =
        cents.isNotEmpty &&
        !(dropZeroDecimals && cents.codeUnits.every((c) => c == 0x30));
    final sign = money.isNegative ? '−' : '';
    return showCents ? '$sign$integer,$cents' : '$sign$integer';
  }

  /// "Bs 2.500,50": the symbol, a space and the number.
  static String withSymbol(
    Money money,
    String symbol, {
    bool dropZeroDecimals = false,
  }) => '$symbol ${number(money, dropZeroDecimals: dropZeroDecimals)}';

  /// Reads what the user typed ("2.500,5" or "2500.5") as a [Decimal]. A
  /// single dot followed by up to [decimals] digits counts as the decimal
  /// point; otherwise dots group thousands. Null when it is not a number.
  static Decimal? parse(String text, {int decimals = 2}) {
    var cleaned = text.replaceAll(RegExp(r'\s'), '');
    if (cleaned.isEmpty) return null;
    if (!cleaned.contains(',')) {
      final dots = '.'.allMatches(cleaned).length;
      final lastDot = cleaned.lastIndexOf('.');
      final tail = cleaned.length - lastDot - 1;
      if (dots == 1 && decimals > 0 && tail <= decimals) {
        cleaned = cleaned.replaceFirst('.', ',');
      }
    }
    cleaned = cleaned.replaceAll('.', '').replaceAll(',', '.');
    if (!RegExp(r'^\d+(\.\d*)?$').hasMatch(cleaned)) return null;
    if (cleaned.endsWith('.')) {
      cleaned = cleaned.substring(0, cleaned.length - 1);
    }
    return Decimal.tryParse(cleaned);
  }

  static String _group(String digits) {
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }
}
