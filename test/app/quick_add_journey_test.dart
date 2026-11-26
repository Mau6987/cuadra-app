import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/app.dart';
import 'package:moneymap_app/app/demo_overrides.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/quick_add/presentation/quick_add_screen.dart';
import 'package:moneymap_app/features/transfers/presentation/transfer_screen.dart';

import '../helpers/app_harness.dart';
import '../helpers/fakes.dart';

/// Quick Add and a transfer from the Map, in demo mode: the same paths as
/// `.maestro/quick_add.yaml` and `.maestro/transfer.yaml` (spec 002, RF-4
/// and RF-7).
void main() {
  Future<void> openMap(WidgetTester tester) async {
    tester.view.physicalSize = const Size(375, 667);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...demoOverrides(),
          // No face or fingerprint: the sign-in does not offer the unlock.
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
    expect(find.text('SAFE TO SPEND'), findsOneWidget);
  }

  Future<void> typeKeys(WidgetTester tester, String keys) async {
    for (final char in keys.split('')) {
      final id = 'keypad_${char == ',' ? 'comma' : char}';
      // The id the Maestro flow taps.
      expect(find.bySemanticsIdentifier(id), findsOneWidget, reason: id);
      await tapVisible(tester, find.byKey(Key(id)));
    }
  }

  testWidgets('an expense from the Map', (tester) async {
    await openMap(tester);

    await tapVisible(tester, find.byTooltip('Registrar movimiento'));
    expect(find.byType(QuickAddScreen), findsOneWidget);
    expect(find.text('Registrar'), findsOneWidget);

    await typeKeys(tester, '45');
    expect(isEnabled(tester, const Key('quick_add_save')), isFalse);
    expect(find.bySemanticsIdentifier('category_c-food'), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('category_c-food')));
    expect(find.bySemanticsIdentifier('quick_add_save'), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('quick_add_save')));
    // No photo: the demo asks first (backend spec 014).
    await tapVisible(tester, find.byKey(const Key('receipt_reminder_skip')));

    expect(find.byType(QuickAddScreen), findsNothing);
    expect(find.text('Gasto registrado'), findsOneWidget);
    expect(find.text('SAFE TO SPEND'), findsOneWidget);
  });

  testWidgets('a transfer between two accounts in bolivianos', (tester) async {
    await openMap(tester);

    await tapVisible(tester, find.byTooltip('Registrar movimiento'));
    await tapVisible(tester, find.byTooltip('Transferir'));
    expect(find.byType(TransferScreen), findsOneWidget);

    // Only the other account in bolivianos is a destination (RF-7).
    expect(find.bySemanticsIdentifier('transfer_to_demo-bnb'), findsOneWidget);
    expect(find.bySemanticsIdentifier('transfer_to_demo-usd'), findsNothing);

    await typeKeys(tester, '250');
    await tapVisible(tester, find.byKey(const Key('transfer_to_demo-bnb')));
    expect(find.bySemanticsIdentifier('transfer_save'), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('transfer_save')));

    expect(find.byType(TransferScreen), findsNothing);
    expect(find.text('Transferencia registrada'), findsOneWidget);
    expect(find.text('SAFE TO SPEND'), findsOneWidget);
  });
}
