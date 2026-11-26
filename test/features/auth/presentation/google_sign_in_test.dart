import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/domain/oauth.dart';

import '../../../helpers/app_harness.dart';

const _google = Key('login_google');
const _submit = Key('profile_submit');
const _terms = Key('register_terms_checkbox');

const _newPerson = OAuthRegistrationRequired(
  registrationToken: 'reg-1',
  email: 'ana@gmail.com',
  firstName: 'Ana',
  lastName: 'Rojas',
);

void main() {
  late AppHarness app;

  setUp(() => app = AppHarness());
  tearDown(() => app.dispose());

  Future<void> tapGoogle(WidgetTester tester) async {
    await app.pump(tester);
    await tapVisible(tester, find.byKey(_google));
  }

  testWidgets('RF-8 an account that exists signs in with Google', (
    tester,
  ) async {
    await tapGoogle(tester);

    expect(app.repository.googleTokens, ['google-id-token']);
    expect(app.storage.tokens?.accessToken, 'access');
    expect(find.text('¿En qué país vives?'), findsOneWidget);
  });

  testWidgets('RF-10 a new person completes the profile Google gave', (
    tester,
  ) async {
    app.repository.googleResult = _newPerson;
    await tapGoogle(tester);

    expect(find.text('Completa tu perfil'), findsOneWidget);
    expect(find.text('ana@gmail.com · Google'), findsOneWidget);
    expect(fieldText(tester, const Key('profile_first_name')), 'Ana');
    expect(fieldText(tester, const Key('profile_last_name')), 'Rojas');
    expect(find.byKey(const Key('profile_email')), findsNothing);
    // RF-3 of spec 001: "Crear cuenta" waits for the terms.
    expect(isEnabled(tester, _submit), isFalse);

    await tester.enterText(
      find.byKey(const Key('profile_last_name')),
      ' Quispe ',
    );
    await tapVisible(tester, find.byKey(_terms));
    await tapVisible(tester, find.byKey(_submit));

    final completion = app.repository.completions.single;
    expect(completion.registrationToken, 'reg-1');
    expect(completion.firstName, 'Ana');
    expect(completion.lastName, 'Quispe');
    expect(completion.email, isNull);
    expect(app.storage.tokens?.accessToken, 'access');
    expect(find.text('¿En qué país vives?'), findsOneWidget);
  });

  testWidgets('RF-10 without an email from Google, it asks for one', (
    tester,
  ) async {
    app.repository.googleResult = const OAuthRegistrationRequired(
      registrationToken: 'reg-1',
      firstName: 'Ana',
      lastName: 'Rojas',
    );
    await tapGoogle(tester);
    await tapVisible(tester, find.byKey(_terms));

    expect(find.byKey(const Key('profile_email')), findsOneWidget);
    await tester.enterText(find.byKey(const Key('profile_email')), 'ana@');
    await tester.pump();
    expect(isEnabled(tester, _submit), isFalse);

    await tester.enterText(
      find.byKey(const Key('profile_email')),
      ' ana@correo.com ',
    );
    await tapVisible(tester, find.byKey(_submit));

    expect(app.repository.completions.single.email, 'ana@correo.com');
  });

  testWidgets('RF-11 closing Google stays on the login without an error', (
    tester,
  ) async {
    app.google.token = null;
    await tapGoogle(tester);

    expect(app.repository.googleTokens, isEmpty);
    expect(find.byType(SnackBar), findsNothing);
    expect(isEnabled(tester, const Key('login_submit')), isFalse);
    expect(find.text('Entrar'), findsOneWidget);
  });

  testWidgets('Google not configured on this build says so', (tester) async {
    app.google.errorCode = ApiException.googleUnavailable;
    await tapGoogle(tester);

    expect(
      find.text('No se pudo abrir Google en este teléfono'),
      findsOneWidget,
    );
  });

  testWidgets('a token the API refuses asks to try again', (tester) async {
    app.repository.oauthErrorCode = ApiException.invalidProviderToken;
    await tapGoogle(tester);

    expect(
      find.text('Google no confirmó tu cuenta. Intenta de nuevo'),
      findsOneWidget,
    );
  });

  testWidgets('after 15 minutes the profile goes back to Google', (
    tester,
  ) async {
    app.repository.googleResult = _newPerson;
    await tapGoogle(tester);
    app.repository.oauthErrorCode = ApiException.invalidRegistrationToken;
    await tapVisible(tester, find.byKey(_terms));

    await tapVisible(tester, find.byKey(_submit));

    expect(
      find.text('Pasó mucho tiempo. Vuelve a entrar con Google'),
      findsOneWidget,
    );
    expect(find.byKey(_google), findsOneWidget);
  });

  testWidgets('email_required from the API asks for the email', (tester) async {
    app.repository.googleResult = _newPerson;
    await tapGoogle(tester);
    app.repository.oauthErrorCode = ApiException.emailRequired;
    await tapVisible(tester, find.byKey(_terms));

    await tapVisible(tester, find.byKey(_submit));

    expect(find.text('Escribe tu correo para crear la cuenta'), findsOneWidget);
  });

  testWidgets('Apple is not offered on Android', (tester) async {
    await app.pump(tester);

    expect(find.byKey(_google), findsOneWidget);
    expect(find.byKey(const Key('login_apple')), findsNothing);
  });

  testWidgets('Apple is offered on iOS, next to Google', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    await app.pump(tester);

    expect(find.byKey(_google), findsOneWidget);
    expect(find.byKey(const Key('login_apple')), findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('the profile renders without overflow at 200 % text', (
    tester,
  ) async {
    app.repository.googleResult = _newPerson;
    await app.pump(tester, textScale: 2);
    await tapVisible(tester, find.byKey(_google));

    expect(find.text('Completa tu perfil'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
