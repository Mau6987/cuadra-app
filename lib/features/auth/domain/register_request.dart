import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_request.freezed.dart';
part 'register_request.g.dart';

/// Version of the terms the app shows. Must match the one in force in the API
/// (`iam.terms_versions`); otherwise it answers `terms_outdated`.
const currentTermsVersion = '2026-10';

/// Payload for `POST /v1/auth/register`. The email is the one verified with
/// the link, so it travels as the verification's id.
@freezed
abstract class RegisterRequest with _$RegisterRequest {
  const factory RegisterRequest({
    required String verificationId,
    required String firstName,
    required String lastName,
    required String password,

    /// The terms the user accepted; the checkbox must be ticked to send it.
    @Default(currentTermsVersion) String termsVersion,
  }) = _RegisterRequest;

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);
}
