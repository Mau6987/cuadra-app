import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_validation.dart';

void main() {
  group('amount', () {
    AmountError? check(
      String text, {
      int decimals = 2,
      bool positive = false,
    }) => OnboardingValidation.amount(
      text,
      decimals: decimals,
      positive: positive,
    );

    test('an empty optional field is fine', () {
      expect(check(''), isNull);
      expect(check('   '), isNull);
    });

    test('accepts es-BO and plain amounts', () {
      expect(check('2.500,50'), isNull);
      expect(check('2500.5'), isNull);
    });

    test('rejects what is not a number', () {
      expect(check('1,2,3'), AmountError.invalid);
      expect(check('abc'), AmountError.invalid);
    });

    test('rejects more than 15 whole digits', () {
      expect(check('999999999999999'), isNull);
      expect(check('1000000000000000'), AmountError.tooLarge);
    });

    test('asks for more than zero when it must be positive', () {
      expect(check('0', positive: true), AmountError.zero);
      expect(check('0,00', positive: true), AmountError.zero);
      expect(check('0'), isNull);
    });
  });

  group('name', () {
    test('is required once spaces are removed', () {
      expect(
        OnboardingValidation.name('   ', maxLength: 60),
        NameError.required,
      );
    });

    test('has a maximum length after cleaning', () {
      expect(OnboardingValidation.name('a' * 60, maxLength: 60), isNull);
      expect(
        OnboardingValidation.name('a' * 61, maxLength: 60),
        NameError.tooLong,
      );
    });

    test('cleanName collapses spaces like the API', () {
      expect(OnboardingValidation.cleanName('  Mi   banco '), 'Mi banco');
    });
  });

  test('the last 4 digits are optional, and exactly 4 when typed', () {
    expect(OnboardingValidation.isValidLast4(''), isFalse);
    expect(OnboardingValidation.isValidLast4('4821'), isTrue);
    expect(OnboardingValidation.isValidLast4('482'), isFalse);
    expect(OnboardingValidation.isValidLast4('48a1'), isFalse);
  });
}
