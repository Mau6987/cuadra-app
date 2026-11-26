import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/domain/auth_session.dart';
import 'package:moneymap_app/features/auth/domain/email_verification.dart';
import 'package:moneymap_app/features/auth/domain/login_request.dart';
import 'package:moneymap_app/features/auth/domain/oauth.dart';
import 'package:moneymap_app/features/auth/domain/register_request.dart';

abstract interface class AuthRepository {
  /// Sends the link that verifies [email], the first step of signing up.
  /// Throws [ApiException] `email_taken` if the email already has an account.
  Future<EmailVerification> startEmailVerification(String email);

  /// Asks whether the link was opened ("Ya verifiqué · Continuar").
  Future<EmailVerification> getEmailVerification(String id);

  /// Sends a new link; the previous one stops working. Throws
  /// [ApiException] `too_many_requests` with `retryAfter` within a minute.
  Future<EmailVerification> resendEmailVerification(String id);

  /// Creates the account with a verified email. Throws [ApiException] with
  /// the API `code` (`email_not_verified`, `verification_expired`…).
  Future<AuthSession> register(RegisterRequest request);

  /// Signs in with email and password. Throws [ApiException] with the API
  /// `code` (`invalid_credentials`, `too_many_requests`…).
  Future<AuthSession> login(LoginRequest request);

  /// Signs in with Google's ID token (spec 008, RF-8): a session, or
  /// "Completa tu perfil" for a new person. Throws [ApiException]
  /// `invalid_provider_token` when the API does not accept the token.
  Future<OAuthResult> signInWithGoogle(String idToken);

  /// The same with Apple's ID token (spec 008, RF-8 with Apple).
  Future<OAuthResult> signInWithApple(String idToken);

  /// Creates the account of a new person who came with Google (spec 001,
  /// RF-8). Throws [ApiException] `invalid_registration_token` once the
  /// 15 minutes passed.
  Future<AuthSession> completeOAuth(OAuthCompletion completion);

  /// Ends this phone's session on the API (`POST /v1/auth/logout`): the
  /// [refreshToken] and the ones that replaced it stop working. Throws
  /// [ApiException] when the call fails.
  Future<void> logout(String refreshToken);

  /// Asks to delete the account (`POST /v1/me/deletion`), proven with the
  /// [password], a fresh Google [googleIdToken] or a fresh Apple
  /// [appleIdToken], only one. Returns when
  /// it will be deleted; signing in before that cancels it. Every session
  /// ends at once. Throws [ApiException] `reauthentication_failed` when the
  /// proof does not match (the session stays valid).
  Future<DateTime> requestDeletion({
    String? password,
    String? googleIdToken,
    String? appleIdToken,
  });
}

// Hand-written until the backend's openapi.json is available; then it moves
// to the generated client (lib/api/).
class DioAuthRepository implements AuthRepository {
  DioAuthRepository(this._dio);

  final Dio _dio;

  static const _verificationsPath = '/v1/auth/email-verifications';

  @override
  Future<EmailVerification> startEmailVerification(String email) =>
      _verification(
        () => _dio.post<Map<String, dynamic>>(
          _verificationsPath,
          data: {'email': email},
        ),
      );

  @override
  Future<EmailVerification> getEmailVerification(String id) => _verification(
    () => _dio.get<Map<String, dynamic>>('$_verificationsPath/$id'),
  );

  @override
  Future<EmailVerification> resendEmailVerification(String id) => _verification(
    () => _dio.post<Map<String, dynamic>>('$_verificationsPath/$id/resend'),
  );

  @override
  Future<AuthSession> register(RegisterRequest request) =>
      _postSession('/v1/auth/register', request.toJson());

  @override
  Future<AuthSession> login(LoginRequest request) =>
      _postSession('/v1/auth/login', request.toJson());

  @override
  Future<OAuthResult> signInWithGoogle(String idToken) =>
      _signInWith('google', idToken);

  @override
  Future<OAuthResult> signInWithApple(String idToken) =>
      _signInWith('apple', idToken);

  /// `POST /v1/auth/oauth/{provider}` with the provider's ID token.
  Future<OAuthResult> _signInWith(String provider, String idToken) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/v1/auth/oauth/$provider',
        data: {'id_token': idToken},
      );
      return OAuthResult.fromJson(response.data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  @override
  Future<AuthSession> completeOAuth(OAuthCompletion completion) =>
      _postSession('/v1/auth/oauth/complete', completion.toJson());

  Future<EmailVerification> _verification(
    Future<Response<Map<String, dynamic>>> Function() send,
  ) async {
    try {
      final response = await send();
      return EmailVerification.fromJson(response.data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  @override
  Future<void> logout(String refreshToken) async {
    try {
      await _dio.post<void>(
        '/v1/auth/logout',
        data: {'refresh_token': refreshToken},
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  @override
  Future<DateTime> requestDeletion({
    String? password,
    String? googleIdToken,
    String? appleIdToken,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/v1/me/deletion',
        data: password != null
            ? {'password': password}
            : appleIdToken != null
            ? {'provider': 'apple', 'id_token': appleIdToken}
            : {'provider': 'google', 'id_token': googleIdToken},
      );
      return DateTime.parse(response.data!['deletion_scheduled_at'] as String)
          .toLocal();
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  Future<AuthSession> _postSession(
    String path,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(path, data: body);
      return AuthSession.fromJson(response.data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => DioAuthRepository(ref.watch(dioProvider)),
);
