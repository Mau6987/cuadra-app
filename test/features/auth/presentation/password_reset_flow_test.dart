import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/demo/demo_mode.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../../helpers/app_harness.dart';

const _forgot = Key('login_forgot_password');
const _email = Key('reset_email');
const _send = Key('reset_send_code');
const _code = Key('reset_code');
const _verify = Key('reset_verify');
const _resend = Key('reset_resend');
const _password = Key('reset_password');
const _confirmation = Key('reset_password_confirmation');
const _save = Key('reset_save');

void main() {
  late AppHarness app;

  setUp(() => app = AppHarness());
  tearDown(() => app.dispose());

  Future<void> openFromLogin(WidgetTester tester, {String? email}) async {
    await app.pump(tester);
    if (email != null) {
      await tester.enterText(find.byKey(const Key('login_email')), email);
      await tester.pump();
    }
    await tapVisible(tester, find.byKey(_forgot));
  }

  Future<void> toCheck(WidgetTester tester) async {
    await openFromLogin(tester, email: 'ana@correo.com');
    await tapVisible(tester, find.byKey(_send));
  }

  Future<void> typeCode(WidgetTester tester, {String code = '123456'}) async {
    await tester.enterText(find.byKey(_code), code);
    await tester.pump();
    await tapVisible(tester, find.byKey(_verify));
  }

  Future<void> toNewPassword(WidgetTester tester) async {
    await toCheck(tester);
    await typeCode(tester);
  }

  Future<void> typeNewPassword(WidgetTester tester) async {
    await tester.enterText(find.byKey(_password), 'Abcdefg12!');
    await tester.enterText(find.byKey(_confirmation), 'Abcdefg12!');
    await tester.pump();
  }

  testWidgets('RF-1 "¿Olvidaste tu contraseña?" opens with the login email', (
    tester,
  ) async {
    await openFromLogin(tester, email: 'ana@correo.com');

    expect(find.text('¿Olvidaste tu contraseña?'), findsOneWidget);
    expect(fieldText(tester, _email), 'ana@correo.com');
    expect(isEnabled(tester, _send), isTrue);
  });

  testWidgets('RF-2 "Enviar código" waits for a valid email', (tester) async {
    await openFromLogin(tester);

    expect(isEnabled(tester, _send), isFalse);
    await tester.enterText(find.byKey(_email), 'ana@');
    await tester.pump();
    expect(isEnabled(tester, _send), isFalse);

    await tester.enterText(find.byKey(_email), ' ana@correo.com ');
    await tapVisible(tester, find.byKey(_send));

    expect(app.passwordReset.startedEmails, ['ana@correo.com']);
    expect(find.text('Revisa tu correo'), findsOneWidget);
    expect(find.text('ana@correo.com'), findsOneWidget);
    expect(find.byKey(_code), findsOneWidget);
    expect(find.text('Modo demo: el código es 123456'), findsNothing);
    expect(
      find.text(
        'Si tu correo tiene una cuenta, te enviaremos un código de 6 '
        'dígitos. Vence en 30 min',
      ),
      findsOneWidget,
    );
  });

  testWidgets('demo mode shows the code on the screen', (tester) async {
    final demoApp = AppHarness(
      extraOverrides: [demoModeProvider.overrideWithValue(true)],
    );
    addTearDown(demoApp.dispose);

    await demoApp.pump(tester);
    await tester.enterText(
      find.byKey(const Key('login_email')),
      'ana@correo.com',
    );
    await tapVisible(tester, find.byKey(_forgot));
    await tapVisible(tester, find.byKey(_send));

    expect(find.text('Modo demo: el código es 123456'), findsOneWidget);
  });

  testWidgets('RF-3 a wrong code is refused at "Verificar código" and the '
      'field starts over', (tester) async {
    await toCheck(tester);
    await typeCode(tester, code: '000000');

    // The API checked it: no password screen with a wrong code.
    expect(app.passwordReset.verifiedCodes, ['000000']);
    expect(app.passwordReset.confirmedCodes, isEmpty);
    expect(find.text('Crea tu nueva contraseña'), findsNothing);
    expect(find.text('Revisa tu correo'), findsOneWidget);
    expect(
      find.text('El código no coincide o ya venció. Pídelo de nuevo'),
      findsOneWidget,
    );
    expect(fieldText(tester, _code), '');
    expect(isEnabled(tester, _verify), isFalse);
  });

  testWidgets('RF-3 the right code is checked and then sent again to save', (
    tester,
  ) async {
    await toNewPassword(tester);

    expect(app.passwordReset.verifiedCodes, ['123456']);
    expect(find.text('Crea tu nueva contraseña'), findsOneWidget);
    await typeNewPassword(tester);
    await tapVisible(tester, find.byKey(_save));

    expect(app.passwordReset.confirmedCodes, ['123456']);
    expect(app.passwordReset.savedPasswords, ['Abcdefg12!']);
  });

  testWidgets('RF-3 a code that expires before saving sends back to the code', (
    tester,
  ) async {
    await toNewPassword(tester);
    // It ran out (or a new one was asked) between verify and confirm.
    app.passwordReset.codeRejected = true;
    await typeNewPassword(tester);

    await tapVisible(tester, find.byKey(_save));

    expect(find.text('Revisa tu correo'), findsOneWidget);
    expect(
      find.text('El código no coincide o ya venció. Pídelo de nuevo'),
      findsOneWidget,
    );
  });

  testWidgets('RF-4 "Reenviar código" waits a minute between sends', (
    tester,
  ) async {
    await toCheck(tester);

    expect(find.text('Reenviar en 1:00'), findsOneWidget);
    expect(isEnabled(tester, _resend), isFalse);

    app.now = app.now.add(const Duration(minutes: 1));
    await tester.pump(const Duration(seconds: 1));
    await tapVisible(tester, find.byKey(_resend));

    expect(app.passwordReset.resends, 1);
    expect(find.text('Código reenviado'), findsOneWidget);
    expect(find.textContaining('Vence en 30 min'), findsOneWidget);
  });

  testWidgets('RF-5 the new password follows the sign-up rules', (
    tester,
  ) async {
    await toNewPassword(tester);

    expect(find.text('Crea tu nueva contraseña'), findsOneWidget);
    expect(
      find.text(
        'Al guardarla, se cerrará tu sesión en los otros '
        'dispositivos',
      ),
      findsOneWidget,
    );
    expect(isEnabled(tester, _save), isFalse);

    await tester.enterText(find.byKey(_password), 'Abcdefg12!');
    await tester.enterText(find.byKey(_confirmation), 'Abcdefg12?');
    await tester.pump();
    expect(find.text('No coinciden'), findsOneWidget);
    expect(isEnabled(tester, _save), isFalse);

    await tester.enterText(find.byKey(_confirmation), 'Abcdefg12!');
    await tester.pump();
    expect(find.text('Las contraseñas coinciden'), findsOneWidget);
    expect(isEnabled(tester, _save), isTrue);
  });

  testWidgets('RF-5 a password under 8 characters is too short', (
    tester,
  ) async {
    await toNewPassword(tester);

    await tester.enterText(find.byKey(_password), 'abc');
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pumpAndSettle();

    expect(find.text('Usa al menos 8 caracteres'), findsOneWidget);
    expect(isEnabled(tester, _save), isFalse);
  });

  testWidgets('RF-6 saves it and signs in with the email written', (
    tester,
  ) async {
    await toNewPassword(tester);
    await typeNewPassword(tester);

    await tapVisible(tester, find.byKey(_save));

    expect(app.passwordReset.confirmedCodes, ['123456']);
    expect(app.passwordReset.savedPasswords, ['Abcdefg12!']);
    expect(find.text('Contraseña actualizada'), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('reset_sign_in')));

    expect(fieldText(tester, const Key('login_email')), 'ana@correo.com');
  });

  testWidgets('RF-7 without connection keeps the email', (tester) async {
    await openFromLogin(tester, email: 'ana@correo.com');
    app.passwordReset.errorCode = ApiException.network;

    await tapVisible(tester, find.byKey(_send));

    expect(find.text('Sin conexión'), findsOneWidget);
    expect(fieldText(tester, _email), 'ana@correo.com');
  });

  testWidgets('RF-8 too many attempts says so and waits', (tester) async {
    await toCheck(tester);
    app.now = app.now.add(const Duration(minutes: 1));
    await tester.pump(const Duration(seconds: 1));
    app.passwordReset.errorCode = ApiException.tooManyRequests;
    app.passwordReset.retryAfter = const Duration(seconds: 60);

    await tapVisible(tester, find.byKey(_resend));

    expect(
      find.text(
        'Demasiados intentos. Espera un momento e intenta de '
        'nuevo',
      ),
      findsOneWidget,
    );
    expect(find.text('Reenviar en 1:00'), findsOneWidget);
  });

  testWidgets('"Cambiar correo" goes back with the email kept', (tester) async {
    await toCheck(tester);

    await tapVisible(tester, find.byKey(const Key('reset_change_email')));

    expect(find.text('¿Olvidaste tu contraseña?'), findsOneWidget);
    expect(fieldText(tester, _email), 'ana@correo.com');
  });

  for (final screen in ['email', 'check', 'new password', 'done']) {
    testWidgets('$screen renders without overflow at 200 % text in dark '
        'mode', (tester) async {
      app.container
          .read(preferencesProvider.notifier)
          .apply(const UserPreferences(theme: AppThemePreference.dark));
      await app.pump(tester, textScale: 2);
      await tester.enterText(
        find.byKey(const Key('login_email')),
        'ana@correo.com',
      );
      await tapVisible(tester, find.byKey(_forgot));
      if (screen != 'email') await tapVisible(tester, find.byKey(_send));
      if (screen == 'new password' || screen == 'done') {
        await typeCode(tester);
      }
      if (screen == 'done') {
        await typeNewPassword(tester);
        await tapVisible(tester, find.byKey(_save));
      }

      expect(tester.takeException(), isNull);
    });
  }
}
