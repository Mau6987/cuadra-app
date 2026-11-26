import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/features/auth/domain/register_validation.dart';

void main() {
  group('email', () {
    test('accepts a normal address with spaces around', () {
      expect(RegisterValidation.isValidEmail(' ana@correo.com '), isTrue);
    });

    test('rejects addresses without domain or with spaces', () {
      expect(RegisterValidation.isValidEmail('ana@correo'), isFalse);
      expect(RegisterValidation.isValidEmail('ana correo@x.com'), isFalse);
      expect(RegisterValidation.isValidEmail(''), isFalse);
    });
  });

  group('names', () {
    test('cleans repeated and surrounding spaces, keeps accents', () {
      expect(RegisterValidation.cleanName('  María   José '), 'María José');
      expect(RegisterValidation.cleanName("O'Higgins"), "O'Higgins");
    });

    test('a blank name is not valid', () {
      expect(RegisterValidation.isValidName('   '), isFalse);
    });
  });

  group('passwordStrength', () {
    PasswordStrength of(String value) =>
        RegisterValidation.passwordStrength(value);

    test('grades by length and variety in four levels', () {
      expect(of(''), PasswordStrength.none);
      expect(of('abc'), PasswordStrength.weak);
      expect(of('abcdefgh'), PasswordStrength.weak);
      expect(of('abcdefg1'), PasswordStrength.fair);
      expect(of('Abcdefg12!'), PasswordStrength.good);
      expect(of('Abcdefg12!xy'), PasswordStrength.strong);
    });

    test('the mockup example "contrasena12" is 3 of 4', () {
      expect(of('contrasena12').level, 3);
    });

    test('a short password is weak however varied it is', () {
      expect(of('Ab1!'), PasswordStrength.weak);
    });
  });

  group('passwordsMatch', () {
    test('equal and not empty', () {
      expect(
        RegisterValidation.passwordsMatch('clave-123', 'clave-123'),
        isTrue,
      );
      expect(
        RegisterValidation.passwordsMatch('clave-123', 'clave-124'),
        isFalse,
      );
      expect(RegisterValidation.passwordsMatch('', ''), isFalse);
    });
  });
}
