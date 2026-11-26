import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;

/// A key of Quick Add's keypad.
sealed class AmountKey {
  const AmountKey();
}

class DigitKey extends AmountKey {
  const DigitKey(this.digit) : assert(digit >= 0 && digit <= 9, 'one digit');

  final int digit;
}

class DecimalSeparatorKey extends AmountKey {
  const DecimalSeparatorKey();
}

class DeleteKey extends AmountKey {
  const DeleteKey();
}

/// What the keypad has typed, as the digits the user sees ("35,5"). It
/// takes only as many decimals as the account's currency has (spec 002,
/// RF-5): none in CLP or PYG.
@immutable
class AmountEntry {
  const AmountEntry({this.text = '', this.decimals = 2});

  /// The longest whole part: numeric(19,4) leaves room for far more, but
  /// nobody registers a 13-digit expense from a keypad.
  static const maxIntegerDigits = 12;

  /// Digits and at most one comma, es-BO style.
  final String text;
  final int decimals;

  bool get isEmpty => text.isEmpty;

  /// The amount typed, or zero.
  Decimal get value {
    if (text.isEmpty) return Decimal.zero;
    final normalized = text.replaceAll(',', '.');
    return Decimal.parse(
      normalized.endsWith('.') ? '${normalized}0' : normalized,
    );
  }

  bool get isPositive => value > Decimal.zero;

  /// What the big number shows: thousands grouped with dots, and the
  /// comma and decimals as typed ("1.234,5"). Empty shows "0".
  String get display {
    if (text.isEmpty) return '0';
    final comma = text.indexOf(',');
    final whole = comma < 0 ? text : text.substring(0, comma);
    final buffer = StringBuffer();
    for (var i = 0; i < whole.length; i++) {
      if (i > 0 && (whole.length - i) % 3 == 0) buffer.write('.');
      buffer.write(whole[i]);
    }
    return comma < 0 ? '$buffer' : '$buffer${text.substring(comma)}';
  }

  /// The entry after [key]; the same one when the key does not fit.
  AmountEntry press(AmountKey key) {
    final comma = text.indexOf(',');
    return switch (key) {
      DeleteKey() =>
        text.isEmpty ? this : _with(text.substring(0, text.length - 1)),
      DecimalSeparatorKey() when decimals == 0 || comma >= 0 => this,
      DecimalSeparatorKey() => _with(text.isEmpty ? '0,' : '$text,'),
      DigitKey(:final digit) when comma >= 0 =>
        text.length - comma - 1 >= decimals ? this : _with('$text$digit'),
      DigitKey(:final digit) when text == '0' => _with('$digit'),
      DigitKey() when text.length >= maxIntegerDigits => this,
      DigitKey(:final digit) => _with('$text$digit'),
    };
  }

  /// The same digits for another currency: extra decimals are dropped
  /// (Bs 12,50 typed, then a CLP account picked, keeps 12).
  AmountEntry withDecimals(int decimals) {
    final comma = text.indexOf(',');
    if (comma < 0) return AmountEntry(text: text, decimals: decimals);
    final cut = decimals == 0 ? comma : comma + 1 + decimals;
    return AmountEntry(
      text: text.substring(0, cut.clamp(0, text.length)),
      decimals: decimals,
    );
  }

  AmountEntry _with(String text) => AmountEntry(text: text, decimals: decimals);
}
