import 'package:freezed_annotation/freezed_annotation.dart';

part 'email_verification.freezed.dart';
part 'email_verification.g.dart';

/// Where the email check is (spec 001, RF-2b to RF-2e).
enum EmailVerificationStatus {
  /// The link was sent and not opened yet.
  pending,

  /// The link was opened: the user can fill in "Tus datos".
  verified,

  /// The link expired unopened, or the verified email went unused too long.
  expired,
}

/// Body of `POST /v1/auth/email-verifications` and its status and resend
/// endpoints.
@freezed
abstract class EmailVerification with _$EmailVerification {
  const factory EmailVerification({
    required String id,
    required String email,
    required EmailVerificationStatus status,
    required DateTime expiresAt,

    /// When "Reenviar link" can be used again (one minute after each send).
    required DateTime resendAvailableAt,
  }) = _EmailVerification;

  factory EmailVerification.fromJson(Map<String, dynamic> json) =>
      _$EmailVerificationFromJson(json);
}
