import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/data/demo_auth_repository.dart';
import 'package:moneymap_app/features/auth/domain/email_verification.dart';
import 'package:moneymap_app/features/auth/domain/login_request.dart';
import 'package:moneymap_app/features/auth/domain/register_request.dart';

Matcher throwsCode(String code) =>
    throwsA(isA<ApiException>().having((e) => e.code, 'code', code));

void main() {
  late DateTime now;
  late DemoAuthRepository repository;

  setUp(() {
    now = DateTime(2026, 10, 15, 12);
    repository = DemoAuthRepository(latency: Duration.zero, now: () => now);
  });

  RegisterRequest requestFor(String verificationId) => RegisterRequest(
    verificationId: verificationId,
    firstName: 'Ana',
    lastName: 'Rojas',
    password: 'Abcdefg12!',
  );

  group('email verification', () {
    test('a regular email is verified on the first check', () async {
      final started = await repository.startEmailVerification(
        ' Nuevo@demo.com ',
      );

      expect(started.email, 'nuevo@demo.com');
      expect(started.status, EmailVerificationStatus.pending);
      expect(started.resendAvailableAt, now.add(const Duration(minutes: 1)));

      final checked = await repository.getEmailVerification(started.id);
      expect(checked.status, EmailVerificationStatus.verified);
    });

    test('ocupado@demo.com answers email_taken', () async {
      await expectLater(
        repository.startEmailVerification('ocupado@demo.com'),
        throwsCode(ApiException.emailTaken),
      );
    });

    test('sinred@demo.com answers as if offline', () async {
      await expectLater(
        repository.startEmailVerification('sinred@demo.com'),
        throwsCode(ApiException.network),
      );
    });

    test('pendiente@demo.com never opens the link', () async {
      final started = await repository.startEmailVerification(
        DemoAuthRepository.pendingEmail,
      );

      final checked = await repository.getEmailVerification(started.id);
      expect(checked.status, EmailVerificationStatus.pending);
    });

    test('expirado@demo.com expires until the link is resent', () async {
      final started = await repository.startEmailVerification(
        DemoAuthRepository.expiredEmail,
      );
      expect(
        (await repository.getEmailVerification(started.id)).status,
        EmailVerificationStatus.expired,
      );

      now = now.add(const Duration(minutes: 2));
      await repository.resendEmailVerification(started.id);

      expect(
        (await repository.getEmailVerification(started.id)).status,
        EmailVerificationStatus.verified,
      );
    });

    test('resending within a minute answers too_many_requests', () async {
      final started = await repository.startEmailVerification('a@demo.com');
      now = now.add(const Duration(seconds: 20));

      await expectLater(
        repository.resendEmailVerification(started.id),
        throwsA(
          isA<ApiException>()
              .having((e) => e.code, 'code', ApiException.tooManyRequests)
              .having(
                (e) => e.retryAfter,
                'retryAfter',
                const Duration(seconds: 41),
              ),
        ),
      );
    });
  });

  group('register', () {
    test('creates the account with the verified email', () async {
      final started = await repository.startEmailVerification('ana@demo.com');
      await repository.getEmailVerification(started.id);

      final session = await repository.register(requestFor(started.id));

      expect(session.user?.email, 'ana@demo.com');
      expect(session.user?.displayName, 'Ana');
    });

    test('an unopened link answers email_not_verified', () async {
      final started = await repository.startEmailVerification('b@demo.com');

      await expectLater(
        repository.register(requestFor(started.id)),
        throwsCode(ApiException.emailNotVerified),
      );
    });

    test('an unknown verification answers not_found', () async {
      await expectLater(
        repository.register(requestFor('nope')),
        throwsCode(ApiException.notFound),
      );
    });
  });

  group('login', () {
    test('any email with a regular password signs in', () async {
      final session = await repository.login(
        const LoginRequest(email: 'ocupado@demo.com', password: 'secreta123'),
      );

      expect(session.user?.displayName, 'Ana');
    });

    test('the password "incorrecta" answers invalid_credentials', () async {
      await expectLater(
        repository.login(
          const LoginRequest(email: 'ana@demo.com', password: 'incorrecta'),
        ),
        throwsCode(ApiException.invalidCredentials),
      );
    });

    test('sinred@demo.com answers as if offline', () async {
      await expectLater(
        repository.login(
          const LoginRequest(email: 'sinred@demo.com', password: 'x'),
        ),
        throwsCode(ApiException.network),
      );
    });
  });
}
