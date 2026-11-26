import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/app.dart';
import 'package:moneymap_app/app/demo_overrides.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';

import '../helpers/app_harness.dart';
import '../helpers/fakes.dart';

/// The main screens on a small phone (375 × 667), light and dark, with the
/// demo data. They are reviewed by hand when they change, never regenerated
/// to make a failure go away (engineering §2.8):
///   flutter test test/goldens --update-goldens
void main() {
  Future<void> openMap(WidgetTester tester, Brightness brightness) async {
    tester.view.physicalSize = const Size(375, 667);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.platformBrightnessTestValue = brightness;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...demoOverrides(),
          biometricAuthProvider.overrideWithValue(FakeBiometricAuth()),
          clockProvider.overrideWithValue(() => DateTime(2026, 10, 15, 10)),
        ],
        child: const MoneyMapApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('login_email')),
      'ana@demo.com',
    );
    await tester.enterText(
      find.byKey(const Key('login_password')),
      'secreta123',
    );
    await tester.pumpAndSettle();
    await tapVisible(tester, find.byKey(const Key('login_submit')));
  }

  for (final brightness in Brightness.values) {
    final theme = brightness.name;

    testWidgets('Map, $theme', (tester) async {
      await openMap(tester, brightness);

      await expectLater(
        find.byType(MoneyMapApp),
        matchesGoldenFile('map_$theme.png'),
      );
    });

    testWidgets('Registrar, $theme', (tester) async {
      await openMap(tester, brightness);
      await tapVisible(tester, find.byTooltip('Registrar movimiento'));

      await expectLater(
        find.byType(MoneyMapApp),
        matchesGoldenFile('quick_add_$theme.png'),
      );
    });
  }
}
