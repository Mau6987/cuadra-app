import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:moneymap_app/features/auth/domain/register_validation.dart';

part 'login_state.freezed.dart';

enum LoginStatus {
  editing,
  submitting,

  /// Google's sheet or the API call after it.
  google,

  /// Apple's sheet or the API call after it.
  apple,

  /// Google or Apple gave a new person: "Completa tu perfil" opens.
  profileRequired,
  success,
}

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default('') String email,
    @Default('') String password,
    @Default(LoginStatus.editing) LoginStatus status,

    /// API error `code` from the last attempt, if it failed.
    String? errorCode,
  }) = _LoginState;

  const LoginState._();

  bool get isEmailValid => RegisterValidation.isValidEmail(email);

  bool get canSubmit =>
      isEmailValid && password.isNotEmpty && status == LoginStatus.editing;
}
