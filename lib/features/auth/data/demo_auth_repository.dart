import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/domain/auth_session.dart';
import 'package:moneymap_app/features/auth/domain/email_verification.dart';
import 'package:moneymap_app/features/auth/domain/login_request.dart';
import 'package:moneymap_app/features/auth/domain/oauth.dart';
import 'package:moneymap_app/features/auth/domain/register_request.dart';

/// Fake [AuthRepository] for demo mode (spec 008, "Modo demo").
///
/// Special emails show each state: `ocupado@demo.com` → `email_taken`,
/// `sinred@demo.com` → no connection, `pendiente@demo.com` → the link is
/// never opened, `expirado@demo.com` → the link expired until it is resent.
/// Signing in with the password `incorrecta` → `invalid_credentials`.
/// Anything else succeeds: the link counts as opened on the first check.
class DemoAuthRepository implements AuthRepository {
  DemoAuthRepository({
    this.latency = const Duration(milliseconds: 800),
    DateTime Function()? now,
    this.onSignedIn,
  }) : _now = now ?? DateTime.now;

  /// Tells the demo onboarding who signed in: a new account starts it, a
  /// returning user (any login but [newUserEmail]) already finished it.
  final void Function({required bool isNew})? onSignedIn;

  /// Signing in with this email resumes an unfinished onboarding.
  static const newUserEmail = 'nuevo@demo.com';

  static const takenEmail = 'ocupado@demo.com';
  static const offlineEmail = 'sinred@demo.com';
  static const pendingEmail = 'pendiente@demo.com';
  static const expiredEmail = 'expirado@demo.com';
  static const wrongPassword = 'incorrecta';

  static const _linkLifetime = Duration(minutes: 5);
  static const _resendCooldown = Duration(minutes: 1);

  /// Simulated network delay, so loading states are visible.
  final Duration latency;
  final DateTime Function() _now;

  final _verifications = <String, EmailVerification>{};
  final _resent = <String>{};

  @override
  Future<EmailVerification> startEmailVerification(String email) async {
    await Future<void>.delayed(latency);
    _throwForSpecialEmail(email);
    final normalized = _normalize(email);
    final verification = _fresh('demo-$normalized', normalized);
    _verifications[verification.id] = verification;
    return verification;
  }

  @override
  Future<EmailVerification> getEmailVerification(String id) async {
    await Future<void>.delayed(latency);
    final verification = _find(id);
    final status = switch (verification.email) {
      pendingEmail => EmailVerificationStatus.pending,
      expiredEmail when !_resent.contains(id) =>
        EmailVerificationStatus.expired,
      _ => EmailVerificationStatus.verified,
    };
    return _verifications[id] = verification.copyWith(status: status);
  }

  @override
  Future<EmailVerification> resendEmailVerification(String id) async {
    await Future<void>.delayed(latency);
    final verification = _find(id);
    final wait = verification.resendAvailableAt.difference(_now());
    if (wait > Duration.zero) {
      throw ApiException(
        ApiException.tooManyRequests,
        statusCode: 429,
        retryAfter: Duration(seconds: wait.inSeconds + 1),
      );
    }
    _resent.add(id);
    return _verifications[id] = _fresh(id, verification.email);
  }

  @override
  Future<AuthSession> register(RegisterRequest request) async {
    await Future<void>.delayed(latency);
    final verification = _find(request.verificationId);
    if (verification.status != EmailVerificationStatus.verified) {
      throw const ApiException(ApiException.emailNotVerified, statusCode: 409);
    }
    _verifications.remove(request.verificationId);
    onSignedIn?.call(isNew: true);
    return AuthSession(
      accessToken: 'demo-access',
      refreshToken: 'demo-refresh',
      user: AuthUser(
        id: 'demo-user',
        email: verification.email,
        firstName: request.firstName,
        lastName: request.lastName,
        displayName: request.firstName,
      ),
    );
  }

  @override
  Future<void> logout(String refreshToken) => Future<void>.delayed(latency);

  /// The password `incorrecta` does not match; anything else, or Google,
  /// schedules the deletion in 30 days.
  @override
  Future<DateTime> requestDeletion({
    String? password,
    String? googleIdToken,
    String? appleIdToken,
  }) async {
    await Future<void>.delayed(latency);
    if (password == wrongPassword) {
      throw const ApiException(ApiException.reauthenticationFailed);
    }
    return DateTime.now().add(const Duration(days: 30));
  }

  @override
  Future<AuthSession> login(LoginRequest request) async {
    await Future<void>.delayed(latency);
    if (_normalize(request.email) == offlineEmail) {
      throw const ApiException(ApiException.network);
    }
    if (request.password == wrongPassword) {
      throw const ApiException(
        ApiException.invalidCredentials,
        statusCode: 401,
      );
    }
    onSignedIn?.call(isNew: _normalize(request.email) == newUserEmail);
    return AuthSession(
      accessToken: 'demo-access',
      refreshToken: 'demo-refresh',
      user: AuthUser(
        id: 'demo-user',
        email: request.email.trim(),
        firstName: 'Ana',
        lastName: 'Rojas',
        displayName: 'Ana',
      ),
    );
  }

  /// The person Google gives in demo mode.
  static const googleEmail = 'ana.google@demo.com';

  /// The one Apple gives: a relay address, as when the person hides it.
  static const appleEmail = 'ana@privaterelay.appleid.com';

  var _googleRegistered = false;

  /// The first time asks for "Completa tu perfil"; after that, signs in.
  @override
  Future<OAuthResult> signInWithGoogle(String idToken) async {
    await Future<void>.delayed(latency);
    if (!_googleRegistered) {
      return const OAuthRegistrationRequired(
        registrationToken: 'demo-registration',
        email: googleEmail,
        firstName: 'Ana',
        lastName: 'Rojas',
      );
    }
    onSignedIn?.call(isNew: false);
    return OAuthSignedIn(_googleSession(firstName: 'Ana', lastName: 'Rojas'));
  }

  /// Apple in demo mode works as Google: the token never carries the
  /// name, so "Completa tu perfil" gets Apple's from the sheet.
  @override
  Future<OAuthResult> signInWithApple(String idToken) async {
    await Future<void>.delayed(latency);
    if (!_googleRegistered) {
      return const OAuthRegistrationRequired(
        registrationToken: 'demo-registration',
        email: appleEmail,
      );
    }
    onSignedIn?.call(isNew: false);
    return OAuthSignedIn(_googleSession(firstName: 'Ana', lastName: 'Rojas'));
  }

  @override
  Future<AuthSession> completeOAuth(OAuthCompletion completion) async {
    await Future<void>.delayed(latency);
    _googleRegistered = true;
    onSignedIn?.call(isNew: true);
    return _googleSession(
      firstName: completion.firstName,
      lastName: completion.lastName,
    );
  }

  static AuthSession _googleSession({
    required String firstName,
    required String lastName,
  }) => AuthSession(
    accessToken: 'demo-access',
    refreshToken: 'demo-refresh',
    user: AuthUser(
      id: 'demo-google-user',
      email: googleEmail,
      firstName: firstName,
      lastName: lastName,
      displayName: firstName,
    ),
  );

  EmailVerification _fresh(String id, String email) {
    final now = _now();
    return EmailVerification(
      id: id,
      email: email,
      status: EmailVerificationStatus.pending,
      expiresAt: now.add(_linkLifetime),
      resendAvailableAt: now.add(_resendCooldown),
    );
  }

  EmailVerification _find(String id) {
    final verification = _verifications[id];
    if (verification == null) {
      throw const ApiException(ApiException.notFound, statusCode: 404);
    }
    return verification;
  }

  static void _throwForSpecialEmail(String email) {
    switch (_normalize(email)) {
      case takenEmail:
        throw const ApiException(ApiException.emailTaken, statusCode: 409);
      case offlineEmail:
        throw const ApiException(ApiException.network);
    }
  }

  static String _normalize(String email) => email.trim().toLowerCase();
}
