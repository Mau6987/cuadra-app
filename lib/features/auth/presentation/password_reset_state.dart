import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:moneymap_app/features/auth/domain/register_validation.dart';

part 'password_reset_state.freezed.dart';

/// What the password reset is doing right now.
enum PasswordResetAction { sending, resending, verifying, saving }

/// "¿Olvidaste tu contraseña?" (spec 009): the email, the code sent to it
/// and the new password. Kept across the three screens until [done].
@freezed
abstract class PasswordResetState with _$PasswordResetState {
  const factory PasswordResetState({
    @Default('') String email,

    /// When the last code was asked for: the countdowns run from here. The
    /// API answers without a body, so the app keeps this itself.
    DateTime? codeSentAt,

    /// The digits typed on "Revisa tu correo".
    @Default('') String code,

    /// The six digits opened the password screen. The API only checks the
    /// code together with the new password, never alone.
    @Default(false) bool codeAccepted,

    /// When a `Retry-After` on a 429 blocks asking again, on the device
    /// clock.
    DateTime? resendBlockedUntil,
    @Default('') String password,
    @Default('') String passwordConfirmation,

    /// The new password was saved: "Contraseña actualizada".
    @Default(false) bool done,
    PasswordResetAction? action,

    /// API error `code` from the last attempt, if it failed.
    String? errorCode,
  }) = _PasswordResetState;

  const PasswordResetState._();

  /// Digits the emailed code has.
  static const codeLength = 6;

  /// How long the code lives (API's spec 008: 30 minutes).
  static const codeLifetime = Duration(minutes: 30);

  /// A new code can be asked a minute after each send.
  static const resendCooldown = Duration(minutes: 1);

  bool get isEmailValid => RegisterValidation.isValidEmail(email);

  bool get canSendCode => isEmailValid && action == null;

  bool get codeSent => codeSentAt != null;

  bool get canVerifyCode => code.length == codeLength && action == null;

  DateTime? get codeExpiresAt => codeSentAt?.add(codeLifetime);

  /// The later of the cooldown after the send and a `Retry-After`.
  DateTime? get resendAvailableAt {
    final fromSend = codeSentAt?.add(resendCooldown);
    final blocked = resendBlockedUntil;
    if (fromSend == null) return blocked;
    if (blocked == null) return fromSend;
    return blocked.isAfter(fromSend) ? blocked : fromSend;
  }

  bool get isPasswordValid => RegisterValidation.isValidPassword(password);

  bool get passwordsMatch =>
      RegisterValidation.passwordsMatch(password, passwordConfirmation);

  PasswordStrength get passwordStrength =>
      RegisterValidation.passwordStrength(password);

  bool get canSave =>
      codeAccepted && isPasswordValid && passwordsMatch && action == null;
}
