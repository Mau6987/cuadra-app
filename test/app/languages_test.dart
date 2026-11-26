import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/app.dart';
import 'package:moneymap_app/app/demo_overrides.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/storage/locale_storage.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/preferences/presentation/locale_provider.dart';

import '../helpers/app_harness.dart';
import '../helpers/fakes.dart';

/// The main screens with the demo data on a small phone (375 × 667), in
/// every language offered: a longer language (German, French) must not
/// overflow where Spanish fits.
void main() {
  const screens = [
    AppRoutes.home,
    AppRoutes.safeToSpend,
    AppRoutes.movements,
    AppRoutes.goals,
    AppRoutes.scenarios,
    AppRoutes.quickAdd,
    AppRoutes.transfer,
    AppRoutes.recurringExpenses,
    AppRoutes.budgets,
    AppRoutes.moneyFlow,
    AppRoutes.forecast,
    AppRoutes.notices,
    AppRoutes.allScreens,
    AppRoutes.settings,
    AppRoutes.settingsPersonalization,
    AppRoutes.plans,
    AppRoutes.agenda,
    AppRoutes.agendaNew,
    AppRoutes.agendaSync,
    AppRoutes.agendaSettings,
  ];

  for (final language in const [
    'en',
    'pt',
    'fr',
    'it',
    'de',
    'nl',
    'pl',
    'sv',
    'ro',
  ]) {
    testWidgets('the main screens fit in "$language"', (tester) async {
      tester.view.physicalSize = const Size(375, 667);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final container = ProviderContainer(
        overrides: [
          ...demoOverrides(),
          biometricAuthProvider.overrideWithValue(FakeBiometricAuth()),
          clockProvider.overrideWithValue(() => DateTime(2026, 10, 15, 10)),
          // The phone storage never answers in tests.
          localeStorageProvider.overrideWithValue(InMemoryLocaleStorage()),
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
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
      await container.read(localeProvider.notifier).choose(language);
      await tester.pump(const Duration(milliseconds: 300));

      for (final screen in screens) {
        container.read(routerProvider).go(screen);
        // Some screens keep a spinner or a pulse running: fixed steps.
        for (var i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(tester.takeException(), isNull, reason: '$language $screen');
        expect(
          Localizations.localeOf(tester.element(find.byType(Scaffold).last))
              .languageCode,
          language,
        );
      }
    });
  }
}
