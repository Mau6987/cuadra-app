import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/presentation/forgot_password_screen.dart';
import 'package:moneymap_app/features/settings/data/profile_repository.dart';
import 'package:moneymap_app/features/settings/domain/profile.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

void main() {
  group('profile', () {
    final ana = Profile.fromJson(const {
      'email': 'ana@demo.com',
      'first_name': 'Ana',
      'last_name': 'López',
      'display_name': 'Ana',
      'city': 'La Paz',
      'occupation': 'employee',
    });

    test('RF-11 sends only what changed; an emptied field clears it', () {
      final edited = Profile(
        email: ana.email,
        firstName: 'Ana',
        lastName: 'López',
        displayName: 'Anita',
        city: ' ',
        occupation: Occupation.student,
      );

      expect(edited.changesFrom(ana), {
        'display_name': 'Anita',
        'city': null,
        'occupation': 'student',
      });
    });

    test('RF-11 PATCH /v1/me answers the saved profile', () async {
      final adapter = RoutedStubAdapter({
        'PATCH /v1/me': (
          200,
          {'email': 'ana@demo.com', 'first_name': 'Ana', 'last_name': 'L'},
        ),
      });

      final saved = await DioProfileRepository(stubDio(adapter))
          .update({'last_name': 'L'});

      expect(adapter.sentTo('PATCH /v1/me'), {'last_name': 'L'});
      expect(saved.initials, 'AL');
    });
  });

  group('screens', () {
    late AppHarness app;

    setUp(() => app = AppHarness());
    tearDown(() => app.dispose());

    testWidgets('RF-10 shows the profile and the ways into each part', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settings);

      expect(find.text('Ana López'), findsOneWidget);
      expect(find.text('ana@demo.com'), findsOneWidget);
      expect(find.text('AL'), findsOneWidget);
      for (final id in ['personalization', 'accounts', 'categories']) {
        expect(find.byKey(Key('settings_tile_$id')), findsOneWidget);
      }
    });

    testWidgets('RF-11 edits the profile and saves only the change', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settings);
      await tapVisible(tester, find.byKey(const Key('settings_profile')));

      await tester.enterText(
        find.byKey(const Key('profile_display_name')),
        'Anita',
      );
      await tapVisible(tester, find.byKey(const Key('profile_save')));

      expect(app.profile.updates.single, {'display_name': 'Anita'});
      expect(find.byKey(const Key('settings_profile')), findsOneWidget);
    });

    testWidgets('RF-11 the names cannot stay empty', (tester) async {
      await app.pump(tester, location: AppRoutes.settingsProfile);

      await tester.enterText(find.byKey(const Key('profile_first_name')), '');
      await tester.pumpAndSettle();

      expect(find.text('Este dato es obligatorio'), findsOneWidget);
      await tapVisible(tester, find.byKey(const Key('profile_save')));
      expect(app.profile.updates, isEmpty);
    });

    testWidgets('"Contraseña" opens the recovery with the email written', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settings);

      await tapVisible(tester, find.byKey(const Key('settings_password')));

      expect(find.byType(ForgotPasswordScreen), findsOneWidget);
      expect(find.text('ana@demo.com'), findsOneWidget);
    });

    testWidgets('"Rostro o huella" turns the unlock on after checking it', (
      tester,
    ) async {
      app.biometrics.kind = BiometricKind.fingerprint;
      await app.pump(tester, location: AppRoutes.settings);

      await tapVisible(tester, find.byType(Switch));

      expect(app.biometrics.asked, 1);
      expect((await app.unlock.read()).enabled, isTrue);
    });

    testWidgets('without a face or fingerprint the row is hidden', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settings);

      expect(find.byKey(const Key('settings_biometric')), findsNothing);
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(tester, location: AppRoutes.settings, textScale: 2);
      expect(tester.takeException(), isNull);

      await app.pump(tester, location: AppRoutes.settingsProfile, textScale: 2);
      expect(tester.takeException(), isNull);
    });
  });
}
