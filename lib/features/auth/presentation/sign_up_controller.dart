import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/pending_sign_up_store.dart';
import 'package:moneymap_app/features/auth/domain/email_verification.dart';
import 'package:moneymap_app/features/auth/presentation/sign_up_state.dart';

/// The email and its link (spec 001, RF-2 to RF-2e). Lives across the
/// sign-up screens, so it is not auto-disposed; [reset] clears it once the
/// account exists.
class SignUpController extends Notifier<SignUpState> {
  @override
  SignUpState build() => const SignUpState();

  void setEmail(String value) =>
      state = state.copyWith(email: value, errorCode: null);

  /// "Enviar link". Ignored while the email is invalid or a request is out.
  Future<void> sendLink() async {
    if (!state.canSendLink) return;
    await _run(SignUpAction.sending, () async {
      final verification = await _repository.startEmailVerification(
        state.email.trim(),
      );
      state = state.copyWith(
        verification: verification,
        checkedWhilePending: false,
        resent: false,
        resendBlockedUntil: null,
      );
      await _remember(verification.id);
    });
  }

  /// BUG-001: the phone may close the app while the user opens the link in
  /// the mail app. On the next launch the sign-up goes on from the saved
  /// verification, unless it expired. True when there is one to resume.
  Future<bool> resume() async {
    if (state.verification != null) return true;
    final String? id;
    try {
      id = await _store.read();
    } on Exception {
      return false;
    }
    if (id == null) return false;
    try {
      final verification = await _repository.getEmailVerification(id);
      if (!ref.mounted) return false;
      if (verification.status == EmailVerificationStatus.expired) {
        await _forget();
        return false;
      }
      state = SignUpState(
        email: verification.email,
        verification: verification,
      );
      return true;
    } on ApiException catch (error) {
      // Gone (404): nothing to resume. Offline: keep it for the next launch.
      if (error.code == ApiException.notFound) await _forget();
      return false;
    }
  }

  /// "Ya verifiqué · Continuar". With [silent] (the app came back to the
  /// foreground) an unopened link does not switch to "Aún no lo vemos".
  Future<void> check({bool silent = false}) async {
    final verification = state.verification;
    if (verification == null || state.action != null) return;
    await _run(SignUpAction.checking, silent: silent, () async {
      final current = await _repository.getEmailVerification(verification.id);
      state = state.copyWith(
        verification: current,
        checkedWhilePending:
            state.checkedWhilePending ||
            (!silent && current.status == EmailVerificationStatus.pending),
      );
    });
  }

  /// "Reenviar link" and "Enviar nuevo link": a new link, the old one stops
  /// working.
  Future<void> resend() async {
    final verification = state.verification;
    if (verification == null || state.action != null) return;
    await _run(SignUpAction.resending, () async {
      final renewed = await _repository.resendEmailVerification(
        verification.id,
      );
      state = state.copyWith(
        verification: renewed,
        checkedWhilePending: false,
        resent: true,
        resendBlockedUntil: null,
      );
      await _remember(renewed.id);
    });
  }

  /// Back from "Aún no lo vemos" to "Revisa tu correo".
  void backToWaiting() => state = state.copyWith(checkedWhilePending: false);

  /// "Cambiar correo": back to the email, keeping what was typed.
  void changeEmail() {
    state = SignUpState(email: state.email);
    unawaited(_forget());
  }

  /// The API said the verification expired while registering.
  void markExpired() {
    final verification = state.verification;
    if (verification == null) return;
    state = state.copyWith(
      verification: verification.copyWith(
        status: EmailVerificationStatus.expired,
      ),
    );
  }

  /// The API said the link is still unopened while registering.
  void markPending() {
    final verification = state.verification;
    if (verification == null) return;
    state = state.copyWith(
      verification: verification.copyWith(
        status: EmailVerificationStatus.pending,
      ),
      checkedWhilePending: true,
    );
  }

  /// The account was created: nothing of this flow is needed anymore.
  void reset() {
    state = const SignUpState();
    unawaited(_forget());
  }

  AuthRepository get _repository => ref.read(authRepositoryProvider);

  PendingSignUpStore get _store => ref.read(pendingSignUpStoreProvider);

  /// Saving is best effort: without it the sign-up still works while the
  /// app stays open.
  Future<void> _remember(String id) async {
    try {
      await _store.save(id);
    } on Exception catch (_) {}
  }

  Future<void> _forget() async {
    try {
      await _store.clear();
    } on Exception catch (_) {}
  }

  Future<void> _run(
    SignUpAction action,
    Future<void> Function() body, {
    bool silent = false,
  }) async {
    state = state.copyWith(action: action, errorCode: null);
    try {
      await body();
      if (!ref.mounted) return;
      state = state.copyWith(action: null);
    } on ApiException catch (error) {
      if (!ref.mounted) return;
      final retryAfter = error.retryAfter;
      state = state.copyWith(
        action: null,
        errorCode: silent ? null : error.code,
        resendBlockedUntil: retryAfter == null
            ? state.resendBlockedUntil
            : ref.read(clockProvider)().add(retryAfter),
      );
      // The verification no longer exists: start over from the email.
      if (error.code == ApiException.notFound) {
        state = SignUpState(email: state.email, errorCode: error.code);
        await _forget();
      }
    } on Exception {
      if (!ref.mounted) return;
      state = state.copyWith(
        action: null,
        errorCode: silent ? null : ApiException.unknown,
      );
    }
  }
}

final NotifierProvider<SignUpController, SignUpState> signUpControllerProvider =
    NotifierProvider<SignUpController, SignUpState>(SignUpController.new);
