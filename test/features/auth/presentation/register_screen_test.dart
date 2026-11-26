import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/presentation/login_screen.dart';
import 'package:moneymap_app/features/auth/presentation/verify_email_screen.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../../helpers/app_harness.dart';
import '../../../helpers/fakes.dart';

const _email = Key('register_email');
const _send = Key('register_send_link');

void main() {
  late AppHarness app;

  setUp(() => app = AppHarness());
  tearDown(() => app.dispose());

  testWidgets('RF-2 asks only for the email, as in mockup 02', (tester) async {
    await app.pump(tester, location: AppRoutes.register);

    expect(find.text('Crear cuenta'), findsOneWidget);
    expect(find.text('Tu correo'), findsOneWidget);
    expect(find.text('Te enviaremos un link para verificarlo'), findsOneWidget);
    expect(find.byKey(_email), findsOneWidget);
    expect(find.text('Nombre'), findsNothing);
    expect(isEnabled(tester, _send), isFalse);
  });

  testWidgets('RF-3 an incomplete email says so and keeps the button off', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.register);

    await tester.enterText(find.byKey(_email), 'ana@correo');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();

    expect(find.text('Revisa el correo, falta algo'), findsOneWidget);
    expect(isEnabled(tester, _send), isFalse);
    expect(app.repository.startedEmails, isEmpty);
  });

  testWidgets('RF-2a sends the link and opens "Revisa tu correo"', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.register);

    await tester.enterText(find.byKey(_email), ' ana@correo.com ');
    await tapVisible(tester, find.byKey(_send));

    expect(app.repository.startedEmails, ['ana@correo.com']);
    expect(find.byType(VerifyEmailScreen), findsOneWidget);
    expect(find.text('Revisa tu correo'), findsOneWidget);
  });

  testWidgets('RF-6 an email with an account offers to sign in, no name', (
    tester,
  ) async {
    app.repository.verificationErrorCode = ApiException.emailTaken;
    await app.pump(tester, location: AppRoutes.register);

    await tester.enterText(find.byKey(_email), 'ana@correo.com');
    await tapVisible(tester, find.byKey(_send));

    expect(find.text('Este correo ya tiene una cuenta'), findsOneWidget);
    expect(find.text('Ya tienes cuenta'), findsOneWidget);
    expect(find.text('¿Olvidaste tu contraseña?'), findsOneWidget);
    expect(find.textContaining('Ana'), findsNothing);

    await tapVisible(tester, find.byKey(const Key('register_sign_in')));
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(fieldText(tester, const Key('login_email')), 'ana@correo.com');
  });

  testWidgets('without connection it says so and keeps the email', (
    tester,
  ) async {
    app.repository.verificationErrorCode = ApiException.network;
    await app.pump(tester, location: AppRoutes.register);

    await tester.enterText(find.byKey(_email), 'ana@correo.com');
    await tapVisible(tester, find.byKey(_send));

    expect(find.text('Sin conexión'), findsOneWidget);
    expect(fieldText(tester, _email), 'ana@correo.com');
    expect(isEnabled(tester, _send), isTrue);
  });

  testWidgets('renders without overflow at 200 % text in dark mode', (
    tester,
  ) async {
    app.container
        .read(preferencesProvider.notifier)
        .apply(FakeAuthRepository.session.preferences);
    app.repository.verificationErrorCode = ApiException.emailTaken;
    await app.pump(tester, location: AppRoutes.register, textScale: 2);

    await tester.enterText(find.byKey(_email), 'ana@correo.com');
    await tapVisible(tester, find.byKey(_send));

    expect(tester.takeException(), isNull);
  });
}
