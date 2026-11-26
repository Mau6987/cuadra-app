import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/money/money.dart';

void main() {
  Money bob(String amount) => Money(Decimal.parse(amount), 'BOB');

  group('MoneyFormat.number', () {
    test('groups thousands with a dot and uses a decimal comma (es-BO)', () {
      expect(MoneyFormat.number(bob('2500.5')), '2.500,50');
      expect(MoneyFormat.number(bob('1234567.89')), '1.234.567,89');
      expect(MoneyFormat.number(bob('0')), '0,00');
    });

    test('drops zero cents only when asked', () {
      expect(MoneyFormat.number(bob('1800'), dropZeroDecimals: true), '1.800');
      expect(
        MoneyFormat.number(bob('1800.40'), dropZeroDecimals: true),
        '1.800,40',
      );
    });

    test('a currency without decimals has none (PYG)', () {
      final pyg = Money(Decimal.parse('850000'), 'PYG', decimals: 0);
      expect(MoneyFormat.number(pyg), '850.000');
    });

    test('negative amounts start with a minus sign', () {
      expect(MoneyFormat.withSymbol(bob('-700'), 'Bs'), 'Bs −700,00');
    });
  });

  group('MoneyFormat.parse', () {
    test('reads the es-BO way and the plain way', () {
      expect(MoneyFormat.parse('2.500,5'), Decimal.parse('2500.5'));
      expect(MoneyFormat.parse('2500,50'), Decimal.parse('2500.5'));
      expect(MoneyFormat.parse('2500.5'), Decimal.parse('2500.5'));
      expect(MoneyFormat.parse('2.500'), Decimal.parse('2500'));
      expect(MoneyFormat.parse('1.250.000'), Decimal.parse('1250000'));
    });

    test('without decimals a dot always groups thousands', () {
      expect(
        MoneyFormat.parse('850.000', decimals: 0),
        Decimal.parse('850000'),
      );
      expect(MoneyFormat.parse('85.5', decimals: 0), Decimal.parse('855'));
    });

    test('rejects what is not a number', () {
      expect(MoneyFormat.parse(''), isNull);
      expect(MoneyFormat.parse('abc'), isNull);
      expect(MoneyFormat.parse('1,2,3'), isNull);
    });
  });

  test('toApi sends the currency decimals as text', () {
    expect(bob('2500').toApi(), '2500.00');
    expect(
      Money(Decimal.parse('850000'), 'PYG', decimals: 0).toApi(),
      '850000',
    );
  });
}
