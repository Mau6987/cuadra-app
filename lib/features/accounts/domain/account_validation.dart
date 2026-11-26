import 'package:decimal/decimal.dart';
import 'package:moneymap_app/core/money/money.dart';

/// The longest name the API takes (`finance.accounts.name`).
const accountNameMaxLength = 80;

enum AccountNameError { empty, tooLong }

enum Last4Error { required, notFourDigits }

AccountNameError? validateAccountName(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) return AccountNameError.empty;
  if (trimmed.length > accountNameMaxLength) return AccountNameError.tooLong;
  return null;
}

/// The last four digits of a card: always required, exactly four digits.
Last4Error? validateLast4(String last4) {
  if (last4.isEmpty) return Last4Error.required;
  return RegExp(r'^\d{4}$').hasMatch(last4) ? null : Last4Error.notFourDigits;
}

/// The current balance as typed, with the currency's decimals (spec 002,
/// RF-5). Empty counts as zero.
Decimal? parseOpeningBalance(String text, {required int decimals}) {
  if (text.trim().isEmpty) return Decimal.zero;
  final value = MoneyFormat.parse(text, decimals: decimals);
  if (value == null) return null;
  // More decimals than the currency has are rejected by the API.
  final scaled = value.shift(decimals);
  return scaled == scaled.truncate() ? value : null;
}
