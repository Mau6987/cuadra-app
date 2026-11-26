import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/domain/oauth.dart';

import '../../../helpers/app_harness.dart';

const _apple = Key('login_apple');
const _submit = Key('profile_submit');
const _terms = Key('register_terms_checkbox');

void main() {
  late AppHarness app;

  setUp(() => app = AppHarness());
  tearDown(() => app.dispose());

  /// Sign in with Apple is only on iOS (App Store rule 4.8).
  Future<void> onIos(WidgetTester tester, Future<void> Function() body) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    try {
      await body();
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  }

  Future<void> tapApple(WidgetTester tester) async {
    await app.pump(tester);
    await tapVisible(tester, find.byKey(_apple));
  }

  testWidgets('Android does not offer Apple', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await app.pump(tester);
    expect(find.byKey(_apple), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('RF-8 an account that exists signs in with Apple', (
    tester,
  ) async {
    await onIos(tester, () async {
      await tapApple(tester);

      expect(app.repository.appleTokens, ['apple-token']);
      expect(app.repository.googleTokens, isEmpty);
      expect(app.storage.tokens?.accessToken, 'access');
      expect(find.text('¿En qué país vives?'), findsOneWidget);
    });
  });

  testWidgets('RF-10 a new person gets the name Apple gave, not the token', (
    tester,
  ) async {
    await onIos(tester, () async {
      app.repository.appleResult = const OAuthRegistrationRequired(
        registrationToken: 'reg-apple',
        email: 'ana@privaterelay.appleid.com',
      );
      await tapApple(tester);

      expect(find.text('Completa tu perfil'), findsOneWidget);
      expect(find.text('ana@privaterelay.appleid.com · Apple'), findsOneWidget);
      expect(fieldText(tester, const Key('profile_first_name')), 'Ana');
      expect(fieldText(tester, const Key('profile_last_name')), 'Rojas');

      await tapVisible(tester, find.byKey(_terms));
      await tapVisible(tester, find.byKey(_submit));

      final completion = app.repository.completions.single;
      expect(completion.registrationToken, 'reg-apple');
      expect(completion.firstName, 'Ana');
      expect(completion.lastName, 'Rojas');
      expect(find.text('¿En qué país vives?'), findsOneWidget);
    });
  });

  testWidgets('RF-11 closing Apple stays on the login without an error', (
    tester,
  ) async {
    await onIos(tester, () async {
      app.apple.next = null;
      await tapApple(tester);

      expect(app.repository.appleTokens, isEmpty);
      expect(find.byType(SnackBar), findsNothing);
      expect(find.text('Entrar'), findsOneWidget);
    });
  });

  testWidgets('Apple not available says so', (tester) async {
    await onIos(tester, () async {
      app.apple.unavailable = true;
      await tapApple(tester);

      expect(
        find.text('No se pudo abrir Apple en este teléfono'),
        findsOneWidget,
      );
    });
  });

  testWidgets('a token the API refuses names Apple, not Google', (
    tester,
  ) async {
    await onIos(tester, () async {
      app.repository.oauthErrorCode = ApiException.invalidProviderToken;
      await tapApple(tester);

      expect(
        find.text('Apple no confirmó tu cuenta. Intenta de nuevo'),
        findsOneWidget,
      );
    });
  });

  testWidgets('who came with Apple deletes the account with Apple', (
    tester,
  ) async {
    await onIos(tester, () async {
      await app.pump(tester, location: AppRoutes.settingsDeleteAccount);
      await tapVisible(tester, find.byKey(const Key('delete_account_apple')));

      expect(app.repository.appleDeletionTokens, ['apple-token']);
    });
  });
}
