import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';

import '../../../helpers/app_harness.dart';

/// The demo accounts, with a way to make the next save fail.
class _FakeAccounts extends DemoAccountsRepository {
  String? nextError;
  final drafts = <AccountDraft>[];

  @override
  Future<Account> create(AccountDraft draft, CurrencyCatalog catalog) {
    final code = nextError;
    if (code != null) throw ApiException(code);
    drafts.add(draft);
    return super.create(draft, catalog);
  }
}

void main() {
  late _FakeAccounts accounts;
  late AppHarness app;

  setUp(() {
    accounts = _FakeAccounts();
    app = AppHarness(
      extraOverrides: [accountsRepositoryProvider.overrideWithValue(accounts)],
    );
  });
  tearDown(() => app.dispose());

  testWidgets('RF-17 lists the accounts by currency without adding them', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.accounts);

    expect(find.text('Boliviano · BOB'), findsOneWidget);
    expect(find.text('Dólar estadounidense · USD'), findsOneWidget);
    expect(find.text('Bs 900,00'), findsOneWidget);
    expect(find.text(r'$ 300,00'), findsOneWidget);
    // 900 + 3.350 in Bs, never added to the dollars.
    expect(find.textContaining('4.250'), findsNothing);
    expect(find.textContaining('≈'), findsNothing);
  });

  testWidgets('RF-2 a new account starts in the main currency', (tester) async {
    await app.pump(tester, location: AppRoutes.accountsNew);

    expect(find.text('BOB · Boliviano'), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('account_form_currency')));

    final order = [
      for (final code in ['BOB', 'USD', 'EUR', 'CLP'])
        tester.getTopLeft(find.byKey(Key('currency_option_$code'))).dy,
    ];
    expect(order, orderedEquals([...order]..sort()));
    expect(find.text('Mis monedas'), findsOneWidget);
    expect(find.text('Otras monedas'), findsOneWidget);
  });

  testWidgets('RF-2 the picker searches by code or name', (tester) async {
    await app.pump(tester, location: AppRoutes.accountsNew);
    await tapVisible(tester, find.byKey(const Key('account_form_currency')));

    await tester.enterText(find.byKey(const Key('currency_search')), 'chil');
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('currency_option_CLP')), findsOneWidget);
    expect(find.byKey(const Key('currency_option_BOB')), findsNothing);
  });

  testWidgets('creates a card in dollars and goes back to the list', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.accounts);
    await tapVisible(tester, find.byKey(const Key('accounts_new')));

    await tapVisible(
      tester,
      find.byKey(const ValueKey('segment_AccountType.card')),
    );
    await tester.enterText(find.byKey(const Key('account_form_name')), 'Wise');
    await tester.enterText(
      find.byKey(const Key('account_form_balance')),
      '170,5',
    );
    await tapVisible(tester, find.byKey(const Key('account_form_currency')));
    await tapVisible(tester, find.byKey(const Key('currency_option_USD')));
    await tester.enterText(find.byKey(const Key('account_form_last4')), '5521');
    await tapVisible(tester, find.byKey(const Key('account_form_save')));

    final draft = accounts.drafts.single;
    expect(draft.type, AccountType.card);
    expect(draft.openingBalance.toApi(), '170.50');
    expect(draft.openingBalance.currency, 'USD');
    expect(draft.last4, '5521');
    expect(find.text('Wise'), findsOneWidget);
    expect(find.text(r'$ 170,50'), findsOneWidget);
  });

  testWidgets('a name is required', (tester) async {
    await app.pump(tester, location: AppRoutes.accountsNew);

    await tapVisible(tester, find.byKey(const Key('account_form_save')));

    expect(find.text('Ponle un nombre a la cuenta'), findsOneWidget);
    expect(accounts.drafts, isEmpty);
  });

  testWidgets('a card needs its last four digits', (tester) async {
    await app.pump(tester, location: AppRoutes.accountsNew);
    await tapVisible(
      tester,
      find.byKey(const ValueKey('segment_AccountType.card')),
    );
    await tester.enterText(find.byKey(const Key('account_form_name')), 'Otra');
    await tapVisible(tester, find.byKey(const Key('account_form_save')));

    expect(find.text('Escribe los 4 últimos dígitos'), findsOneWidget);
    expect(accounts.drafts, isEmpty);
  });

  testWidgets('a card with a bank catalog needs its bank', (tester) async {
    await app.pump(tester, location: AppRoutes.accountsNew);
    await tapVisible(
      tester,
      find.byKey(const ValueKey('segment_AccountType.card')),
    );
    await tester.enterText(find.byKey(const Key('account_form_name')), 'Otra');
    await tester.enterText(find.byKey(const Key('account_form_last4')), '1234');
    await tapVisible(tester, find.byKey(const Key('account_form_save')));

    expect(find.text('Elige la entidad financiera'), findsOneWidget);
    expect(accounts.drafts, isEmpty);
  });

  testWidgets('RF-3 the plan limit offers the plans instead of saving', (
    tester,
  ) async {
    accounts.nextError = ApiException.planLimit;
    await app.pump(tester, location: AppRoutes.accountsNew);
    await tapVisible(
      tester,
      find.byKey(const ValueKey('segment_AccountType.card')),
    );
    await tester.enterText(find.byKey(const Key('account_form_name')), 'Otra');
    await tester.enterText(find.byKey(const Key('account_form_last4')), '1234');
    await tapVisible(tester, find.byKey(const Key('account_form_bank')));
    await tapVisible(tester, find.text('Banco Nacional de Bolivia').last);
    await tapVisible(tester, find.byKey(const Key('account_form_save')));

    expect(find.text('Tu plan no permite más tarjetas'), findsOneWidget);
    expect(find.text('Ver planes'), findsOneWidget);
    // RF-16: what was written stays.
    expect(fieldText(tester, const Key('account_form_name')), 'Otra');
  });

  testWidgets('RF-15 a used account cannot change its currency', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.accountEdit('demo-cash'));
    expect(fieldText(tester, const Key('account_form_name')), 'Efectivo');
    expect(find.byKey(const Key('account_form_balance')), findsNothing);

    await tapVisible(tester, find.byKey(const Key('account_form_currency')));
    await tapVisible(tester, find.byKey(const Key('currency_option_USD')));
    await tapVisible(tester, find.byKey(const Key('account_form_save')));

    expect(find.textContaining('su moneda no se cambia'), findsOneWidget);
    await tapVisible(
      tester,
      find.byKey(const Key('account_form_error_action')),
    );
    expect(find.text('Nueva cuenta'), findsWidgets);
  });

  testWidgets('renames an account', (tester) async {
    await app.pump(tester, location: AppRoutes.accounts);
    await tapVisible(tester, find.byKey(const Key('account_demo-cash')));

    await tester.enterText(
      find.byKey(const Key('account_form_name')),
      'Billetera',
    );
    await tapVisible(tester, find.byKey(const Key('account_form_save')));

    expect(find.text('Billetera'), findsOneWidget);
  });

  testWidgets('renders without overflow at 200 % text', (tester) async {
    await app.pump(tester, location: AppRoutes.accountsNew, textScale: 2);
    await tapVisible(
      tester,
      find.byKey(const ValueKey('segment_AccountType.card')),
    );

    expect(tester.takeException(), isNull);
    await app.pump(tester, location: AppRoutes.accounts, textScale: 2);
    expect(tester.takeException(), isNull);
  });
}
