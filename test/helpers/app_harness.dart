import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/app.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/storage/locale_storage.dart';
import 'package:moneymap_app/core/storage/receipt_reminder_storage.dart';
import 'package:moneymap_app/core/storage/token_storage.dart';
import 'package:moneymap_app/features/auth/data/apple_identity.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/data/google_identity.dart';
import 'package:moneymap_app/features/auth/data/password_reset_repository.dart';
import 'package:moneymap_app/features/auth/data/pending_sign_up_store.dart';
import 'package:moneymap_app/features/onboarding/data/onboarding_repository.dart';
import 'package:moneymap_app/features/preferences/data/preferences_repository.dart';
import 'package:moneymap_app/features/settings/data/profile_repository.dart';

import 'fakes.dart';

/// The whole app over a [FakeAuthRepository] and a
/// [FakeOnboardingRepository], with the clock pinned to the
/// moment the fake sends its links.
class AppHarness {
  AppHarness({List<Override> extraOverrides = const []}) {
    container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(repository),
        onboardingRepositoryProvider.overrideWithValue(onboarding),
        googleIdentityProvider.overrideWithValue(google),
        appleIdentityProvider.overrideWithValue(apple),
        passwordResetRepositoryProvider.overrideWithValue(passwordReset),
        tokenStorageProvider.overrideWithValue(storage),
        localeStorageProvider.overrideWithValue(localeStorage),
        receiptReminderStorageProvider.overrideWithValue(receiptReminder),
        unlockStoreProvider.overrideWithValue(unlock),
        pendingSignUpStoreProvider.overrideWithValue(pendingSignUp),
        biometricAuthProvider.overrideWithValue(biometrics),
        greetingProvider.overrideWithValue(() async => greeting),
        clockProvider.overrideWithValue(() => now),
        preferencesRepositoryProvider.overrideWithValue(preferences),
        profileRepositoryProvider.overrideWithValue(profile),
        ...extraOverrides,
      ],
    );
  }

  final repository = FakeAuthRepository();
  final onboarding = FakeOnboardingRepository();
  final google = FakeGoogleIdentity();
  final apple = FakeAppleIdentity();
  final passwordReset = FakePasswordResetRepository();
  final storage = InMemoryTokenStorage();
  final localeStorage = InMemoryLocaleStorage();

  /// Off: the tests that save an expense are not about the receipt.
  final receiptReminder = InMemoryReceiptReminderStorage(on: false);
  final unlock = InMemoryUnlockStore();
  final pendingSignUp = InMemoryPendingSignUpStore();
  final biometrics = FakeBiometricAuth();
  final preferences = InMemoryPreferencesRepository();
  final profile = DemoProfileRepository();
  (String, String) greeting = ('Majo', 'majo@demo.com');
  late final ProviderContainer container;
  DateTime now = FakeAuthRepository.sentAt;

  void dispose() => container.dispose();

  /// On a small phone (iPhone SE size), then pushes [location] over login.
  Future<void> pump(
    WidgetTester tester, {
    String? location,
    double textScale = 1,
  }) async {
    tester.view.physicalSize = const Size(375, 667);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MoneyMapApp(),
      ),
    );
    await tester.pumpAndSettle();
    if (location != null) {
      unawaited(container.read(routerProvider).push(location));
      await tester.pumpAndSettle();
    }
  }
}

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

bool isEnabled(WidgetTester tester, Key key) {
  final widget = tester.widget(find.byKey(key));
  return switch (widget) {
    final ButtonStyleButton button => button.onPressed != null,
    _ => throw StateError('$key is not a button'),
  };
}

String fieldText(WidgetTester tester, Key key) => tester
    .widget<EditableText>(
      find.descendant(of: find.byKey(key), matching: find.byType(EditableText)),
    )
    .controller
    .text;
