import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/app.dart';
import 'package:moneymap_app/app/demo_overrides.dart';

import '../helpers/app_harness.dart';

/// The whole first run, as a person does it: registro → verificación →
/// "Tus datos" → onboarding → Map (spec 001 and spec 007). The same path
/// as `.maestro/sign_up_to_map.yaml`.
void main() {
  Future<void> signUp(WidgetTester tester, String email) async {
    await tapVisible(tester, find.byKey(const Key('login_create_account')));
    expect(find.text('Tu correo'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('register_email')), email);
    await tester.pumpAndSettle();
    await tapVisible(tester, find.byKey(const Key('register_send_link')));

    expect(find.text('Revisa tu correo'), findsOneWidget);
    expect(find.text(email), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('verify_continue')));

    expect(find.text('Correo verificado'), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('verify_verified_continue')));

    expect(find.text('Tus datos'), findsOneWidget);
    expect(find.text('$email verificado'), findsOneWidget);
    // The ids the Maestro flow taps.
    for (final id in [
      'register_first_name',
      'register_last_name',
      'register_password',
      'register_password_confirmation',
      'register_terms_checkbox',
    ]) {
      expect(find.bySemanticsIdentifier(id), findsOneWidget, reason: id);
    }
    await tester.enterText(find.byKey(const Key('register_first_name')), 'Ana');
    await tester.enterText(
      find.byKey(const Key('register_last_name')),
      'Rojas',
    );
    await tester.enterText(
      find.byKey(const Key('register_password')),
      'Abcdefg12!',
    );
    await tester.enterText(
      find.byKey(const Key('register_password_confirmation')),
      'Abcdefg12!',
    );
    await tester.pumpAndSettle();
    await tapVisible(tester, find.byKey(const Key('register_terms_checkbox')));
    await tapVisible(tester, find.byKey(const Key('register_submit')));
  }

  /// Cash only, a monthly income and one fixed expense.
  Future<void> onboard(WidgetTester tester) async {
    expect(find.text('¿En qué país vives?'), findsOneWidget);
    await tapVisible(
      tester,
      find.byKey(const Key('onboarding_country_continue')),
    );

    expect(find.text("Let's map your money."), findsOneWidget);
    await tapVisible(
      tester,
      find.byKey(const Key('onboarding_currency_continue')),
    );

    expect(find.text('¿Dónde está tu dinero?'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('onboarding_cash')), '2500');
    await tester.pump();
    await tapVisible(
      tester,
      find.byKey(const Key('onboarding_accounts_continue')),
    );

    expect(find.text('¿Cada cuánto planificas?'), findsOneWidget);
    await tapVisible(
      tester,
      find.byKey(const Key('onboarding_period_continue')),
    );

    expect(find.text('¿Cuánto recibes al mes?'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('onboarding_income_amount')),
      '3000',
    );
    await tester.pump();
    await tapVisible(
      tester,
      find.byKey(const Key('onboarding_income_continue')),
    );

    expect(find.text('Tus gastos fijos del mes'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('onboarding_expense_amount_housing')),
      '700',
    );
    await tester.pump();
    await tapVisible(
      tester,
      find.byKey(const Key('onboarding_expenses_continue')),
    );

    expect(find.text('Your MoneyMap is ready'), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('onboarding_go_to_map')));
  }

  group('against the fakes', () {
    late AppHarness app;

    setUp(() => app = AppHarness());
    tearDown(() => app.dispose());

    testWidgets('RF-5 (001) and RF-1, RF-8 (007) a new account goes from the '
        'email to the Map', (tester) async {
      await app.pump(tester);

      await signUp(tester, 'ana@correo.com');

      expect(app.repository.startedEmails, ['ana@correo.com']);
      expect(app.repository.requests.single.verificationId, 'v1');
      expect(app.storage.tokens?.accessToken, 'access');

      await onboard(tester);

      expect(app.onboarding.accounts.single.type, 'cash');
      expect(app.onboarding.rules, hasLength(2));
      expect(app.onboarding.completions, 1);
      expect(find.byKey(const Key('map_list')), findsOneWidget);
    });
  });

  testWidgets('demo mode runs the same journey the Maestro flow does', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 667);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(overrides: demoOverrides(), child: const MoneyMapApp()),
    );
    await tester.pumpAndSettle();

    await signUp(tester, 'nueva@demo.com');
    await onboard(tester);

    expect(find.text('SAFE TO SPEND'), findsOneWidget);
  });
}
