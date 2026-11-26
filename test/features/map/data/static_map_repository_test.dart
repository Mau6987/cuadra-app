import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/features/map/data/static_map_repository.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';

void main() {
  const repository = StaticMapRepository();

  test('gives the mockup currencies, the main one first', () async {
    final currencies = mapCurrencies(
      await repository.balances(),
      await repository.currencies(),
    );

    expect(currencies.map((c) => c.code), ['BOB', 'USD', 'EUR']);
    expect(currencies.map((c) => c.label), ['Bs', r'$', '€']);
    expect(currencies.first.isMain, isTrue);
  });

  test('every breakdown adds up to its Safe to Spend, per currency', () async {
    final currencies = mapCurrencies(
      await repository.balances(),
      await repository.currencies(),
    );

    for (final currency in currencies) {
      final result = await repository.safeToSpend(currency);
      final expected =
          result.currentBalance.amount -
          result.pendingRecurring.amount -
          result.plannedSavings.amount -
          result.goalContributions.amount;
      expect(result.amount.amount, expected, reason: currency.code);
      expect(result.amount.currency, currency.code);
    }
  });

  test('only the main currency subtracts planned savings (RF-6)', () async {
    const usd = MapCurrency(
      code: 'USD',
      label: r'$',
      decimals: 2,
      isMain: false,
    );

    final result = await repository.safeToSpend(usd);

    expect(result.plannedSavings.amount, Decimal.zero);
  });

  test('the empty mode is the mockup 10d: only Bs, no movements', () async {
    const empty = StaticMapRepository(empty: true);
    final currencies = mapCurrencies(
      await empty.balances(),
      await empty.currencies(),
    );
    final position = await empty.position(currencies.single);
    final accounts = await empty.accounts(currencies.single);

    expect(currencies.single.code, 'BOB');
    expect(position.hasNoMovements, isTrue);
    expect(accounts.map((a) => a.name), [
      'Efectivo',
      'Banco Nacional de Bolivia',
    ]);
    expect(accounts.every((a) => a.balance.toApi() == '0.00'), isTrue);
  });

  test('the accounts add up to each currency total of /v1/balances', () async {
    final balances = await repository.balances();
    final currencies = mapCurrencies(balances, await repository.currencies());
    for (final currency in currencies) {
      final accounts = await repository.accounts(currency);
      final sum = accounts.fold(
        Decimal.zero,
        (total, a) => total + a.balance.amount,
      );
      final expected = await repository.safeToSpend(currency);
      expect(sum, expected.currentBalance.amount, reason: currency.code);
    }
  });
}
