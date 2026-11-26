import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/domain/email_verification.dart';
import 'package:moneymap_app/features/auth/domain/login_request.dart';
import 'package:moneymap_app/features/auth/domain/oauth.dart';
import 'package:moneymap_app/features/auth/domain/register_request.dart';

class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this.statusCode, this.body, {this.headers = const {}});

  final int statusCode;
  final Map<String, dynamic> body;
  final Map<String, List<String>> headers;
  RequestOptions? lastRequest;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = options;
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        ...headers,
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  const request = RegisterRequest(
    verificationId: 'v1',
    firstName: 'Ana',
    lastName: 'Rojas',
    password: 'Abcdefg12!',
  );

  DioAuthRepository repositoryWith(_StubAdapter adapter) =>
      DioAuthRepository(Dio()..httpClientAdapter = adapter);

  test('posts snake_case fields without a birth date', () async {
    final adapter = _StubAdapter(201, {
      'access_token': 'a',
      'refresh_token': 'r',
      'token_type': 'bearer',
      'expires_in': 900,
      'profile': {
        'id': 'u1',
        'email': 'ana@correo.com',
        'first_name': 'Ana',
        'last_name': 'Rojas',
        'display_name': 'Ana',
        'birth_date': '1998-03-14',
        'locale': 'es-BO',
        'timezone': 'America/La_Paz',
      },
    });

    final session = await repositoryWith(adapter).register(request);

    expect(adapter.lastRequest!.path, '/v1/auth/register');
    expect(adapter.lastRequest!.data, {
      'verification_id': 'v1',
      'first_name': 'Ana',
      'last_name': 'Rojas',
      'password': 'Abcdefg12!',
      'terms_version': currentTermsVersion,
    });
    expect(session.accessToken, 'a');
    expect(session.user?.firstName, 'Ana');
  });

  test('maps an email_taken response to ApiException', () async {
    final adapter = _StubAdapter(409, {'code': 'email_taken'});

    await expectLater(
      repositoryWith(adapter).register(request),
      throwsA(
        isA<ApiException>().having(
          (e) => e.code,
          'code',
          ApiException.emailTaken,
        ),
      ),
    );
  });

  test('login posts email and password to /v1/auth/login', () async {
    // Login returns only the token pair, without the profile.
    final adapter = _StubAdapter(200, {
      'access_token': 'a',
      'refresh_token': 'r',
      'token_type': 'bearer',
      'expires_in': 900,
    });

    final session = await repositoryWith(adapter).login(
      const LoginRequest(email: 'ana@correo.com', password: 'secreta123'),
    );

    expect(adapter.lastRequest!.path, '/v1/auth/login');
    expect(adapter.lastRequest!.data, {
      'email': 'ana@correo.com',
      'password': 'secreta123',
    });
    expect(session.refreshToken, 'r');
    expect(session.user, isNull);
  });

  test('login maps invalid_credentials to ApiException', () async {
    final adapter = _StubAdapter(401, {'code': 'invalid_credentials'});

    await expectLater(
      repositoryWith(adapter)
          .login(const LoginRequest(email: 'ana@correo.com', password: 'mala')),
      throwsA(
        isA<ApiException>().having(
          (e) => e.code,
          'code',
          ApiException.invalidCredentials,
        ),
      ),
    );
  });

  group('email verification', () {
    const verification = {
      'id': 'v1',
      'email': 'ana@correo.com',
      'status': 'pending',
      'expires_at': '2026-10-15T12:05:00Z',
      'resend_available_at': '2026-10-15T12:01:00Z',
    };

    test('posts the email and reads the verification', () async {
      final adapter = _StubAdapter(201, verification);

      final result = await repositoryWith(adapter)
          .startEmailVerification('ana@correo.com');

      expect(adapter.lastRequest!.method, 'POST');
      expect(adapter.lastRequest!.path, '/v1/auth/email-verifications');
      expect(adapter.lastRequest!.data, {'email': 'ana@correo.com'});
      expect(result.id, 'v1');
      expect(result.status, EmailVerificationStatus.pending);
      expect(result.expiresAt, DateTime.utc(2026, 10, 15, 12, 5));
    });

    test('asks for the status by id', () async {
      final adapter = _StubAdapter(200, {
        ...verification,
        'status': 'verified',
      });

      final result = await repositoryWith(adapter).getEmailVerification('v1');

      expect(adapter.lastRequest!.method, 'GET');
      expect(adapter.lastRequest!.path, '/v1/auth/email-verifications/v1');
      expect(result.status, EmailVerificationStatus.verified);
    });

    test('a resend too soon carries Retry-After', () async {
      final adapter = _StubAdapter(
        429,
        {'code': 'too_many_requests'},
        headers: {
          'retry-after': ['31'],
        },
      );

      await expectLater(
        repositoryWith(adapter).resendEmailVerification('v1'),
        throwsA(
          isA<ApiException>()
              .having((e) => e.code, 'code', ApiException.tooManyRequests)
              .having(
                (e) => e.retryAfter,
                'retryAfter',
                const Duration(seconds: 31),
              ),
        ),
      );
      expect(
        adapter.lastRequest!.path,
        '/v1/auth/email-verifications/v1/resend',
      );
    });
  });

  // docs/api.md: POST /v1/auth/oauth/{provider} and /v1/auth/oauth/complete.
  group('Google (contract)', () {
    test(
      'posts the id_token and reads the tokens of an existing account',
      () async {
        final adapter = _StubAdapter(200, {
          'access_token': 'a',
          'refresh_token': 'r',
          'token_type': 'bearer',
          'expires_in': 900,
        });

        final result = await repositoryWith(adapter)
            .signInWithGoogle('g-token');

        expect(adapter.lastRequest!.path, '/v1/auth/oauth/google');
        expect(adapter.lastRequest!.method, 'POST');
        expect(adapter.lastRequest!.data, {'id_token': 'g-token'});
        expect(result, isA<OAuthSignedIn>());
        expect((result as OAuthSignedIn).session.refreshToken, 'r');
      },
    );

    test('reads registration_required with what Google gave', () async {
      final adapter = _StubAdapter(200, {
        'registration_required': true,
        'registration_token': 'reg',
        'email': 'ana@gmail.com',
        'first_name': 'Ana',
        'last_name': '',
      });

      final result = await repositoryWith(adapter).signInWithGoogle('g');

      final registration = result as OAuthRegistrationRequired;
      expect(registration.registrationToken, 'reg');
      expect(registration.email, 'ana@gmail.com');
      expect(registration.firstName, 'Ana');
      // An empty field means the provider did not give it.
      expect(registration.lastName, isNull);
    });

    test('completes with registration_token, names and terms_version, and '
        'the email only when asked', () async {
      final adapter = _StubAdapter(201, {
        'access_token': 'a',
        'refresh_token': 'r',
        'token_type': 'bearer',
        'expires_in': 900,
        'profile': {
          'id': 'u1',
          'email': 'ana@gmail.com',
          'first_name': 'Ana',
          'last_name': 'Rojas',
        },
      });
      final repository = repositoryWith(adapter);

      await repository.completeOAuth(
        const OAuthCompletion(
          registrationToken: 'reg',
          firstName: 'Ana',
          lastName: 'Rojas',
        ),
      );

      expect(adapter.lastRequest!.path, '/v1/auth/oauth/complete');
      expect(adapter.lastRequest!.data, {
        'registration_token': 'reg',
        'first_name': 'Ana',
        'last_name': 'Rojas',
        'terms_version': currentTermsVersion,
      });

      await repository.completeOAuth(
        const OAuthCompletion(
          registrationToken: 'reg',
          firstName: 'Ana',
          lastName: 'Rojas',
          email: 'ana@correo.com',
        ),
      );
      expect(
        (adapter.lastRequest!.data as Map<String, dynamic>)['email'],
        'ana@correo.com',
      );
    });

    test('maps invalid_provider_token to its code', () async {
      final adapter = _StubAdapter(401, {
        'type': 'about:blank',
        'status': 401,
        'code': 'invalid_provider_token',
        'detail': 'El token de Google no sirve',
      });

      await expectLater(
        repositoryWith(adapter).signInWithGoogle('bad'),
        throwsA(
          isA<ApiException>().having(
            (error) => error.code,
            'code',
            ApiException.invalidProviderToken,
          ),
        ),
      );
    });
  });

  group('Apple (contract)', () {
    test('posts the id_token to the apple provider', () async {
      final adapter = _StubAdapter(200, {
        'access_token': 'a',
        'refresh_token': 'r',
        'token_type': 'bearer',
        'expires_in': 900,
      });

      final result = await repositoryWith(adapter).signInWithApple('a-token');

      expect(adapter.lastRequest!.path, '/v1/auth/oauth/apple');
      expect(adapter.lastRequest!.data, {'id_token': 'a-token'});
      expect(result, isA<OAuthSignedIn>());
    });

    test('deleting the account proves it with Apple', () async {
      final adapter = _StubAdapter(202, {
        'deletion_scheduled_at': '2026-11-22T12:00:00Z',
      });

      await repositoryWith(adapter).requestDeletion(appleIdToken: 'a-token');

      expect(adapter.lastRequest!.path, '/v1/me/deletion');
      expect(adapter.lastRequest!.data, {
        'provider': 'apple',
        'id_token': 'a-token',
      });
    });
  });
}
