import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/features/accounts/domain/account_validation.dart';

void main() {
  test('a name needs a letter and at most 80 characters', () {
    expect(validateAccountName('   '), AccountNameError.empty);
    expect(validateAccountName('a' * 81), AccountNameError.tooLong);
    expect(validateAccountName(' Efectivo '), isNull);
  });

  test('the last four are required, and exactly four digits', () {
    expect(validateLast4(''), Last4Error.required);
    expect(validateLast4('4242'), isNull);
    expect(validateLast4('424'), Last4Error.notFourDigits);
  });

  group('RF-5 the balance takes the decimals of the currency', () {
    test('comma decimals in es-BO', () {
      expect(
        parseOpeningBalance('1.660,50', decimals: 2),
        Decimal.parse('1660.50'),
      );
    });

    test('a pasted dot counts as the decimal point', () {
      expect(parseOpeningBalance('20.50', decimals: 2), Decimal.parse('20.5'));
    });

    test('empty is zero', () {
      expect(parseOpeningBalance('', decimals: 2), Decimal.zero);
    });

    test('CLP has no decimals: the dot groups thousands', () {
      expect(
        parseOpeningBalance('15.000', decimals: 0),
        Decimal.parse('15000'),
      );
    });

    test('more decimals than the currency has are rejected', () {
      expect(parseOpeningBalance('10,555', decimals: 2), isNull);
    });
  });
}
