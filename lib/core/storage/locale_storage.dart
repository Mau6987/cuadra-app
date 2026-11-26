import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// The language chosen for the app: a language code ("es", "en", "pt"),
/// or null for "follow the phone" (spec 001, RF-19).
abstract interface class LocaleStorage {
  Future<void> save(String? languageCode);
  Future<String?> read();
}

class SecureLocaleStorage implements LocaleStorage {
  SecureLocaleStorage([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  static const _key = 'app_language';

  final FlutterSecureStorage _storage;

  @override
  Future<void> save(String? languageCode) async {
    if (languageCode == null) {
      await _storage.delete(key: _key);
    } else {
      await _storage.write(key: _key, value: languageCode);
    }
  }

  @override
  Future<String?> read() => _storage.read(key: _key);
}

/// No platform channels. Used by demo mode and tests.
class InMemoryLocaleStorage implements LocaleStorage {
  String? languageCode;

  @override
  Future<void> save(String? languageCode) async =>
      this.languageCode = languageCode;

  @override
  Future<String?> read() async => languageCode;
}

final localeStorageProvider = Provider<LocaleStorage>(
  (ref) => SecureLocaleStorage(),
);
