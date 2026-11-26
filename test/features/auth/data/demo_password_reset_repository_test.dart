import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/data/demo_password_reset_repository.dart';

void main() {
  var now = DateTime(2026, 10, 16, 9);
  late DemoPasswordResetRepository repository;

  setUp(() {
    now = DateTime(2026, 10, 16, 9);
    repository = DemoPasswordResetRepository(
      latency: Duration.zero,
      now: () => now,
    );
  });

  const code = DemoPasswordResetRepository.demoCode;

  Matcher throwsCode(String code) =>
      throwsA(isA<ApiException>().having((error) => error.code, 'code', code));

  Future<void> confirm(String email, {String digits = code}) =>
      repository.confirm(email: email, code: digits, newPassword: 'Abcdefg12!');

  test('a regular email: the right code changes the password, and the '
      'code serves once', () async {
    await repository.requestCode(' Ana@Correo.com ');

    await expectLater(
      confirm('ana@correo.com', digits: '000000'),
      throwsCode(ApiException.invalidResetCode),
    );
    await confirm('ana@correo.com');

    await expectLater(
      confirm('ana@correo.com'),
      throwsCode(ApiException.invalidResetCode),
    );
  });

  test('verify checks the code without spending it', () async {
    await repository.requestCode('ana@correo.com');

    await expectLater(
      repository.verifyCode(email: 'ana@correo.com', code: '000000'),
      throwsCode(ApiException.invalidResetCode),
    );
    await repository.verifyCode(email: 'ana@correo.com', code: code);
    // Still in force: confirm takes it.
    await confirm('ana@correo.com');
  });

  test('sinred@demo.com has no connection', () async {
    await expectLater(
      repository.requestCode('sinred@demo.com'),
      throwsCode(ApiException.network),
    );
    await expectLater(
      confirm('sinred@demo.com'),
      throwsCode(ApiException.network),
    );
  });

  test('pendiente@demo.com never takes a code', () async {
    await repository.requestCode('pendiente@demo.com');

    await expectLater(
      confirm('pendiente@demo.com'),
      throwsCode(ApiException.invalidResetCode),
    );
  });

  test('expirado@demo.com expires until a new code is asked for', () async {
    await repository.requestCode('expirado@demo.com');
    await expectLater(
      confirm('expirado@demo.com'),
      throwsCode(ApiException.invalidResetCode),
    );

    // Asking again within the minute is the rate limit.
    await expectLater(
      repository.requestCode('expirado@demo.com'),
      throwsCode(ApiException.tooManyRequests),
    );
    now = now.add(const Duration(minutes: 1));
    await repository.requestCode('expirado@demo.com');

    await confirm('expirado@demo.com');
  });

  test('a code is good for thirty minutes only', () async {
    await repository.requestCode('ana@demo.com');
    now = now.add(const Duration(minutes: 30, seconds: 1));

    await expectLater(
      confirm('ana@demo.com'),
      throwsCode(ApiException.invalidResetCode),
    );
  });
}
