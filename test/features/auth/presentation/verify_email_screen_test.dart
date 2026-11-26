import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/domain/email_verification.dart';
import 'package:moneymap_app/features/auth/presentation/register_details_screen.dart';
import 'package:moneymap_app/features/auth/presentation/register_screen.dart';
import 'package:moneymap_app/features/auth/presentation/sign_up_controller.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../../helpers/app_harness.dart';
import '../../../helpers/fakes.dart';

const _continue = Key('verify_continue');
const _resend = Key('verify_resend');

void main() {
  late AppHarness app;

  setUp(() => app = AppHarness());
  tearDown(() => app.dispose());

  /// The user leaves for the mail app and comes back.
  Future<void> goToMailAndBack(WidgetTester tester) async {
    [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ].forEach(tester.binding.handleAppLifecycleStateChanged);
    await tester.pumpAndSettle();
  }

  /// Sends the link for ana@correo.com and lands on "Revisa tu correo".
  Future<void> pumpVerify(WidgetTester tester, {double textScale = 1}) async {
    await app.pump(tester, textScale: textScale);
    final controller = app.container.read(signUpControllerProvider.notifier)
      ..setEmail('ana@correo.com');
    await controller.sendLink();
    unawaited(
      app.container.read(routerProvider).push(AppRoutes.registerVerify),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('RF-2b shows the email and when the link expires', (
    tester,
  ) async {
    await pumpVerify(tester);

    expect(find.text('Revisa tu correo'), findsOneWidget);
    expect(find.text('El link vence en 5 min'), findsOneWidget);
    expect(find.text('ana@correo.com'), findsOneWidget);
    expect(find.text('Ya verifiqué · Continuar'), findsOneWidget);
    expect(find.text('Cambiar correo'), findsOneWidget);
  });

  testWidgets('RF-2c resending waits a minute, counting down', (tester) async {
    await pumpVerify(tester);

    expect(find.text('Reenviar en 1:00'), findsOneWidget);
    expect(isEnabled(tester, _resend), isFalse);

    app.now = app.now.add(const Duration(seconds: 61));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Reenviar link'), findsOneWidget);

    await tapVisible(tester, find.byKey(_resend));
    expect(app.repository.resends, 1);
    expect(find.text('Link reenviado'), findsOneWidget);
    expect(find.text('Toca el link que te enviamos'), findsOneWidget);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.text('Link reenviado'), findsNothing);
  });

  testWidgets('RF-2c a Retry-After from the API restarts the countdown', (
    tester,
  ) async {
    await pumpVerify(tester);
    app.now = app.now.add(const Duration(seconds: 61));
    await tester.pump(const Duration(seconds: 1));
    app.repository
      ..verificationErrorCode = ApiException.tooManyRequests
      ..retryAfter = const Duration(seconds: 30);

    await tapVisible(tester, find.byKey(_resend));

    expect(find.text('Reenviar en 0:30'), findsOneWidget);
  });

  testWidgets(
    'RF-2d "Ya verifiqué" with the link unopened: "Aún no lo vemos"',
    (tester) async {
      app.repository.checkStatus = EmailVerificationStatus.pending;
      await pumpVerify(tester);

      await tapVisible(tester, find.byKey(_continue));

      expect(find.text('Aún no lo vemos'), findsOneWidget);
      expect(find.text('Abre el link desde tu correo'), findsOneWidget);

      await tapVisible(tester, find.byKey(const Key('auth_back')));
      expect(find.text('Revisa tu correo'), findsOneWidget);
    },
  );

  testWidgets('RF-2d an expired link offers a new one', (tester) async {
    app.repository.checkStatus = EmailVerificationStatus.expired;
    await pumpVerify(tester);

    await tapVisible(tester, find.byKey(_continue));

    expect(find.text('El link expiró'), findsOneWidget);
    expect(find.text('Dura 5 minutos. Pide otro.'), findsOneWidget);
    expect(find.byKey(const Key('verify_send_new')), findsOneWidget);
  });

  testWidgets('RF-2e verified: "Continuar" opens "Tus datos"', (tester) async {
    await pumpVerify(tester);

    await tapVisible(tester, find.byKey(_continue));
    expect(find.text('Correo verificado'), findsOneWidget);
    expect(find.text('Ya puedes crear tu cuenta'), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('verify_verified_continue')));
    expect(find.byType(RegisterDetailsScreen), findsOneWidget);
  });

  testWidgets('coming back to the app checks by itself', (tester) async {
    await pumpVerify(tester);

    await goToMailAndBack(tester);

    expect(app.repository.checks, 1);
    expect(find.text('Correo verificado'), findsOneWidget);
  });

  testWidgets('a silent check of an unopened link stays quiet', (tester) async {
    app.repository.checkStatus = EmailVerificationStatus.pending;
    await pumpVerify(tester);

    await goToMailAndBack(tester);

    expect(find.text('Revisa tu correo'), findsOneWidget);
  });

  testWidgets('"Cambiar correo" goes back with the email typed', (
    tester,
  ) async {
    await pumpVerify(tester);

    await tapVisible(tester, find.byKey(const Key('verify_change_email')));

    expect(find.byType(RegisterScreen), findsOneWidget);
    expect(fieldText(tester, const Key('register_email')), 'ana@correo.com');
  });

  testWidgets('a verification the API no longer has starts over', (
    tester,
  ) async {
    await pumpVerify(tester);
    app.repository.verificationErrorCode = ApiException.notFound;

    await tapVisible(tester, find.byKey(_continue));

    expect(find.text('Vuelve a verificar tu correo'), findsOneWidget);
    expect(find.byType(RegisterScreen), findsOneWidget);
  });

  testWidgets('without a link sent the route goes back to the email', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.registerVerify);

    expect(find.byType(RegisterScreen), findsOneWidget);
  });

  testWidgets('renders without overflow at 200 % text in dark mode', (
    tester,
  ) async {
    app.container
        .read(preferencesProvider.notifier)
        .apply(FakeAuthRepository.session.preferences);
    await pumpVerify(tester, textScale: 2);

    expect(tester.takeException(), isNull);
  });
}
