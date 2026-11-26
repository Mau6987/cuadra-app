import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/storage/locale_storage.dart';

/// The languages offered today (product, 2026-11-05: English and Portuguese
/// come back, reviewed, with six more from Europe). BUG-018 left only
/// Spanish while English and Portuguese were badly translated.
final enabledLanguagesProvider = Provider<List<String>>(
  (ref) => const ['es', 'en', 'pt', 'fr', 'it', 'de', 'nl', 'pl', 'sv', 'ro'],
);

/// The choices of "Personalización": "system" only makes sense with more
/// than one language.
List<String> languageChoices(List<String> enabled) =>
    enabled.length > 1 ? ['system', ...enabled] : enabled;

/// The language chosen in "Personalización": "system" follows the phone,
/// any other value is a language code (spec 001, RF-19). Saved in the
/// device, not in the API. Without a choice it is Spanish, the app's
/// language for Bolivia, even on a phone set in English (BUG-013).
class LocaleNotifier extends Notifier<String> {
  /// True once the user chose in this run: the load that started with
  /// the app must not overwrite the tap.
  bool _chose = false;

  /// Without a choice saved.
  static const fallback = 'es';

  @override
  String build() {
    unawaited(_restore());
    return fallback;
  }

  Future<void> _restore() async {
    String? saved;
    try {
      saved = await ref.read(localeStorageProvider).read();
    } on Exception catch (_) {
      // Without storage (tests, demo) the app keeps Spanish.
      return;
    }
    // A language no longer offered falls back to Spanish (BUG-018).
    if (!_chose && saved != null && ref.mounted && _offered(saved)) {
      state = saved;
    }
  }

  bool _offered(String code) =>
      languageChoices(ref.read(enabledLanguagesProvider)).contains(code);

  Future<void> choose(String code) async {
    if (!_offered(code)) return;
    _chose = true;
    state = code;
    try {
      // "system" is saved too: no choice now means Spanish (BUG-013).
      await ref.read(localeStorageProvider).save(code);
    } on Exception catch (_) {
      // The next launch reads again; the choice stays for this run.
    }
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, String>(
  LocaleNotifier.new,
);

/// What MaterialApp gets: null means "use the phone's language"
/// (spec 001, RF-19).
final appLocaleProvider = Provider<Locale?>((ref) {
  final code = ref.watch(localeProvider);
  return code == 'system' ? null : Locale(code);
});
