import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/app.dart';
import 'package:moneymap_app/app/demo_overrides.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/goals/presentation/goal_screen.dart';

import '../helpers/app_harness.dart';
import '../helpers/fakes.dart';

/// Map → Avisos → a goal's notice, in demo mode. The goal lives in its tab:
/// pushing it over Avisos stacked a second tab bar and Flutter failed with
/// "A GlobalKey was used multiple times" (QA, 2026-11-03).
void main() {
  testWidgets('a goal notice opens the goal in its tab', (tester) async {
    tester.view.physicalSize = const Size(375, 667);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...demoOverrides(),
          biometricAuthProvider.overrideWithValue(FakeBiometricAuth()),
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

    await tapVisible(tester, find.byKey(const Key('map_notices')));
    // n2 is the demo notice of goal g1.
    await tapVisible(tester, find.byKey(const Key('inbox_n2')));

    expect(tester.takeException(), isNull);
    expect(find.byType(GoalScreen), findsOneWidget);
  });
}
