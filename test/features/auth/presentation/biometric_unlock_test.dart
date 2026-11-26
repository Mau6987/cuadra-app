import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/session_expired.dart';
import 'package:moneymap_app/core/storage/token_storage.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/presentation/login_screen.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';

import '../../../helpers/app_harness.dart';

void main() {
  late AppHarness app;

  setUp(() {
    app = AppHarness();
    app.onboarding.nextStatus = const OnboardingStatus(completed: true);
  });
  tearDown(() => app.dispose());

  /// A phone where the user already turned the unlock on.
  void savedSession({BiometricKind kind = BiometricKind.fingerprint}) {
    app.biometrics.kind = kind;
    app.storage.tokens = const AuthTokens(
      accessToken: 'access',
      refreshToken: 'refresh',
    );
    app.unlock.settings = const UnlockSettings(
      enabled: true,
      name: 'Majo',
      email: 'majo@demo.com',
    );
  }

  Future<void> logIn(WidgetTester tester) async {
    await tester.enterText(
      find.byKey(const Key('login_email')),
      'majo@demo.com',
    );
    await tester.enterText(
      find.byKey(const Key('login_password')),
      'clave-larga-123',
    );
    await tester.pump();
    // The button keeps spinning under the question, so nothing settles:
    // pump a few frames instead.
    await tester.ensureVisible(find.byKey(const Key('login_submit')));
    await tester.tap(find.byKey(const Key('login_submit')));
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('RF-13 asks once after a sign-in and saves the name', (
    tester,
  ) async {
    app.biometrics.kind = BiometricKind.face;
    await app.pump(tester);

    await logIn(tester);
    expect(
      find.text('¿La próxima vez entras con tu rostro o tu huella?'),
      findsOneWidget,
    );
    expect(
      find.text(
        'Tu teléfono verifica que eres tú. '
        'MoneyMap nunca ve ni guarda tu biometría.',
      ),
      findsOneWidget,
    );
    expect(find.text('Activar rostro'), findsOneWidget);
    await tester.tap(find.byKey(const Key('unlock_offer_enable')));
    await tester.pumpAndSettle();

    expect(app.unlock.settings.enabled, isTrue);
    expect(app.unlock.settings.name, 'Majo');
    expect(app.unlock.settings.email, 'majo@demo.com');
    expect(find.byKey(const Key('map_list')), findsOneWidget);
  });

  testWidgets('RF-13 after "Ahora no" it is offered on the next sign-in', (
    tester,
  ) async {
    app.biometrics.kind = BiometricKind.fingerprint;
    await app.pump(tester);
    await logIn(tester);
    expect(find.text('Activar huella'), findsOneWidget);
    await tester.tap(find.byKey(const Key('unlock_offer_later')));
    await tester.pumpAndSettle();
    expect(app.unlock.settings.enabled, isFalse);

    // Signs out by losing the session and comes back with the password.
    app.storage.tokens = null;
    app.container.read(routerProvider).go(AppRoutes.login);
    await tester.pumpAndSettle();
    await logIn(tester);

    expect(find.byKey(const Key('unlock_offer_enable')), findsOneWidget);
  });

  testWidgets('RF-13 a phone without face or fingerprint does not ask', (
    tester,
  ) async {
    await app.pump(tester);
    await logIn(tester);
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('unlock_offer_enable')), findsNothing);
    expect(find.byKey(const Key('map_list')), findsOneWidget);
  });

  testWidgets('RF-14 RF-15 opens with "Hola, Majo" and goes in', (
    tester,
  ) async {
    savedSession();

    await app.pump(tester);

    expect(app.biometrics.asked, 1);
    expect(find.byKey(const Key('map_list')), findsOneWidget);
  });

  testWidgets('RF-16 RF-17 a failed check stays, then the password', (
    tester,
  ) async {
    savedSession(kind: BiometricKind.face);
    app.biometrics.passes = false;

    await app.pump(tester);

    expect(find.text('Hola, Majo'), findsOneWidget);
    expect(
      find.text('Validado por tu teléfono · no guardamos biometría'),
      findsOneWidget,
    );
    expect(find.text('Usar rostro'), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('unlock_retry')));
    expect(app.biometrics.asked, 2);

    await tapVisible(tester, find.byKey(const Key('unlock_password')));

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(fieldText(tester, const Key('login_email')), 'majo@demo.com');
    // RF-18: the login offers the unlock again, without opening it alone.
    expect(find.byKey(const Key('login_biometric')), findsOneWidget);
    expect(app.biometrics.asked, 2);
  });

  testWidgets('RF-18 no button without the unlock on', (tester) async {
    app.biometrics.kind = BiometricKind.fingerprint;
    await app.pump(tester);

    expect(find.byKey(const Key('login_biometric')), findsNothing);
  });

  testWidgets('BUG-053 a saved session without the unlock opens directly', (
    tester,
  ) async {
    app.biometrics.kind = BiometricKind.fingerprint;
    app.storage.tokens = const AuthTokens(
      accessToken: 'access',
      refreshToken: 'refresh',
    );

    await app.pump(tester);

    expect(find.byType(LoginScreen), findsNothing);
    expect(app.biometrics.asked, 0);
  });

  testWidgets('BUG-053 without saved tokens it stays on the login', (
    tester,
  ) async {
    await app.pump(tester);

    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('a removed fingerprint falls back to the login', (tester) async {
    savedSession();
    app.biometrics.kind = null;

    await app.pump(tester);

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(app.biometrics.asked, 0);
  });

  testWidgets('RF-20 an expired session turns the unlock off', (tester) async {
    savedSession();
    await app.pump(tester);

    app.container.read(sessionExpiredProvider.notifier).notify();
    await tester.pumpAndSettle();

    expect(app.unlock.settings.enabled, isFalse);
    expect(find.byKey(const Key('login_biometric')), findsNothing);
  });

  testWidgets('renders without overflow at 200 % text', (tester) async {
    savedSession();
    app.biometrics.passes = false;

    await app.pump(tester, location: AppRoutes.unlock, textScale: 2);

    expect(tester.takeException(), isNull);
  });
}
