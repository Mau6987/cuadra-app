import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:moneymap_app/features/auth/domain/oauth.dart';
import 'package:moneymap_app/features/auth/domain/register_validation.dart';

part 'complete_profile_state.freezed.dart';

enum CompleteProfileStatus { editing, submitting, success }

/// "Completa tu perfil" (spec 001, RF-7): what Google gave, editable, and the
/// terms. The email is asked only when Google did not give it.
@freezed
abstract class CompleteProfileState with _$CompleteProfileState {
  const factory CompleteProfileState({
    OAuthRegistrationRequired? registration,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String email,
    @Default(false) bool acceptedTerms,
    @Default(CompleteProfileStatus.editing) CompleteProfileStatus status,

    /// API error `code` from the last attempt, if it failed.
    String? errorCode,
  }) = _CompleteProfileState;

  const CompleteProfileState._();

  /// Google did not give the email: the user writes it.
  bool get asksEmail => registration != null && registration!.email == null;

  bool get isFirstNameValid => RegisterValidation.isValidName(firstName);
  bool get isLastNameValid => RegisterValidation.isValidName(lastName);
  bool get isEmailValid => !asksEmail || RegisterValidation.isValidEmail(email);

  bool get canSubmit =>
      registration != null &&
      isFirstNameValid &&
      isLastNameValid &&
      isEmailValid &&
      acceptedTerms &&
      status == CompleteProfileStatus.editing;
}
