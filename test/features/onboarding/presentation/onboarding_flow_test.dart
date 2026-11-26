import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/map/presentation/widgets/safe_to_spend_card.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../../helpers/app_harness.dart';

const _countryContinue = Key('onboarding_country_continue');
const _currencyContinue = Key('onboarding_currency_continue');
const _cash = Key('onboarding_cash');
const _accountsContinue = Key('onboarding_accounts_continue');
const _incomeAmount = Key('onboarding_income_amount');
const _incomeContinue = Key('onboarding_income_continue');
const _expensesContinue = Key('onboarding_expenses_continue');
const _cardSave = Key('onboarding_card_save');
const _cashOnly = Key('onboarding_card_cash_only');
const _periodContinue = Key('onboarding_period_continue');
const _periodSkip = Key('onboarding_period_skip');

void main() {
  late AppHarness app;

  setUp(() => app = AppHarness());
  tearDown(() => app.dispose());

  Future<void> open(WidgetTester tester, {double textScale = 1}) async {
    await app.pump(tester, textScale: textScale);
    app.container.read(routerProvider).go(AppRoutes.onboarding);
    await tester.pumpAndSettle();
  }

  Future<void> toAccounts(WidgetTester tester) async {
    await open(tester);
    await tapVisible(tester, find.byKey(_countryContinue));
    await tapVisible(tester, find.byKey(_currencyContinue));
  }

  Future<void> toPeriod(WidgetTester tester) async {
    await toAccounts(tester);
    await tester.enterText(find.byKey(_cash), '2500');
    await tester.pump();
    await tapVisible(tester, find.byKey(_accountsContinue));
  }

  Future<void> toIncome(WidgetTester tester) async {
    await toPeriod(tester);
    await tapVisible(tester, find.byKey(_periodContinue));
  }

  /// Income left empty: "Continuar" goes on without saving it.
  Future<void> toExpenses(WidgetTester tester) async {
    await toIncome(tester);
    await tapVisible(tester, find.byKey(_incomeContinue));
  }

  testWidgets('RF-1 a new user starts at the country, with Bolivia chosen', (
    tester,
  ) async {
    await open(tester);

    expect(find.text('¿En qué país vives?'), findsOneWidget);
    expect(find.text('Boliviano · BOB'), findsOneWidget);
    expect(find.text('2 bancos'), findsOneWidget);
    expect(find.bySemanticsLabel('Paso 1 de 7'), findsOneWidget);
  });

  testWidgets('RF-1 a finished onboarding goes straight to the Map', (
    tester,
  ) async {
    app.onboarding.nextStatus = const OnboardingStatus(completed: true);

    await open(tester);

    expect(find.byKey(const Key('map_list')), findsOneWidget);
  });

  testWidgets('RF-2 the country suggests the currency and says nothing is '
      'converted', (tester) async {
    await open(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_country_CL')));
    await tapVisible(tester, find.byKey(_countryContinue));

    expect(find.text("Let's map your money."), findsOneWidget);
    expect(find.text('SUGERIDA'), findsOneWidget);
    expect(
      find.text(
        'Puedes tener cuentas en otras monedas. MoneyMap no convierte entre '
        'ellas',
      ),
      findsOneWidget,
    );

    await tapVisible(tester, find.byKey(_currencyContinue));

    expect(app.onboarding.savedCurrencies, ['CLP']);
  });

  testWidgets('BUG-017 choosing a currency keeps every tile in its place', (
    tester,
  ) async {
    await open(tester);
    await tapVisible(tester, find.byKey(_countryContinue));
    const codes = ['BOB', 'USD', 'CLP', 'PYG'];
    Rect tile(String code) =>
        tester.getRect(find.byKey(Key('onboarding_currency_$code')));
    final pyg = find.byKey(const Key('onboarding_currency_PYG'));
    await tester.ensureVisible(pyg);
    await tester.pumpAndSettle();
    final before = {for (final code in codes) code: tile(code)};

    await tester.tap(pyg);
    await tester.pumpAndSettle();

    expect({for (final code in codes) code: tile(code)}, before);
    await tapVisible(tester, find.byKey(_currencyContinue));
    expect(app.onboarding.savedCurrencies, ['PYG']);
  });

  testWidgets('the whole flow saves each step and ends on the Map', (
    tester,
  ) async {
    await toAccounts(tester);
    await tester.enterText(find.byKey(_cash), '2500');
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_bo.bnb')));
    await tester.pump();
    expect(find.text('Bs 2.500'), findsOneWidget);
    await tapVisible(tester, find.byKey(_accountsContinue));

    expect(find.text('Tu tarjeta'), findsOneWidget);
    expect(find.bySemanticsLabel('Paso 3 de 7'), findsOneWidget);
    // BUG-023: the card's balance is required, 0 included.
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '4821',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '1200,50',
    );
    await tapVisible(tester, find.byKey(_cardSave));

    // The saved card shows on the accounts before going on.
    expect(find.text('Tarjeta agregada'), findsOneWidget);
    await tapVisible(tester, find.byKey(_accountsContinue));

    expect(find.text('¿Cada cuánto planificas?'), findsOneWidget);
    await tapVisible(
      tester,
      find.byKey(const Key('onboarding_period_semiMonthly')),
    );
    await tapVisible(tester, find.byKey(_periodContinue));
    expect(
      app.container.read(onboardingControllerProvider).periodType,
      PeriodType.semiMonthly,
    );

    expect(find.text('¿Cuánto recibes al mes?'), findsOneWidget);
    await tester.enterText(find.byKey(_incomeAmount), '3000');
    await tapVisible(
      tester,
      find.byKey(const Key('onboarding_income_${CategoryKeys.freelance}')),
    );
    await tapVisible(tester, find.byKey(_incomeContinue));

    expect(find.text('Tus gastos fijos del mes'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('onboarding_expense_amount_housing')),
      '450',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_expense_amount_transport')),
      '250',
    );
    await tester.pump();
    expect(find.text('−Bs 700'), findsOneWidget);
    await tapVisible(tester, find.byKey(_expensesContinue));

    expect(find.text('Your MoneyMap is ready'), findsOneWidget);
    expect(find.text('Bs 1.800'), findsOneWidget);
    expect(find.text('Metas después'), findsOneWidget);

    final [cash, card] = app.onboarding.accounts;
    expect(cash.type, 'cash');
    expect(cash.openingBalance.toApi(), '2500.00');
    expect(card.type, 'card');
    expect(card.institutionCode, 'bo.bnb');
    expect(card.last4, '4821');
    expect(card.name, 'Tarjeta BNB');
    expect(card.openingBalance.toApi(), '1200.50');
    expect(app.onboarding.rules.map((r) => (r.categoryId, r.amount.toApi())), [
      ('c-freelance', '3000.00'),
      ('c-housing', '450.00'),
      ('c-transport', '250.00'),
    ]);
    expect(app.onboarding.completions, 1);

    await tapVisible(tester, find.byKey(const Key('onboarding_go_to_map')));

    expect(find.byKey(const Key('map_list')), findsOneWidget);
  });

  testWidgets('RF-9 "Omitir ingreso y gastos" skips both and keeps the '
      'period', (tester) async {
    await toPeriod(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_period_weekly')));

    await tapVisible(tester, find.byKey(_periodSkip));

    expect(find.text('Your MoneyMap is ready'), findsOneWidget);
    expect(
      app.container.read(onboardingControllerProvider).periodType,
      PeriodType.weekly,
    );
    expect(app.onboarding.rules, isEmpty);
    expect(app.onboarding.completions, 1);
  });

  testWidgets('RF-9 income and expenses left empty save nothing', (
    tester,
  ) async {
    await toExpenses(tester);

    expect(find.text('Tus gastos fijos del mes'), findsOneWidget);
    await tapVisible(tester, find.byKey(_expensesContinue));

    expect(find.text('Your MoneyMap is ready'), findsOneWidget);
    expect(app.onboarding.rules, isEmpty);
    expect(app.onboarding.completions, 1);
  });

  testWidgets('a custom fixed expense is saved with its own name', (
    tester,
  ) async {
    await toExpenses(tester);

    await tapVisible(tester, find.byKey(const Key('onboarding_expense_add')));
    await tester.enterText(
      find.byKey(const Key('onboarding_expense_name_custom-0')),
      'Internet',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_expense_amount_custom-0')),
      '50',
    );
    await tapVisible(tester, find.byKey(_expensesContinue));

    final rule = app.onboarding.rules.single;
    expect(rule.description, 'Internet');
    expect(rule.categoryId, 'c-other-expense');
  });

  testWidgets('RF-11 a failed card keeps what was written and the retry does '
      'not create the cash twice', (tester) async {
    await toAccounts(tester);
    await tester.enterText(find.byKey(_cash), '2500');
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_bo.bnb')));
    await tapVisible(tester, find.byKey(_accountsContinue));
    // BUG-023: the card's balance is required, 0 included.
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '4821',
    );
    app.onboarding.failCard = ApiException.network;
    await tapVisible(tester, find.byKey(_cardSave));

    await tapVisible(tester, find.byKey(_accountsContinue));

    expect(find.text('Sin conexión'), findsOneWidget);
    expect(find.text('¿Dónde está tu dinero?'), findsOneWidget);
    expect(find.text('Tarjeta agregada'), findsOneWidget);
    expect(app.onboarding.accounts.map((a) => a.type), ['cash']);

    await tapVisible(tester, find.byKey(_accountsContinue));

    expect(app.onboarding.accounts.map((a) => a.type), ['cash', 'card']);
    expect(app.onboarding.accounts.last.last4, '4821');
    expect(find.text('¿Cada cuánto planificas?'), findsOneWidget);
  });

  testWidgets('RF-4 the free plan limit explains itself', (tester) async {
    await toAccounts(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_bo.bnb')));
    await tapVisible(tester, find.byKey(_accountsContinue));
    // BUG-023: the card's balance is required, 0 included.
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '4821',
    );
    app.onboarding.failCard = 'plan_limit';
    await tapVisible(tester, find.byKey(_cardSave));

    await tapVisible(tester, find.byKey(_accountsContinue));

    expect(
      find.text(
        'Tu plan no permite otra tarjeta. '
        'Puedes agregarla después desde Planes',
      ),
      findsOneWidget,
    );

    // "Cambiar" goes back to the card, where "Solo efectivo" moves on.
    await tapVisible(tester, find.byKey(const Key('onboarding_card_edit')));
    await tapVisible(tester, find.byKey(_cashOnly));

    expect(app.onboarding.accounts.map((a) => a.type), ['cash']);
    expect(find.text('¿Cada cuánto planificas?'), findsOneWidget);
  });

  testWidgets('RF-10 resumes at the first step that is missing', (
    tester,
  ) async {
    app.onboarding.nextStatus = const OnboardingStatus(
      completed: false,
      mainCurrency: 'BOB',
      accounts: 1,
    );

    await open(tester);

    expect(find.text('¿Cada cuánto planificas?'), findsOneWidget);
  });

  testWidgets('RF-10 with every step saved, it shows the result', (
    tester,
  ) async {
    app.onboarding.nextStatus = const OnboardingStatus(
      completed: false,
      mainCurrency: 'BOB',
      accounts: 1,
      incomeRules: 1,
      expenseRules: 2,
    );

    await open(tester);

    expect(find.text('Your MoneyMap is ready'), findsOneWidget);
    expect(find.text('Bs 1.800'), findsOneWidget);
  });

  testWidgets('BUG-048 the result is the same Safe to Spend card as the Map', (
    tester,
  ) async {
    app.onboarding.nextStatus = const OnboardingStatus(
      completed: false,
      mainCurrency: 'BOB',
      accounts: 1,
      incomeRules: 1,
      expenseRules: 2,
    );

    await open(tester);

    expect(find.byType(SafeToSpendCard), findsOneWidget);
    // El total de las cuentas va en el centro del anillo, como en el Map.
    expect(
      find.descendant(
        of: find.byKey(const Key('onboarding_total')),
        matching: find.text('Bs 2.500'),
      ),
      findsOneWidget,
    );
    expect(find.text('+Bs 3.000'), findsOneWidget);
    expect(find.text('−Bs 700'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const Key('onboarding_safe_amount')),
        matching: find.text('Bs 1.800'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('a load error offers to retry', (tester) async {
    app.onboarding.failNext = ApiException.network;

    await open(tester);

    expect(find.text('No pudimos cargar tus datos'), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('onboarding_retry')));
    expect(find.text('¿En qué país vives?'), findsOneWidget);
  });

  testWidgets('RF-21 private mode hides the amounts of the result', (
    tester,
  ) async {
    app.container
        .read(preferencesProvider.notifier)
        .apply(const UserPreferences(privateMode: true));
    await toPeriod(tester);
    await tapVisible(tester, find.byKey(_periodSkip));

    expect(find.text('Bs 1.800'), findsNothing);
    expect(find.text('•••'), findsNWidgets(4));
  });

  testWidgets('a currency without decimals takes whole amounts (PYG)', (
    tester,
  ) async {
    await open(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_country_PY')));
    await tapVisible(tester, find.byKey(_countryContinue));
    await tapVisible(tester, find.byKey(_currencyContinue));

    await tester.enterText(find.byKey(_cash), '850.000');
    await tester.pump();
    expect(find.text('₲ 850.000'), findsOneWidget);
    await tapVisible(tester, find.byKey(_accountsContinue));

    expect(app.onboarding.accounts.single.openingBalance.toApi(), '850000');
  });

  testWidgets('only numbers can be typed as an amount', (tester) async {
    await toAccounts(tester);

    // The keyboard filter does not let letters or a second comma in.
    await tester.enterText(find.byKey(_cash), '12a');
    await tester.pump();
    expect(fieldText(tester, _cash), '');
    await tester.enterText(find.byKey(_cash), '1,2,3');
    await tester.pump();
    expect(fieldText(tester, _cash), '');

    await tester.enterText(find.byKey(_cash), '1.200,5');
    await tester.pump();

    expect(find.text('Revisa el monto'), findsNothing);
    expect(isEnabled(tester, _accountsContinue), isTrue);
  });

  testWidgets('an amount over 15 digits is too large', (tester) async {
    await toAccounts(tester);

    await tester.enterText(find.byKey(_cash), '1000000000000000');
    await tester.pump();

    expect(find.text('El monto es demasiado grande'), findsOneWidget);
    expect(isEnabled(tester, _accountsContinue), isFalse);
  });

  testWidgets('a custom card needs its bank name and exactly 4 digits', (
    tester,
  ) async {
    await toAccounts(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_custom')));

    expect(find.text('Tarjeta personalizada'), findsOneWidget);
    // Empty name: no error yet, but the step waits for it.
    expect(find.text('Escribe el nombre del banco o billetera'), findsNothing);
    expect(isEnabled(tester, _cardSave), isFalse);

    await tester.enterText(find.byKey(const Key('onboarding_card_name')), '  ');
    await tester.pump();
    expect(
      find.text('Escribe el nombre del banco o billetera'),
      findsOneWidget,
    );

    await tester.enterText(
      find.byKey(const Key('onboarding_card_name')),
      '  Banco   Familiar ',
    );
    // BUG-023: the card's balance is required, 0 included.
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '33',
    );
    await tester.pump();
    expect(find.text('Son 4 números'), findsOneWidget);
    expect(isEnabled(tester, _cardSave), isFalse);

    // BUG-023: the card's balance is required, 0 included.
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '3307',
    );
    await tester.pump();
    expect(find.text('Banco Familiar'), findsOneWidget, reason: 'preview');
    await tapVisible(tester, find.byKey(_cardSave));
    await tapVisible(tester, find.byKey(_accountsContinue));

    final card = app.onboarding.accounts.last;
    expect(card.name, 'Tarjeta Banco Familiar');
    expect(card.institutionCode, isNull);
    expect(card.last4, '3307');
  });

  testWidgets('the last 4 digits are required to save the card', (
    tester,
  ) async {
    await toAccounts(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_bo.bnb')));
    await tapVisible(tester, find.byKey(_accountsContinue));

    expect(find.text('Escribe los últimos 4 dígitos'), findsOneWidget);
    expect(isEnabled(tester, _cardSave), isFalse);

    // BUG-023: the card's balance is required, 0 included.
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '4821',
    );
    await tester.pump();

    expect(isEnabled(tester, _cardSave), isTrue);
  });

  testWidgets('the last 4 digits field only takes 4 digits', (tester) async {
    await toAccounts(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_bo.bnb')));
    await tapVisible(tester, find.byKey(_accountsContinue));

    // BUG-023: the card's balance is required, 0 included.
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      'ab',
    );
    await tester.pump();

    expect(fieldText(tester, const Key('onboarding_card_last4')), '');
  });

  testWidgets('tapping the chosen bank again leaves only the cash', (
    tester,
  ) async {
    await toAccounts(tester);
    final bnb = find.byKey(const Key('onboarding_bank_bo.bnb'));
    await tapVisible(tester, bnb);
    await tapVisible(tester, bnb);

    await tapVisible(tester, find.byKey(_accountsContinue));
    expect(app.onboarding.accounts.map((a) => a.type), ['cash']);
    expect(find.text('¿Cada cuánto planificas?'), findsOneWidget);
  });

  testWidgets('the cash can be written after the card is filled', (
    tester,
  ) async {
    await toAccounts(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_bo.bnb')));
    await tapVisible(tester, find.byKey(_accountsContinue));
    // BUG-023: the card's balance is required, 0 included.
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '4821',
    );
    await tapVisible(tester, find.byKey(_cardSave));

    // Nothing sent yet: the cash is still open.
    expect(find.text('Tarjeta agregada'), findsOneWidget);
    expect(app.onboarding.accounts, isEmpty);
    expect(tester.widget<TextField>(find.byKey(_cash)).enabled, isNot(isFalse));

    await tester.enterText(find.byKey(_cash), '2500');
    await tester.pump();
    await tapVisible(tester, find.byKey(_accountsContinue));

    final [cash, card] = app.onboarding.accounts;
    expect(cash.type, 'cash');
    expect(cash.openingBalance.toApi(), '2500.00');
    expect(card.type, 'card');
    expect(card.last4, '4821');
    expect(find.text('¿Cada cuánto planificas?'), findsOneWidget);
  });

  testWidgets('BUG-023 a card is not added without its balance', (
    tester,
  ) async {
    await toAccounts(tester);
    await tester.enterText(find.byKey(_cash), '500');
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_bo.bnb')));
    await tapVisible(tester, find.byKey(_accountsContinue));
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '4821',
    );
    await tester.pump();

    expect(isEnabled(tester, _cardSave), isFalse);
    expect(
      find.byKey(const Key('onboarding_card_balance_hint')),
      findsOneWidget,
    );

    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.pump();

    expect(isEnabled(tester, _cardSave), isTrue);
  });

  testWidgets('BUG-035 the total adds the card to the cash', (tester) async {
    Text total() => tester.widget<Text>(
      find.descendant(
        of: find.byKey(const Key('onboarding_total')),
        matching: find.byType(Text),
      ),
    );
    await toAccounts(tester);
    await tester.enterText(find.byKey(_cash), '500');
    await tester.pump();
    expect(find.text('Total disponible'), findsOneWidget);
    expect(total().data, 'Bs 500');

    await tapVisible(tester, find.byKey(const Key('onboarding_bank_bo.bnb')));
    await tapVisible(tester, find.byKey(_accountsContinue));
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '300',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '4821',
    );
    await tapVisible(tester, find.byKey(_cardSave));

    expect(total().data, 'Bs 800');
  });

  testWidgets('"Cambiar" goes back to a card that is not saved yet', (
    tester,
  ) async {
    await toAccounts(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_bo.bnb')));
    await tapVisible(tester, find.byKey(_accountsContinue));
    // BUG-023: the card's balance is required, 0 included.
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '4821',
    );
    await tapVisible(tester, find.byKey(_cardSave));

    await tapVisible(tester, find.byKey(const Key('onboarding_card_edit')));

    expect(find.text('Tu tarjeta'), findsOneWidget);
    expect(fieldText(tester, const Key('onboarding_card_last4')), '4821');
    expect(app.onboarding.accounts, isEmpty);
  });

  testWidgets('a saved custom card shows on the accounts, then goes on', (
    tester,
  ) async {
    await toAccounts(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_custom')));
    await tester.enterText(
      find.byKey(const Key('onboarding_card_name')),
      'Banco Familiar',
    );
    // BUG-023: the card's balance is required, 0 included.
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '3307',
    );
    await tapVisible(tester, find.byKey(_cardSave));

    expect(find.text('¿Dónde está tu dinero?'), findsOneWidget);
    expect(find.text('Tarjeta agregada'), findsOneWidget);
    expect(find.text('Banco Familiar'), findsOneWidget);
    expect(find.byKey(const Key('onboarding_bank_custom')), findsNothing);

    await tapVisible(tester, find.byKey(_accountsContinue));

    expect(find.text('¿Cada cuánto planificas?'), findsOneWidget);
    expect(app.onboarding.accounts.map((a) => a.type), ['cash', 'card']);
  });

  testWidgets('two rows of banks: four, "Otros" and "Personalizado"', (
    tester,
  ) async {
    app.onboarding.bolivianBanks = [
      for (final name in ['BNB', 'BU', 'BMSC', 'BCP', 'BISA', 'Tigo Money'])
        Institution(
          code: 'bo.${name.toLowerCase()}',
          name: name,
          shortName: name,
          kind: 'bank',
        ),
    ];
    await toAccounts(tester);

    expect(find.byKey(const Key('onboarding_bank_bo.bcp')), findsOneWidget);
    expect(find.byKey(const Key('onboarding_bank_bo.bisa')), findsNothing);
    expect(find.byKey(const Key('onboarding_bank_others')), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('onboarding_bank_others')));
    expect(find.text('Bancos y billeteras'), findsOneWidget);
    await tapVisible(
      tester,
      find.byKey(const Key('onboarding_bank_all_bo.tigo money')),
    );

    // The one from "Otros" takes the fourth place, chosen.
    expect(
      find.byKey(const Key('onboarding_bank_bo.tigo money')),
      findsOneWidget,
    );
    expect(find.byKey(const Key('onboarding_bank_bo.bcp')), findsNothing);
    await tapVisible(tester, find.byKey(_accountsContinue));
    expect(find.text('Tu tarjeta'), findsOneWidget);
  });

  testWidgets('"Otros" hides with four banks or fewer', (tester) async {
    await toAccounts(tester);

    expect(find.byKey(const Key('onboarding_bank_others')), findsNothing);
  });

  testWidgets('"Solo efectivo por ahora" saves only the cash', (tester) async {
    await toAccounts(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_custom')));

    await tapVisible(tester, find.byKey(_cashOnly));

    expect(app.onboarding.accounts.map((a) => a.type), ['cash']);
    expect(find.text('¿Cada cuánto planificas?'), findsOneWidget);
  });

  testWidgets('"Escribir manual" turns a catalog card into a custom one', (
    tester,
  ) async {
    await toAccounts(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_bo.bnb')));
    await tapVisible(tester, find.byKey(_accountsContinue));

    await tapVisible(tester, find.byKey(const Key('onboarding_card_mode')));

    expect(find.text('Tarjeta personalizada'), findsOneWidget);
    expect(find.byKey(const Key('onboarding_card_name')), findsOneWidget);
  });

  testWidgets('the bank search filters the catalog and can be cleared', (
    tester,
  ) async {
    await toAccounts(tester);

    await tester.enterText(
      find.byKey(const Key('onboarding_bank_search')),
      'unión',
    );
    await tester.pump();
    expect(find.byKey(const Key('onboarding_bank_bo.bnb')), findsNothing);
    expect(find.byKey(const Key('onboarding_bank_bo.union')), findsOneWidget);

    await tapVisible(tester, find.byTooltip('Borrar búsqueda'));
    expect(find.byKey(const Key('onboarding_bank_bo.bnb')), findsOneWidget);
  });

  testWidgets('the country search says when nothing matches', (tester) async {
    await open(tester);

    await tester.enterText(
      find.byKey(const Key('onboarding_country_search')),
      'Narnia',
    );
    await tester.pump();

    expect(find.text('No encontramos ese país'), findsOneWidget);
  });

  testWidgets('the income must be more than zero', (tester) async {
    await toIncome(tester);

    // Empty is fine: the income is optional.
    expect(isEnabled(tester, _incomeContinue), isTrue);
    await tester.enterText(find.byKey(_incomeAmount), '0');
    await tester.pump();

    expect(find.text('Escribe un monto mayor a 0'), findsOneWidget);
    expect(isEnabled(tester, _incomeContinue), isFalse);
  });

  testWidgets('"Otro ingreso" saves it under other income', (tester) async {
    await toIncome(tester);
    await tester.enterText(find.byKey(_incomeAmount), '500');
    await tapVisible(tester, find.byKey(const Key('onboarding_income_other')));
    await tapVisible(tester, find.byKey(_incomeContinue));

    expect(app.onboarding.rules.single.categoryId, 'c-other-income');
  });

  testWidgets('a fixed expense the user adds needs a name', (tester) async {
    await toExpenses(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_expense_add')));

    await tester.enterText(
      find.byKey(const Key('onboarding_expense_amount_custom-0')),
      '50',
    );
    await tester.pump();

    expect(find.text('Ponle un nombre al gasto'), findsOneWidget);
    expect(isEnabled(tester, _expensesContinue), isFalse);
  });

  for (final name in ['-', '...', '🐶', '🐶🐱']) {
    testWidgets('BUG-002 a fixed expense named "$name" is not accepted', (
      tester,
    ) async {
      await toExpenses(tester);
      await tapVisible(tester, find.byKey(const Key('onboarding_expense_add')));
      await tester.enterText(
        find.byKey(const Key('onboarding_expense_name_custom-0')),
        name,
      );
      await tester.enterText(
        find.byKey(const Key('onboarding_expense_amount_custom-0')),
        '80',
      );
      await tester.pump();

      expect(
        find.text(
          'Escribe un nombre con letras o números, no solo símbolos o emojis',
        ),
        findsOneWidget,
      );
      expect(isEnabled(tester, _expensesContinue), isFalse);
    });
  }

  testWidgets('BUG-002 a name with text and an emoji is fine', (tester) async {
    await toExpenses(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_expense_add')));
    await tester.enterText(
      find.byKey(const Key('onboarding_expense_name_custom-0')),
      'Veterinario 🐶',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_expense_amount_custom-0')),
      '80',
    );
    await tester.pump();

    expect(
      find.text(
        'Escribe un nombre con letras o números, no solo símbolos o emojis',
      ),
      findsNothing,
    );
    expect(isEnabled(tester, _expensesContinue), isTrue);
  });

  testWidgets('an unchecked expense is not saved', (tester) async {
    await toExpenses(tester);
    await tester.enterText(
      find.byKey(const Key('onboarding_expense_amount_housing')),
      '450',
    );
    await tapVisible(
      tester,
      find.byKey(const Key('onboarding_expense_check_housing')),
    );

    expect(find.text('−Bs 450'), findsNothing);
    await tapVisible(tester, find.byKey(_expensesContinue));
    expect(app.onboarding.rules, isEmpty);
  });

  testWidgets('RF-11 a failed expense is not saved twice on retry', (
    tester,
  ) async {
    await toExpenses(tester);
    await tester.enterText(
      find.byKey(const Key('onboarding_expense_amount_housing')),
      '450',
    );
    await tester.pump();
    app.onboarding.failNext = ApiException.network;

    await tapVisible(tester, find.byKey(_expensesContinue));
    expect(find.text('Sin conexión'), findsOneWidget);

    await tapVisible(tester, find.byKey(_expensesContinue));
    expect(app.onboarding.rules, hasLength(1));
    expect(find.text('Your MoneyMap is ready'), findsOneWidget);
  });

  testWidgets('onboarding_incomplete goes back to the step that is missing', (
    tester,
  ) async {
    await toPeriod(tester);
    app.onboarding.failNext = ApiException.onboardingIncomplete;

    await tapVisible(tester, find.byKey(_periodSkip));

    // The gate asks the status again and resumes at the first missing step.
    expect(find.text('¿En qué país vives?'), findsOneWidget);
    expect(app.onboarding.completions, 0);
  });

  testWidgets('invalid_amount from the API is explained', (tester) async {
    await toAccounts(tester);
    await tester.enterText(find.byKey(_cash), '2500');
    await tester.pump();
    app.onboarding.failNext = ApiException.invalidAmount;

    await tapVisible(tester, find.byKey(_accountsContinue));

    expect(
      find.text(
        'Revisa el monto: tiene más decimales de los que usa la moneda',
      ),
      findsOneWidget,
    );
  });

  testWidgets('RF-11 a failed currency keeps the choice', (tester) async {
    await open(tester);
    await tapVisible(tester, find.byKey(_countryContinue));
    app.onboarding.failNext = 'currency_unavailable';

    await tapVisible(tester, find.byKey(_currencyContinue));

    expect(
      find.text('Esa moneda no está disponible. Elige otra'),
      findsOneWidget,
    );
    expect(find.text("Let's map your money."), findsOneWidget);
    await tapVisible(tester, find.byKey(_currencyContinue));
    expect(app.onboarding.savedCurrencies, ['BOB']);
  });

  testWidgets('BUG-036 back on the accounts, the cash can be corrected', (
    tester,
  ) async {
    // Left empty: the cash is created with zero.
    await toAccounts(tester);
    await tapVisible(tester, find.byKey(_accountsContinue));
    expect(app.onboarding.accounts, hasLength(1));

    await tapVisible(tester, find.byKey(const Key('onboarding_back')));
    expect(tester.widget<TextField>(find.byKey(_cash)).enabled, isNot(isFalse));
    await tester.enterText(find.byKey(_cash), '700');
    await tester.pump();
    await tapVisible(tester, find.byKey(_accountsContinue));

    // Corrected, not created twice.
    expect(app.onboarding.accounts, hasLength(1));
    expect(app.onboarding.openingUpdates, [('a1', '700.00')]);
    expect(find.text('¿Cada cuánto planificas?'), findsOneWidget);
  });

  testWidgets('BUG-036 a saved card can correct its balance', (tester) async {
    await toAccounts(tester);
    await tapVisible(tester, find.byKey(const Key('onboarding_bank_bo.bnb')));
    await tapVisible(tester, find.byKey(_accountsContinue));
    // BUG-023: the card's balance is required, 0 included.
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '0',
    );
    await tester.enterText(
      find.byKey(const Key('onboarding_card_last4')),
      '4821',
    );
    await tapVisible(tester, find.byKey(_cardSave));
    await tapVisible(tester, find.byKey(_accountsContinue));
    expect(app.onboarding.accounts, hasLength(2));

    await tapVisible(tester, find.byKey(const Key('onboarding_back')));
    await tapVisible(tester, find.byKey(const Key('onboarding_card_edit')));
    await tester.enterText(
      find.byKey(const Key('onboarding_card_balance')),
      '300',
    );
    await tapVisible(tester, find.byKey(_cardSave));
    await tapVisible(tester, find.byKey(_accountsContinue));

    expect(app.onboarding.accounts, hasLength(2));
    expect(app.onboarding.openingUpdates, [('a2', '300.00')]);
  });

  testWidgets('back goes to the previous step', (tester) async {
    await toAccounts(tester);

    await tapVisible(tester, find.byKey(const Key('onboarding_back')));

    expect(find.text("Let's map your money."), findsOneWidget);
  });

  testWidgets('a step opened without the gate goes through it first', (
    tester,
  ) async {
    await app.pump(tester);
    app.container
        .read(routerProvider)
        .go(AppRoutes.onboardingStep(OnboardingStep.income));
    await tester.pumpAndSettle();

    expect(find.text('¿En qué país vives?'), findsOneWidget);
  });

  for (final step in ['accounts', 'card', 'period', 'expenses', 'ready']) {
    testWidgets('$step renders without overflow at 200 % text in dark mode', (
      tester,
    ) async {
      app.container
          .read(preferencesProvider.notifier)
          .apply(const UserPreferences(theme: AppThemePreference.dark));
      await app.pump(tester, textScale: 2);
      app.container.read(routerProvider).go(AppRoutes.onboarding);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'country');
      await tapVisible(tester, find.byKey(_countryContinue));
      expect(tester.takeException(), isNull, reason: 'currency');
      await tapVisible(tester, find.byKey(_currencyContinue));
      if (step == 'card') {
        await tapVisible(
          tester,
          find.byKey(const Key('onboarding_bank_custom')),
        );
      } else if (step != 'accounts') {
        await tapVisible(tester, find.byKey(_accountsContinue));
        if (step == 'expenses') {
          await tapVisible(tester, find.byKey(_periodContinue));
          await tapVisible(tester, find.byKey(_incomeContinue));
        }
        if (step == 'ready') await tapVisible(tester, find.byKey(_periodSkip));
      }

      expect(tester.takeException(), isNull);
    });
  }
}
