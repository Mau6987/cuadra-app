import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/data/apple_identity.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/google_identity.dart';
import 'package:moneymap_app/features/auth/data/session_manager.dart';
import 'package:moneymap_app/features/auth/domain/login_request.dart';
import 'package:moneymap_app/features/auth/domain/oauth.dart';
import 'package:moneymap_app/features/auth/presentation/complete_profile_controller.dart';
import 'package:moneymap_app/features/auth/presentation/login_state.dart';

class LoginController extends Notifier<LoginState> {
  @override
  LoginState build() => const LoginState();

  /// Starts a fresh form with [email] already written (spec 003, RF-2).
  void startWithEmail(String email) => state = LoginState(email: email);

  void setEmail(String value) =>
      state = state.copyWith(email: value, errorCode: null);

  void setPassword(String value) =>
      state = state.copyWith(password: value, errorCode: null);

  /// Signs in. Ignored while invalid or already submitting (spec 003, RF-3).
  Future<void> submit() async {
    if (!state.canSubmit) return;
    state = state.copyWith(status: LoginStatus.submitting, errorCode: null);

    final request = LoginRequest(
      email: state.email.trim(),
      password: state.password,
    );

    try {
      final session = await ref.read(authRepositoryProvider).login(request);
      await ref.read(sessionManagerProvider).start(session);
      if (!ref.mounted) return;
      state = state.copyWith(status: LoginStatus.success);
    } on ApiException catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: LoginStatus.editing,
        errorCode: error.code,
        // RF-5: wrong credentials clear the password but keep the email.
        password: error.code == ApiException.invalidCredentials
            ? ''
            : state.password,
      );
    } on Exception {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: LoginStatus.editing,
        errorCode: ApiException.unknown,
      );
    }
  }

  /// "Google" (spec 008, RF-8 to RF-11). Closing Google's sheet goes back to
  /// the form without an error.
  Future<void> signInWithGoogle() =>
      _signInWithProvider(OAuthProvider.google, () async {
        final token = await ref.read(googleIdentityProvider).idToken();
        return token == null
            ? null
            : (idToken: token, firstName: null, lastName: null);
      }, (token) => ref.read(authRepositoryProvider).signInWithGoogle(token));

  /// "Apple" (spec 008, RF-8 with Apple), the same way as Google. Apple
  /// gives the name only the first time and not in the token: it goes to
  /// "Completa tu perfil" when the API has none.
  Future<void> signInWithApple() => _signInWithProvider(
    OAuthProvider.apple,
    () => ref.read(appleIdentityProvider).credential(),
    (token) => ref.read(authRepositoryProvider).signInWithApple(token),
    rejected: ApiException.appleRejected,
  );

  /// The provider's sheet, then the API (RF-9 and RF-10). Closing the
  /// sheet goes back to the form without an error (RF-11).
  Future<void> _signInWithProvider(
    OAuthProvider provider,
    Future<ProviderCredential?> Function() credential,
    Future<OAuthResult> Function(String idToken) signIn, {
    String? rejected,
  }) async {
    if (state.status != LoginStatus.editing) return;
    state = state.copyWith(
      status: provider == OAuthProvider.apple
          ? LoginStatus.apple
          : LoginStatus.google,
      errorCode: null,
    );
    try {
      final given = await credential();
      if (!ref.mounted) return;
      if (given == null) {
        state = state.copyWith(status: LoginStatus.editing);
        return;
      }
      final result = await signIn(given.idToken);
      if (!ref.mounted) return;
      switch (result) {
        case OAuthSignedIn(:final session):
          await ref.read(sessionManagerProvider).start(session);
          if (!ref.mounted) return;
          state = state.copyWith(status: LoginStatus.success);
        case final OAuthRegistrationRequired registration:
          ref
              .read(completeProfileControllerProvider.notifier)
              .start(
                OAuthRegistrationRequired(
                  registrationToken: registration.registrationToken,
                  email: registration.email,
                  firstName: registration.firstName ?? given.firstName,
                  lastName: registration.lastName ?? given.lastName,
                  provider: provider,
                ),
              );
          state = state.copyWith(status: LoginStatus.profileRequired);
      }
    } on ApiException catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: LoginStatus.editing,
        errorCode:
            rejected != null && error.code == ApiException.invalidProviderToken
            ? rejected
            : error.code,
      );
    } on Exception {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: LoginStatus.editing,
        errorCode: ApiException.unknown,
      );
    }
  }

  /// "Completa tu perfil" opened: the form is usable again on the way back.
  void profileOpened() => state = state.copyWith(status: LoginStatus.editing);
}

final NotifierProvider<LoginController, LoginState> loginControllerProvider =
    NotifierProvider.autoDispose<LoginController, LoginState>(
      LoginController.new,
    );
