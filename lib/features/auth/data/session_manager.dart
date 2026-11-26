import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/storage/token_storage.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/domain/auth_session.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

/// Starts a session after register, login or social sign-in: stores the
/// tokens securely and applies the user's synced preferences.
class SessionManager {
  SessionManager(this._ref);

  final Ref _ref;

  Future<void> start(AuthSession session) async {
    await _ref
        .read(tokenStorageProvider)
        .save(
          AuthTokens(
            accessToken: session.accessToken,
            refreshToken: session.refreshToken,
          ),
        );
    final preferences = _ref.read(preferencesProvider.notifier)
      ..apply(session.preferences);
    // Spec 001, RF-17: the theme, accent and private mode of other devices.
    await preferences.download();
  }

  /// "Cerrar sesión": tells the API to drop this phone's refresh token and,
  /// whatever it answers (no connection included), clears the tokens and
  /// turns the biometric unlock off. The phone keeps nothing to reopen it.
  Future<void> end() async {
    final storage = _ref.read(tokenStorageProvider);
    final tokens = await storage.read();
    if (tokens != null) {
      try {
        await _ref.read(authRepositoryProvider).logout(tokens.refreshToken);
      } on ApiException {
        // The API could not be reached or refused it: the session still
        // ends here, and the refresh token expires on its own.
      }
    }
    await _forget();
  }

  /// After the account was scheduled for deletion: the API already closed
  /// every session, so only this phone forgets it.
  Future<void> endDeleted() => _forget();

  Future<void> _forget() async {
    await _ref.read(tokenStorageProvider).clear();
    await disableBiometricUnlock(_ref.read(unlockStoreProvider));
    _ref.read(preferencesProvider.notifier).apply(const UserPreferences());
    // The eye had revealed amounts this run; the next session hides them.
    _ref.read(amountsRevealedProvider.notifier).hide();
  }
}

final sessionManagerProvider = Provider<SessionManager>(SessionManager.new);
