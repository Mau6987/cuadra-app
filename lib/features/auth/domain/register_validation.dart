/// Presentation rules for the registration form (spec 001, RF-3 and RF-4).
///
/// The API has the final word; these checks only keep the form honest.
abstract final class RegisterValidation {
  static const minPasswordLength = 8;

  static final _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$');

  /// Trims and collapses repeated spaces ("  Ana   María " → "Ana María").
  static String cleanName(String value) =>
      value.trim().replaceAll(RegExp(r'\s+'), ' ');

  static bool isValidName(String value) => cleanName(value).isNotEmpty;

  static bool isValidEmail(String value) => _email.hasMatch(value.trim());

  static bool isValidPassword(String value) =>
      value.length >= minPasswordLength;

  /// One point each for 8 characters, 12 characters, two kinds of
  /// character and three kinds; at least weak once something is typed
  /// ("contrasena12" is good: 3 of 4, as in the mockup "Tus datos").
  static PasswordStrength passwordStrength(String value) {
    if (value.isEmpty) return PasswordStrength.none;
    final kinds = [
      RegExp('[a-z]'),
      RegExp('[A-Z]'),
      RegExp(r'\d'),
      RegExp(r'[^A-Za-z\d]'),
    ].where((pattern) => pattern.hasMatch(value)).length;
    final points = [
      value.length >= minPasswordLength,
      value.length >= 12,
      kinds >= 2,
      kinds >= 3,
    ].where((met) => met).length;
    if (value.length < minPasswordLength || points <= 1) {
      return PasswordStrength.weak;
    }
    return PasswordStrength.values[points];
  }

  /// "Confirmar contraseña" matches; empty never matches.
  static bool passwordsMatch(String password, String confirmation) =>
      confirmation.isNotEmpty && password == confirmation;
}

enum PasswordStrength {
  none(0),
  weak(1),
  fair(2),
  good(3),
  strong(4);

  PasswordStrength(this.level);

  /// Filled segments out of four in the strength bar.
  final int level;
}
