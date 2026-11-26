import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/session_manager.dart';
import 'package:moneymap_app/features/auth/domain/register_request.dart';
import 'package:moneymap_app/features/auth/domain/register_validation.dart';
import 'package:moneymap_app/features/auth/presentation/register_state.dart';
import 'package:moneymap_app/features/auth/presentation/sign_up_controller.dart';

/// "Tus datos" (spec 001, RF-2f to RF-6).
class RegisterController extends Notifier<RegisterState> {
  @override
  RegisterState build() => const RegisterState();

  void setFirstName(String value) =>
      state = state.copyWith(firstName: value, errorCode: null);

  void setLastName(String value) =>
      state = state.copyWith(lastName: value, errorCode: null);

  void setPassword(String value) =>
      state = state.copyWith(password: value, errorCode: null);

  void setPasswordConfirmation(String value) =>
      state = state.copyWith(passwordConfirmation: value, errorCode: null);

  void setAcceptedTerms({required bool accepted}) =>
      state = state.copyWith(acceptedTerms: accepted, errorCode: null);

  /// Creates the account with the verified email. Ignored while invalid or
  /// already submitting, so a double tap sends a single request.
  Future<void> submit() async {
    final verification = ref.read(signUpControllerProvider).verification;
    if (!state.canSubmit || verification == null) return;
    state = state.copyWith(status: RegisterStatus.submitting, errorCode: null);

    final request = RegisterRequest(
      verificationId: verification.id,
      firstName: RegisterValidation.cleanName(state.firstName),
      lastName: RegisterValidation.cleanName(state.lastName),
      password: state.password,
    );

    final signUp = ref.read(signUpControllerProvider.notifier);
    try {
      final session = await ref.read(authRepositoryProvider).register(request);
      await ref.read(sessionManagerProvider).start(session);
      if (!ref.mounted) return;
      signUp.reset();
      state = state.copyWith(status: RegisterStatus.success);
    } on ApiException catch (error) {
      if (!ref.mounted) return;
      switch (error.code) {
        case ApiException.verificationExpired:
          signUp.markExpired();
        case ApiException.emailNotVerified:
          signUp.markPending();
        case ApiException.notFound:
          signUp.changeEmail();
      }
      state = state.copyWith(
        status: RegisterStatus.editing,
        errorCode: error.code,
      );
    } on Exception {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: RegisterStatus.editing,
        errorCode: ApiException.unknown,
      );
    }
  }
}

final NotifierProvider<RegisterController, RegisterState>
registerControllerProvider =
    NotifierProvider.autoDispose<RegisterController, RegisterState>(
      RegisterController.new,
    );
