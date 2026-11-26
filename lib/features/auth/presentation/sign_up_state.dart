import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:moneymap_app/features/auth/domain/email_verification.dart';
import 'package:moneymap_app/features/auth/domain/register_validation.dart';

part 'sign_up_state.freezed.dart';

/// What the email step is doing right now.
enum SignUpAction { sending, checking, resending }

/// Which version of the mockup's screen 03 the verification shows.
enum VerifyEmailView {
  /// 03 "Link enviado" and 03b "Link reenviado".
  waiting,

  /// 03c "Aún no verificado": checked and the link is still unopened.
  notSeen,

  /// 03d "Link expirado".
  expired,

  /// 03e "Correo verificado".
  verified,
}

/// The first steps of signing up: the email (mockup 02) and its link
/// (mockup 03). Kept while the user moves between those screens and
/// "Tus datos", which needs the verification's id.
@freezed
abstract class SignUpState with _$SignUpState {
  const factory SignUpState({
    @Default('') String email,
    EmailVerification? verification,

    /// The user tapped "Ya verifiqué" and the link was still unopened.
    @Default(false) bool checkedWhilePending,

    /// The link was resent at least once (03b's subtitle).
    @Default(false) bool resent,

    /// When the API refused a resend with `Retry-After`, on the device clock.
    DateTime? resendBlockedUntil,
    SignUpAction? action,

    /// API error `code` from the last attempt, if it failed.
    String? errorCode,
  }) = _SignUpState;

  const SignUpState._();

  bool get isEmailValid => RegisterValidation.isValidEmail(email);

  bool get canSendLink => isEmailValid && action == null;

  VerifyEmailView get view => switch (verification?.status) {
    EmailVerificationStatus.verified => VerifyEmailView.verified,
    EmailVerificationStatus.expired => VerifyEmailView.expired,
    _ when checkedWhilePending => VerifyEmailView.notSeen,
    _ => VerifyEmailView.waiting,
  };

  /// When "Reenviar link" can be used again: the later of the API's
  /// `resend_available_at` and a `Retry-After` it answered.
  DateTime? get resendAvailableAt {
    final fromApi = verification?.resendAvailableAt;
    final blocked = resendBlockedUntil;
    if (fromApi == null) return blocked;
    if (blocked == null) return fromApi;
    return blocked.isAfter(fromApi) ? blocked : fromApi;
  }
}
