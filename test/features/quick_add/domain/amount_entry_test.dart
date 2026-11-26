import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/quick_add/domain/amount_entry.dart';
import 'package:moneymap_app/features/quick_add/domain/new_transaction.dart';

AmountEntry type(String keys, {int decimals = 2}) {
  var entry = AmountEntry(decimals: decimals);
  for (final char in keys.split('')) {
    entry = entry.press(switch (char) {
      ',' => const DecimalSeparatorKey(),
      '<' => const DeleteKey(),
      _ => DigitKey(int.parse(char)),
    });
  }
  return entry;
}

void main() {
  test('types an amount with the es-BO comma', () {
    final entry = type('35,5');

    expect(entry.text, '35,5');
    expect(entry.value, Decimal.parse('35.5'));
    expect(entry.display, '35,5');
  });

  test('RF-5 takes only the decimals of the currency', () {
    expect(type('12,555').text, '12,55');
  });

  test('RF-5 a currency without decimals ignores the comma', () {
    final entry = type('15,000', decimals: 0);

    expect(entry.text, '15000');
    expect(entry.display, '15.000');
  });

  test('a single comma, and a leading comma becomes "0,"', () {
    expect(type(',5,0').text, '0,50');
  });

  test('delete takes the last key back', () {
    expect(type('120<').text, '12');
    expect(type('<').text, '');
  });

  test('a leading zero is replaced', () {
    expect(type('07').text, '7');
  });

  test('groups thousands with dots', () {
    expect(type('1234567,8').display, '1.234.567,8');
    expect(const AmountEntry().display, '0');
  });

  test('a new account trims the decimals it does not have', () {
    final entry = type('12,50').withDecimals(0);

    expect(entry.text, '12');
    expect(entry.decimals, 0);
  });

  test('zero is not a positive amount', () {
    expect(type('0,00').isPositive, isFalse);
    expect(type('0,01').isPositive, isTrue);
  });

  test('stops at twelve whole digits', () {
    expect(type('1234567890123').text, '123456789012');
  });

  test('RF-4 the movement sends no currency, only the account', () {
    final json = NewTransaction(
      kind: EntryKind.expense,
      accountId: 'a1',
      categoryId: 'c1',
      amount: Money(Decimal.parse('25.5'), 'BOB'),
      occurredOn: DateTime(2026, 10, 5, 23, 59),
    ).toJson();

    expect(json, {
      'kind': 'expense',
      'account_id': 'a1',
      'category_id': 'c1',
      'amount': '25.50',
      'occurred_on': '2026-10-05',
      'source': 'quick_add',
    });
  });
}
