import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/storage/token_storage.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/presentation/login_screen.dart';
import 'package:moneymap_app/features/settings/presentation/delete_account_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

void main() {
  const scheduled = {'deletion_scheduled_at': '2026-11-21T14:03:22.511Z'};

  test('sends the password to POST /v1/me/deletion', () async {
    final adapter = RoutedStubAdapter({
      'POST /v1/me/deletion': (202, scheduled),
    });

    final when = await DioAuthRepository(stubDio(adapter))
        .requestDeletion(password: 'clave-larga-123');

    expect(adapter.sentTo('POST /v1/me/deletion'), {
      'password': 'clave-larga-123',
    });
    expect(when.toUtc(), DateTime.utc(2026, 11, 21, 14, 3, 22, 511));
  });

  test('or Google with a fresh id_token', () async {
    final adapter = RoutedStubAdapter({
      'POST /v1/me/deletion': (202, scheduled),
    });

    await DioAuthRepository(stubDio(adapter))
        .requestDeletion(googleIdToken: 'fresh-token');

    expect(adapter.sentTo('POST /v1/me/deletion'), {
      'provider': 'google',
      'id_token': 'fresh-token',
    });
  });

  group('"Eliminar cuenta"', () {
    late AppHarness app;

    setUp(() {
      app = AppHarness();
      app.storage.tokens = const AuthTokens(
        accessToken: 'access',
        refreshToken: 'refresh-1',
      );
      app.unlock.settings = const UnlockSettings(
        enabled: true,
        name: 'Majo',
        email: 'majo@demo.com',
      );
    });
    tearDown(() => app.dispose());

    testWidgets('opens from Ajustes and explains the 30 days', (tester) async {
      await app.pump(tester, location: AppRoutes.settings);
      await tester.scrollUntilVisible(
        find.byKey(const Key('settings_delete_account')),
        100,
      );
      await tapVisible(
        tester,
        find.byKey(const Key('settings_delete_account')),
      );

      expect(find.byType(DeleteAccountScreen), findsOneWidget);
      expect(find.textContaining('se borran en 30 días'), findsOneWidget);
      expect(
        find.text(
          'Si vuelves a entrar antes de esa fecha, el borrado se cancela.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('with the password: forgets the session and says when', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settingsDeleteAccount);
      await tapVisible(tester, find.byKey(const Key('delete_account_confirm')));
      expect(app.repository.deletionRequests, isEmpty);

      await tester.enterText(
        find.byKey(const Key('delete_account_password')),
        'clave-larga-123',
      );
      await tester.pumpAndSettle();
      await tapVisible(tester, find.byKey(const Key('delete_account_confirm')));

      expect(app.repository.deletionRequests.single, ('clave-larga-123', null));
      expect(find.text('Tu cuenta se borrará el 14 de noviembre'), findsOne);
      await tapVisible(tester, find.byKey(const Key('delete_account_done')));

      // The API closed every session: logout is not called.
      expect(app.repository.loggedOut, isEmpty);
      expect(app.storage.tokens, isNull);
      expect(app.unlock.settings.enabled, isFalse);
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('a wrong password keeps the session', (tester) async {
      app.repository.deletionErrorCode = ApiException.reauthenticationFailed;
      await app.pump(tester, location: AppRoutes.settingsDeleteAccount);
      await tester.enterText(
        find.byKey(const Key('delete_account_password')),
        'otra',
      );
      await tester.pumpAndSettle();
      await tapVisible(tester, find.byKey(const Key('delete_account_confirm')));

      expect(find.text('La contraseña no coincide'), findsOneWidget);
      expect(app.storage.tokens, isNotNull);
      expect(find.byType(DeleteAccountScreen), findsOneWidget);
    });

    testWidgets('with Google: a fresh token goes to the API', (tester) async {
      app.google.token = 'fresh-token';
      await app.pump(tester, location: AppRoutes.settingsDeleteAccount);
      await tapVisible(tester, find.byKey(const Key('delete_account_google')));

      expect(app.repository.deletionRequests.single, (null, 'fresh-token'));
      await tapVisible(tester, find.byKey(const Key('delete_account_done')));
      expect(app.storage.tokens, isNull);
    });

    testWidgets('closing Google is not an error', (tester) async {
      app.google.token = null;
      await app.pump(tester, location: AppRoutes.settingsDeleteAccount);
      await tapVisible(tester, find.byKey(const Key('delete_account_google')));

      expect(app.repository.deletionRequests, isEmpty);
      expect(find.byKey(const Key('delete_account_error')), findsNothing);
    });

    testWidgets('without connection says so and keeps the session', (
      tester,
    ) async {
      app.repository.deletionErrorCode = ApiException.network;
      await app.pump(tester, location: AppRoutes.settingsDeleteAccount);
      await tester.enterText(
        find.byKey(const Key('delete_account_password')),
        'clave-larga-123',
      );
      await tester.pumpAndSettle();
      await tapVisible(tester, find.byKey(const Key('delete_account_confirm')));

      expect(find.text('Sin conexión'), findsOneWidget);
      expect(app.storage.tokens, isNotNull);
    });

    testWidgets('fits a small phone with large text', (tester) async {
      await app.pump(
        tester,
        location: AppRoutes.settingsDeleteAccount,
        textScale: 2,
      );

      expect(tester.takeException(), isNull);
    });
  });
}
