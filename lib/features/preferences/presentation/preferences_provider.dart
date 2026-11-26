import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/preferences/data/preferences_repository.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';

class PreferencesNotifier extends Notifier<UserPreferences> {
  @override
  UserPreferences build() => const UserPreferences();

  // Named `apply` rather than a setter: it replaces the whole set at once.
  // ignore: use_setters_to_change_properties
  void apply(UserPreferences preferences) => state = preferences;

  /// A change from "Ajustes": applied at once and saved in the API; if the
  /// save fails it goes back to what it was and answers false (spec 001,
  /// RF-13 and RF-14).
  Future<bool> change(UserPreferences next) async {
    final before = state;
    state = next;
    try {
      state = await ref.read(preferencesRepositoryProvider).save(next);
      return true;
    } on ApiException {
      state = before;
      return false;
    }
  }

  /// RF-17: the ones saved in the API, after a sign-in. Without a
  /// connection the session goes on with what it has.
  Future<void> download() async {
    try {
      state = await ref.read(preferencesRepositoryProvider).preferences();
    } on ApiException {
      // Next sign-in tries again.
    }
  }
}

final preferencesProvider =
    NotifierProvider<PreferencesNotifier, UserPreferences>(
      PreferencesNotifier.new,
    );

/// Whether the eye already revealed the amounts hidden by private mode,
/// this run of the app only (spec 001, RF-15): reopening the app hides
/// them again.
class AmountsRevealed extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() => state = !state;

  void hide() => state = false;
}

final amountsRevealedProvider = NotifierProvider<AmountsRevealed, bool>(
  AmountsRevealed.new,
);

/// The amounts to mask as "•••" right now: private mode on and not yet
/// revealed by the eye (spec 001, RF-15).
final amountsHiddenProvider = Provider<bool>((ref) {
  return ref.watch(preferencesProvider).privateMode &&
      !ref.watch(amountsRevealedProvider);
});

final themeModeProvider = Provider<ThemeMode>((ref) {
  return switch (ref.watch(preferencesProvider).theme) {
    AppThemePreference.system => ThemeMode.system,
    AppThemePreference.light => ThemeMode.light,
    AppThemePreference.dark => ThemeMode.dark,
  };
});

/// Accent color chosen by the user, or the mockup's indigo.
final accentColorProvider = Provider<Color>((ref) {
  final hex = ref.watch(preferencesProvider).accentColor;
  final value = hex == null
      ? null
      : int.tryParse(hex.replaceFirst('#', ''), radix: 16);
  return value == null ? defaultAccent : Color(0xFF000000 | value);
});
