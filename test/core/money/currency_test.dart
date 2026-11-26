import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/money/currency.dart';

void main() {
  const bob = CurrencyInfo(
    code: 'BOB',
    name: 'Boliviano',
    symbol: 'Bs',
    decimals: 2,
    isMine: true,
    isMain: true,
  );
  const usd = CurrencyInfo(
    code: 'USD',
    name: 'Dólar estadounidense',
    symbol: r'$',
    decimals: 2,
    isMine: true,
  );
  const ars = CurrencyInfo(
    code: 'ARS',
    name: 'Peso argentino',
    symbol: r'$',
    decimals: 2,
  );
  const eur = CurrencyInfo(code: 'EUR', name: 'Euro', symbol: '€', decimals: 2);

  test('RF-10 shows the symbol while no other currency of mine shares it', () {
    final catalog = CurrencyCatalog(const [bob, usd, ars]);

    expect(catalog.labelOf('BOB'), 'Bs');
    expect(catalog.labelOf('USD'), r'$');
  });

  test(r'RF-10 shows the code when two of mine share "$"', () {
    final catalog = CurrencyCatalog(const [
      bob,
      usd,
      CurrencyInfo(
        code: 'ARS',
        name: 'Peso argentino',
        symbol: r'$',
        decimals: 2,
        isMine: true,
      ),
    ]);

    expect(catalog.labelOf('USD'), 'USD');
    expect(catalog.labelOf('ARS'), 'ARS');
    expect(catalog.labelOf('BOB'), 'Bs');
  });

  test('RF-2 the picker goes main, Mis monedas, then the rest', () {
    final catalog = CurrencyCatalog(const [
      eur,
      usd,
      bob,
      CurrencyInfo(
        code: 'VES',
        name: 'Bolívar',
        symbol: 'Bs.S',
        decimals: 2,
        isActive: false,
      ),
    ]);

    expect(catalog.pickerOrder.map((c) => c.code), ['BOB', 'USD', 'EUR']);
    expect(catalog.main, bob);
  });

  test('mine keeps only Mis monedas and the main one', () {
    final catalog = CurrencyCatalog(const [
      bob,
      CurrencyInfo(
        code: 'USD',
        name: 'Dólar estadounidense',
        symbol: r'$',
        decimals: 2,
      ),
      CurrencyInfo(
        code: 'EUR',
        name: 'Euro',
        symbol: '€',
        decimals: 2,
        isMine: true,
      ),
    ]);

    expect(catalog.mine.currencies.map((c) => c.code), ['BOB', 'EUR']);
  });

  test('an unknown currency keeps its code and two decimals', () {
    final catalog = CurrencyCatalog(const [bob]);

    expect(catalog.labelOf('XYZ'), 'XYZ');
    expect(catalog.decimalsOf('XYZ'), 2);
  });

  test('reads the API row', () {
    final currency = CurrencyInfo.fromJson(const {
      'code': 'CLP',
      'name': 'Peso chileno',
      'symbol': r'$',
      'decimals': 0,
      'is_active': true,
      'is_mine': false,
      'is_main_currency': false,
    });

    expect(currency.decimals, 0);
    expect(currency.isMine, isFalse);
  });
}
