import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// The email link a sign-up is waiting for (BUG-001). Saved when the link
/// is sent, so the app resumes "Revisa tu correo" if the phone closed it
/// while the user was in the mail app; cleared once the account exists or
/// the user changes the email.
abstract interface class PendingSignUpStore {
  /// The id of the email verification, or null.
  Future<String?> read();
  Future<void> save(String verificationId);
  Future<void> clear();
}

class SecurePendingSignUpStore implements PendingSignUpStore {
  SecurePendingSignUpStore([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  static const _key = 'pending_sign_up';

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read() => _storage.read(key: _key);

  @override
  Future<void> save(String verificationId) =>
      _storage.write(key: _key, value: verificationId);

  @override
  Future<void> clear() => _storage.delete(key: _key);
}

/// In memory, for the demo mode and the tests.
class InMemoryPendingSignUpStore implements PendingSignUpStore {
  String? verificationId;

  @override
  Future<String?> read() async => verificationId;

  @override
  Future<void> save(String verificationId) async =>
      this.verificationId = verificationId;

  @override
  Future<void> clear() async => verificationId = null;
}

final pendingSignUpStoreProvider = Provider<PendingSignUpStore>(
  (ref) => SecurePendingSignUpStore(),
);
