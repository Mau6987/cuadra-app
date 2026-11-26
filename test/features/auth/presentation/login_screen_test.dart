import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/app.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/storage/token_storage.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/presentation/register_screen.dart';
import 'package:moneymap_app/features/onboarding/data/onboarding_repository.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../../helpers/fakes.dart';

const _email = Key('login_email');
const _password = Key('login_password');
const _submit = Key('login_submit');

void main() {
  late FakeAuthRepository repository;
  late FakeOnboardingRepository onboarding;
  late InMemoryTokenStorage storage;
  late ProviderContainer container;

  setUp(() {
    repository = FakeAuthRepository();
    // A user who already finished the onboarding: login opens the Map.
    onboarding = FakeOnboardingRepository()
      ..nextStatus = const OnboardingStatus(completed: true);
    storage = InMemoryTokenStorage();
    container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(repository),
        onboardingRepositoryProvider.overrideWithValue(onboarding),
        tokenStorageProvider.overrideWithValue(storage),
        unlockStoreProvider.overrideWithValue(InMemoryUnlockStore()),
        biometricAuthProvider.overrideWithValue(FakeBiometricAuth()),
      ],
    );
  });

  tearDown(() => container.dispose());

  Future<void> pumpApp(
    WidgetTester tester, {
    String? location,
    double textScale = 1,
  }) async {
    tester.view.physicalSize = const Size(375, 667);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MoneyMapApp(),
      ),
    );
    if (location != null) container.read(routerProvider).go(location);
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  String fieldText(WidgetTester tester, Key key) => tester
      .widget<EditableText>(
        find.descendant(
          of: find.byKey(key),
          matching: find.byType(EditableText),
        ),
      )
      .controller
      .text;

  bool submitEnabled(WidgetTester tester) =>
      tester.widget<FilledButton>(find.byKey(_submit)).onPressed != null;

  Future<void> fillAndSubmit(WidgetTester tester) async {
    await tester.enterText(find.byKey(_email), 'ana@correo.com');
    await tester.enterText(find.byKey(_password), 'secreta123');
    await tester.pump();
    await tapVisible(tester, find.byKey(_submit));
  }

  testWidgets('RF-1 opens on sign-in without a session', (tester) async {
    await pumpApp(tester);

    expect(find.text('MoneyMap'), findsOneWidget);
    expect(find.text('Your money. Mapped.'), findsOneWidget);
    expect(find.byKey(_email), findsOneWidget);
    expect(find.byKey(_password), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
    expect(find.text('o continúa con'), findsOneWidget);
    expect(find.text('Google'), findsOneWidget);
    // Tests run as Android: Apple is offered only on iOS.
    expect(find.text('Apple'), findsNothing);
    expect(find.text('Crear cuenta'), findsOneWidget);
  });

  testWidgets('RF-2 prefills the email and focuses the password', (
    tester,
  ) async {
    await pumpApp(tester, location: '/login?email=ana%40correo.com');

    expect(fieldText(tester, _email), 'ana@correo.com');
    final password = tester.widget<EditableText>(
      find.descendant(
        of: find.byKey(_password),
        matching: find.byType(EditableText),
      ),
    );
    expect(password.focusNode.hasFocus, isTrue);

    await tester.enterText(find.byKey(_password), 'secreta123');
    await tester.pump();
    expect(submitEnabled(tester), isTrue);
  });

  testWidgets('RF-3 keeps "Entrar" disabled until email and password', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(submitEnabled(tester), isFalse);

    await tester.enterText(find.byKey(_email), 'ana@correo');
    await tester.enterText(find.byKey(_password), 'secreta123');
    await tester.pump();
    expect(submitEnabled(tester), isFalse);

    await tester.enterText(find.byKey(_email), 'ana@correo.com');
    await tester.pump();
    expect(submitEnabled(tester), isTrue);
  });

  testWidgets('RF-4 saves the tokens, applies preferences and opens home', (
    tester,
  ) async {
    await pumpApp(tester);

    await fillAndSubmit(tester);

    expect(repository.loginRequests.single.email, 'ana@correo.com');
    expect(storage.tokens?.accessToken, 'access');
    expect(container.read(themeModeProvider), ThemeMode.dark);
    expect(find.byKey(const Key('map_list')), findsOneWidget);
  });

  testWidgets('spec 007 RF-10 resumes an unfinished onboarding after login', (
    tester,
  ) async {
    onboarding.nextStatus = const OnboardingStatus(
      completed: false,
      mainCurrency: 'BOB',
    );
    await pumpApp(tester);

    await fillAndSubmit(tester);

    expect(find.text('¿Dónde está tu dinero?'), findsOneWidget);
  });

  testWidgets('RF-5 wrong credentials clear the password, keep the email', (
    tester,
  ) async {
    repository.errorCode = ApiException.invalidCredentials;
    await pumpApp(tester);

    await fillAndSubmit(tester);

    expect(find.text('Correo o contraseña incorrectos'), findsOneWidget);
    expect(fieldText(tester, _email), 'ana@correo.com');
    expect(fieldText(tester, _password), isEmpty);
    expect(submitEnabled(tester), isFalse);
    expect(storage.tokens, isNull);
  });

  testWidgets('RF-6 explains too_many_requests', (tester) async {
    repository.errorCode = ApiException.tooManyRequests;
    await pumpApp(tester);

    await fillAndSubmit(tester);

    expect(
      find.text('Demasiados intentos. Espera un momento e intenta de nuevo'),
      findsOneWidget,
    );
  });

  testWidgets('without connection it says so and keeps the data', (
    tester,
  ) async {
    repository.errorCode = ApiException.network;
    await pumpApp(tester);

    await fillAndSubmit(tester);

    expect(find.text('Sin conexión'), findsOneWidget);
    expect(fieldText(tester, _password), 'secreta123');
    expect(submitEnabled(tester), isTrue);
  });

  testWidgets('RF-7 "Crear cuenta" opens registration and back returns', (
    tester,
  ) async {
    await pumpApp(tester);

    await tapVisible(tester, find.byKey(const Key('login_create_account')));
    expect(find.byType(RegisterScreen), findsOneWidget);

    await tester.tap(find.byTooltip('Atrás'));
    await tester.pumpAndSettle();
    expect(find.byKey(_email), findsOneWidget);
  });

  testWidgets('renders without overflow at 200 % text in dark mode', (
    tester,
  ) async {
    container
        .read(preferencesProvider.notifier)
        .apply(FakeAuthRepository.session.preferences);
    repository.errorCode = ApiException.tooManyRequests;
    await pumpApp(tester, textScale: 2);

    await fillAndSubmit(tester);

    expect(tester.takeException(), isNull);
  });
}
