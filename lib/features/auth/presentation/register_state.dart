import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:moneymap_app/features/auth/domain/register_validation.dart';

part 'register_state.freezed.dart';

enum RegisterStatus { editing, submitting, success }

/// "Tus datos" (mockup 04): everything but the email, which was verified
/// in the previous steps.
@freezed
abstract class RegisterState with _$RegisterState {
  const factory RegisterState({
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String password,
    @Default('') String passwordConfirmation,
    @Default(false) bool acceptedTerms,
    @Default(RegisterStatus.editing) RegisterStatus status,

    /// API error `code` from the last attempt, if it failed.
    String? errorCode,
  }) = _RegisterState;

  const RegisterState._();

  bool get isFirstNameValid => RegisterValidation.isValidName(firstName);
  bool get isLastNameValid => RegisterValidation.isValidName(lastName);
  bool get isPasswordValid => RegisterValidation.isValidPassword(password);
  bool get passwordsMatch =>
      RegisterValidation.passwordsMatch(password, passwordConfirmation);

  /// Every field but the terms checkbox is ready.
  bool get areFieldsValid =>
      isFirstNameValid && isLastNameValid && isPasswordValid && passwordsMatch;

  bool get canSubmit =>
      areFieldsValid && acceptedTerms && status == RegisterStatus.editing;

  PasswordStrength get passwordStrength =>
      RegisterValidation.passwordStrength(password);
}
