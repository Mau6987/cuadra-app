import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';

/// What the phone unlocks with, for the words on the buttons.
enum BiometricKind { face, fingerprint }

/// The operating system's check (spec 008, RF-14 to RF-16). The app never
/// sees nor keeps biometric data: it only learns whether it passed.
abstract interface class BiometricAuth {
  /// The kind the phone has set up, or null when it has none (a removed
  /// fingerprint included).
  Future<BiometricKind?> availableKind();

  /// Asks the system; false when the user fails or cancels it.
  Future<bool> authenticate(String reason);
}

class LocalBiometricAuth implements BiometricAuth {
  LocalBiometricAuth([LocalAuthentication? auth])
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  @override
  Future<BiometricKind?> availableKind() async {
    if (!await _auth.canCheckBiometrics) return null;
    final kinds = await _auth.getAvailableBiometrics();
    if (kinds.isEmpty) return null;
    return kinds.contains(BiometricType.face)
        ? BiometricKind.face
        : BiometricKind.fingerprint;
  }

  @override
  Future<bool> authenticate(String reason) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        biometricOnly: true,
        // Spec 008, casos límite: back from the background, it can retry.
        persistAcrossBackgrounding: true,
      );
    } on LocalAuthException {
      // Canceled, locked out or not set up: RF-16 offers to retry or use
      // the password, whatever the reason.
      return false;
    }
  }
}

/// What this phone keeps to say "Hola, {nombre}" before the check. Only
/// the name and the email (spec 008, seguridad), never biometric data.
@immutable
class UnlockSettings {
  const UnlockSettings({this.enabled = false, this.name = '', this.email = ''});

  final bool enabled;
  final String name;
  final String email;

  /// "M" for Majo, for the avatar.
  String get initial => name.trim().isEmpty
      ? ''
      : String.fromCharCode(name.trim().runes.first).toUpperCase();
}

abstract interface class UnlockStore {
  Future<UnlockSettings> read();
  Future<void> save(UnlockSettings settings);
}

class SecureUnlockStore implements UnlockStore {
  SecureUnlockStore([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  static const _enabledKey = 'unlock_enabled';
  // Phones from before 2026-10-19 also keep 'unlock_decided': it is no
  // longer read, since the unlock is offered again while it is off.
  static const _nameKey = 'unlock_name';
  static const _emailKey = 'unlock_email';

  final FlutterSecureStorage _storage;

  @override
  Future<UnlockSettings> read() async => UnlockSettings(
    enabled: await _storage.read(key: _enabledKey) == 'true',
    name: await _storage.read(key: _nameKey) ?? '',
    email: await _storage.read(key: _emailKey) ?? '',
  );

  @override
  Future<void> save(UnlockSettings settings) async {
    await _storage.write(key: _enabledKey, value: '${settings.enabled}');
    await _storage.write(key: _nameKey, value: settings.name);
    await _storage.write(key: _emailKey, value: settings.email);
  }
}

/// Keeps the settings in memory only. Used by demo mode and tests.
class InMemoryUnlockStore implements UnlockStore {
  UnlockSettings settings = const UnlockSettings();

  @override
  Future<UnlockSettings> read() async => settings;

  @override
  Future<void> save(UnlockSettings settings) async => this.settings = settings;
}

/// The session ended (spec 008, RF-20, or "Cerrar sesión"): the unlock of
/// this phone turns off. The next sign-in offers it again (RF-13).
Future<void> disableBiometricUnlock(UnlockStore store) async {
  final settings = await store.read();
  if (!settings.enabled) return;
  await store.save(UnlockSettings(name: settings.name, email: settings.email));
}

/// `GET /v1/me`: the name and email the unlock greets with.
Future<(String name, String email)> fetchGreeting(Dio dio) async {
  try {
    final response = await dio.get<Map<String, dynamic>>('/v1/me');
    final body = response.data!;
    final display = body['display_name'] as String?;
    return (
      display == null || display.trim().isEmpty
          ? body['first_name'] as String? ?? ''
          : display,
      body['email'] as String? ?? '',
    );
  } on DioException catch (error) {
    throw ApiException.fromDio(error);
  }
}

final biometricAuthProvider = Provider<BiometricAuth>(
  (ref) => LocalBiometricAuth(),
);

final unlockStoreProvider = Provider<UnlockStore>((ref) => SecureUnlockStore());

/// The name and email for the greeting, from the API.
final greetingProvider = Provider<Future<(String, String)> Function()>(
  (ref) =>
      () => fetchGreeting(ref.read(dioProvider)),
);
