import 'package:decimal/decimal.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/core/text/name_rules.dart';

/// Why an amount the user typed cannot be saved.
enum AmountError {
  /// It is not a number ("1,2,3").
  invalid,

  /// More than the API stores (numeric(19,4): 15 whole digits).
  tooLarge,

  /// Zero where it must be more ("¿Cuánto recibes al mes?": 0).
  zero,
}

/// Why a name cannot be saved.
enum NameError {
  required,
  tooLong,

  /// Only symbols or emojis ("-", "🐶"): no letter or digit (BUG-002).
  noText,
}

/// Presentation rules of the onboarding forms (spec 007). The API and the
/// database have the final word; these checks only keep the form honest and
/// explain the problem next to its field.
abstract final class OnboardingValidation {
  /// numeric(19,4) keeps 15 whole digits.
  static final Decimal maxAmount = Decimal.parse('999999999999999');

  /// The CHECKs of `finance.accounts.name` (80) minus "Tarjeta ", and of
  /// `finance.recurring_rules.description`.
  static const bankNameMaxLength = 60;
  static const expenseNameMaxLength = 120;

  static final _last4 = RegExp(r'^\d{4}$');

  /// Null when [text] is a valid amount. Empty text is valid when the field
  /// is optional; [positive] asks for more than zero once something is typed.
  static AmountError? amount(
    String text, {
    required int decimals,
    bool positive = false,
  }) {
    if (text.trim().isEmpty) return null;
    final value = MoneyFormat.parse(text, decimals: decimals);
    if (value == null) return AmountError.invalid;
    if (value > maxAmount) return AmountError.tooLarge;
    if (positive && value <= Decimal.zero) return AmountError.zero;
    return null;
  }

  static NameError? name(String text, {required int maxLength}) {
    final cleaned = cleanName(text);
    if (cleaned.isEmpty) return NameError.required;
    if (!NameRules.hasText(cleaned)) return NameError.noText;
    if (cleaned.length > maxLength) return NameError.tooLong;
    return null;
  }

  /// The last 4 digits are required for a card, and they are exactly 4.
  static bool isValidLast4(String text) => _last4.hasMatch(text);

  /// Trims and collapses repeated spaces, as the API does.
  static String cleanName(String value) =>
      value.trim().replaceAll(RegExp(r'\s+'), ' ');
}
