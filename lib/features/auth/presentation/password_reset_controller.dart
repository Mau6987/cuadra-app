import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/features/auth/data/password_reset_repository.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_state.dart';

/// "¿Olvidaste tu contraseña?" (spec 009, RF-1 to RF-8). Lives across its
/// screens, so it is not auto-disposed; [start] begins a clean one.
class PasswordResetController extends Notifier<PasswordResetState> {
  @override
  PasswordResetState build() => const PasswordResetState();

  /// Opens the flow, with the email the login had typed (RF-1).
  void start({String? email}) =>
      state = PasswordResetState(email: email?.trim() ?? '');

  void setEmail(String value) =>
      state = state.copyWith(email: value, errorCode: null);

  /// "Enviar código". Ignored while the email is invalid or a request is out.
  Future<void> sendCode() async {
    if (!state.canSendCode) return;
    await _run(PasswordResetAction.sending, _request);
  }

  void setCode(String value) =>
      state = state.copyWith(code: value, errorCode: null);

  /// "Verificar código" (RF-5): the API checks the code without spending
  /// it, and only a right one opens the password screen. A refused code
  /// empties the field (RF-3); confirm checks it again when saving.
  Future<void> verifyCode() async {
    if (!state.canVerifyCode) return;
    await _run(PasswordResetAction.verifying, () async {
      await _repository.verifyCode(email: state.email.trim(), code: state.code);
      state = state.copyWith(codeAccepted: true);
    });
  }

  /// "Reenviar código" (RF-4): a new code replaces the previous one.
  Future<void> resend() async {
    if (!state.codeSent || state.action != null) return;
    final availableAt = state.resendAvailableAt;
    final now = ref.read(clockProvider)();
    if (availableAt != null && now.isBefore(availableAt)) return;
    await _run(PasswordResetAction.resending, _request);
  }

  /// "Cambiar correo": back to the email, keeping what was typed.
  void changeEmail() => state = PasswordResetState(email: state.email);

  void setPassword(String value) =>
      state = state.copyWith(password: value, errorCode: null);

  void setPasswordConfirmation(String value) =>
      state = state.copyWith(passwordConfirmation: value, errorCode: null);

  /// "Guardar contraseña" (RF-6): one call with the email, the typed digits
  /// and the new password. A refused code goes back to "Revisa tu correo"
  /// with the field empty (RF-3).
  Future<void> save() async {
    if (!state.canSave) return;
    await _run(PasswordResetAction.saving, () async {
      await _repository.confirm(
        email: state.email.trim(),
        code: state.code,
        newPassword: state.password,
      );
      // The password is not needed anymore: keep only what the last screen
      // shows.
      state = PasswordResetState(email: state.email, done: true);
    });
  }

  Future<void> _request() async {
    final email = state.email.trim();
    await _repository.requestCode(email);
    // The API answers without a body: the app keeps the email as sent and
    // when the code was asked for, which the countdowns run from.
    state = state.copyWith(
      email: email,
      codeSentAt: ref.read(clockProvider)(),
      code: '',
      codeAccepted: false,
      resendBlockedUntil: null,
    );
  }

  PasswordResetRepository get _repository =>
      ref.read(passwordResetRepositoryProvider);

  Future<void> _run(
    PasswordResetAction action,
    Future<void> Function() body,
  ) async {
    state = state.copyWith(action: action, errorCode: null);
    try {
      await body();
      if (!ref.mounted) return;
      state = state.copyWith(action: null);
    } on ApiException catch (error) {
      if (!ref.mounted) return;
      final rejected = error.code == ApiException.invalidResetCode;
      final retryAfter = error.retryAfter;
      state = state.copyWith(
        action: null,
        errorCode: error.code,
        // The digits were refused: the field starts over (RF-3).
        code: rejected ? '' : state.code,
        codeAccepted: !rejected && state.codeAccepted,
        resendBlockedUntil: retryAfter == null
            ? state.resendBlockedUntil
            : ref.read(clockProvider)().add(retryAfter),
      );
    } on Exception {
      if (!ref.mounted) return;
      state = state.copyWith(action: null, errorCode: ApiException.unknown);
    }
  }
}

final NotifierProvider<PasswordResetController, PasswordResetState>
passwordResetControllerProvider =
    NotifierProvider<PasswordResetController, PasswordResetState>(
      PasswordResetController.new,
    );
