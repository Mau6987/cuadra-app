import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/storage/token_storage.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/presentation/login_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

void main() {
  test('sends the refresh token to POST /v1/auth/logout', () async {
    final adapter = RoutedStubAdapter({'POST /v1/auth/logout': (204, null)});

    await DioAuthRepository(stubDio(adapter)).logout('refresh-1');

    expect(adapter.sentTo('POST /v1/auth/logout'), {
      'refresh_token': 'refresh-1',
    });
  });

  group('"Cerrar sesión"', () {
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

    Future<void> logOut(WidgetTester tester) async {
      await app.pump(tester, location: AppRoutes.settings);
      await tester.scrollUntilVisible(
        find.byKey(const Key('settings_logout')),
        200,
      );
      await tapVisible(tester, find.byKey(const Key('settings_logout')));
      await tapVisible(
        tester,
        find.byKey(const Key('settings_logout_confirm')),
      );
    }

    testWidgets('ends the session on the API and on the phone', (tester) async {
      await logOut(tester);

      expect(app.repository.loggedOut, ['refresh-1']);
      expect(app.storage.tokens, isNull);
      expect(app.unlock.settings.enabled, isFalse);
      // The name stays for the greeting when it is turned on again.
      expect(app.unlock.settings.name, 'Majo');
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byKey(const Key('login_biometric')), findsNothing);
    });

    testWidgets('without connection the phone still forgets the session', (
      tester,
    ) async {
      app.repository.logoutErrorCode = ApiException.network;

      await logOut(tester);

      expect(app.storage.tokens, isNull);
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('canceling keeps the session', (tester) async {
      await app.pump(tester, location: AppRoutes.settings);
      await tester.scrollUntilVisible(
        find.byKey(const Key('settings_logout')),
        200,
      );
      await tapVisible(tester, find.byKey(const Key('settings_logout')));

      await tapVisible(tester, find.text('Cancelar'));

      expect(app.repository.loggedOut, isEmpty);
      expect(app.storage.tokens, isNotNull);
    });
  });
}
