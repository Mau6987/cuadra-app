import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/presentation/login_screen.dart';
import 'package:moneymap_app/features/auth/presentation/sign_up_controller.dart';
import 'package:moneymap_app/features/auth/presentation/verify_email_screen.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../../helpers/app_harness.dart';
import '../../../helpers/fakes.dart';

const _firstName = Key('register_first_name');
const _lastName = Key('register_last_name');
const _password = Key('register_password');
const _confirmation = Key('register_password_confirmation');
const _terms = Key('register_terms_checkbox');
const _submit = Key('register_submit');

void main() {
  late AppHarness app;

  setUp(() => app = AppHarness());
  tearDown(() => app.dispose());

  /// A verified ana@correo.com, on "Tus datos".
  Future<void> pumpDetails(WidgetTester tester, {double textScale = 1}) async {
    await app.pump(tester, textScale: textScale);
    final controller = app.container.read(signUpControllerProvider.notifier)
      ..setEmail('ana@correo.com');
    await controller.sendLink();
    await controller.check();
    unawaited(
      app.container.read(routerProvider).push(AppRoutes.registerDetails),
    );
    await tester.pumpAndSettle();
  }

  Future<void> fillForm(
    WidgetTester tester, {
    String confirmation = 'Abcdefg12!',
    bool acceptTerms = true,
  }) async {
    await tester.enterText(find.byKey(_firstName), ' Ana ');
    await tester.enterText(find.byKey(_lastName), 'Rojas');
    await tester.enterText(find.byKey(_password), 'Abcdefg12!');
    await tester.enterText(find.byKey(_confirmation), confirmation);
    await tester.pumpAndSettle();
    if (acceptTerms) await tapVisible(tester, find.byKey(_terms));
  }

  testWidgets('RF-2f shows the verified email and every field', (tester) async {
    await pumpDetails(tester);

    expect(find.text('Tus datos'), findsOneWidget);
    expect(find.text('ana@correo.com verificado'), findsOneWidget);
    expect(find.text('Nombre'), findsOneWidget);
    expect(find.text('Apellido'), findsOneWidget);
    expect(find.text('Contraseña'), findsOneWidget);
    expect(find.text('Confirmar contraseña'), findsOneWidget);
    expect(find.text('Fecha de nacimiento'), findsNothing);
    expect(find.byKey(_terms), findsOneWidget);
    expect(isEnabled(tester, _submit), isFalse);
  });

  testWidgets('RF-3 the passwords have to match', (tester) async {
    await pumpDetails(tester);

    await fillForm(tester, confirmation: 'Abcdefg12?');
    expect(find.text('No coinciden'), findsOneWidget);
    expect(isEnabled(tester, _submit), isFalse);

    await tester.enterText(find.byKey(_confirmation), 'Abcdefg12!');
    await tester.pumpAndSettle();
    expect(find.text('Las contraseñas coinciden'), findsOneWidget);
    expect(isEnabled(tester, _submit), isTrue);
  });

  testWidgets('RF-3 "Crear cuenta" waits for the terms', (tester) async {
    await pumpDetails(tester);

    await fillForm(tester, acceptTerms: false);
    expect(isEnabled(tester, _submit), isFalse);

    await tapVisible(tester, find.byKey(_terms));
    expect(isEnabled(tester, _submit), isTrue);
  });

  testWidgets(
    'RF-5 registers with the verification, saves the session, opens onboarding',
    (tester) async {
      // Spec 001, RF-17: the preferences come from the API after signing in.
      app.preferences.saved = const UserPreferences(
        theme: AppThemePreference.dark,
      );
      await pumpDetails(tester);
      await fillForm(tester);

      await tapVisible(tester, find.byKey(_submit));

      final request = app.repository.requests.single;
      expect(request.verificationId, 'v1');
      expect(request.firstName, 'Ana');
      expect(app.storage.tokens?.accessToken, 'access');
      expect(app.container.read(themeModeProvider), ThemeMode.dark);
      expect(find.text('¿En qué país vives?'), findsOneWidget);
      expect(app.container.read(signUpControllerProvider).verification, isNull);
    },
  );

  testWidgets('an expired verification goes back to "El link expiró"', (
    tester,
  ) async {
    app.repository.errorCode = ApiException.verificationExpired;
    await pumpDetails(tester);
    await fillForm(tester);

    await tapVisible(tester, find.byKey(_submit));

    expect(find.byType(VerifyEmailScreen), findsOneWidget);
    expect(find.text('El link expiró'), findsOneWidget);
  });

  testWidgets('RF-6 email_taken opens sign-in with the email', (tester) async {
    app.repository.errorCode = ApiException.emailTaken;
    await pumpDetails(tester);
    await fillForm(tester);

    await tapVisible(tester, find.byKey(_submit));

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(fieldText(tester, const Key('login_email')), 'ana@correo.com');
  });

  testWidgets('without connection it says so and keeps the data', (
    tester,
  ) async {
    app.repository.errorCode = ApiException.network;
    await pumpDetails(tester);
    await fillForm(tester);

    await tapVisible(tester, find.byKey(_submit));

    expect(find.text('Sin conexión'), findsOneWidget);
    expect(fieldText(tester, _lastName), 'Rojas');
    expect(app.storage.tokens, isNull);
    expect(isEnabled(tester, _submit), isTrue);
  });

  testWidgets('without a verified email the route goes back to verify', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.registerDetails);

    expect(find.byType(LoginScreen), findsNothing);
    expect(find.text('Tus datos'), findsNothing);
  });

  testWidgets('renders without overflow at 200 % text in dark mode', (
    tester,
  ) async {
    app.container
        .read(preferencesProvider.notifier)
        .apply(FakeAuthRepository.session.preferences);
    await pumpDetails(tester, textScale: 2);
    await fillForm(tester, confirmation: 'otra');

    expect(tester.takeException(), isNull);
  });
}
