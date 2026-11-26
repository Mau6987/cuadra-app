import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Access and refresh tokens issued by the MoneyMap API.
class AuthTokens {
  const AuthTokens({required this.accessToken, required this.refreshToken});

  final String accessToken;
  final String refreshToken;
}

/// Persists the session tokens. Tokens must never leave secure storage.
abstract interface class TokenStorage {
  Future<void> save(AuthTokens tokens);
  Future<AuthTokens?> read();
  Future<void> clear();
}

class SecureTokenStorage implements TokenStorage {
  SecureTokenStorage([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  /// The pair in one key (BUG-053): a single write, so a half-saved pair
  /// can never make the app reuse an old refresh token.
  static const _pairKey = 'session_tokens';

  // The two keys used before; read once to keep the session after updating.
  static const _accessKey = 'access_token';
  static const _refreshKey = 'refresh_token';

  final FlutterSecureStorage _storage;

  @override
  Future<void> save(AuthTokens tokens) async {
    await _storage.write(
      key: _pairKey,
      value: jsonEncode({
        'access': tokens.accessToken,
        'refresh': tokens.refreshToken,
      }),
    );
    await _deleteLegacy();
  }

  @override
  Future<AuthTokens?> read() async {
    final pair = await _storage.read(key: _pairKey);
    if (pair != null) {
      try {
        final json = jsonDecode(pair) as Map<String, dynamic>;
        return AuthTokens(
          accessToken: json['access'] as String,
          refreshToken: json['refresh'] as String,
        );
      } on Object catch (_) {
        return null;
      }
    }
    final access = await _storage.read(key: _accessKey);
    final refresh = await _storage.read(key: _refreshKey);
    if (access == null || refresh == null) return null;
    final tokens = AuthTokens(accessToken: access, refreshToken: refresh);
    await save(tokens);
    return tokens;
  }

  @override
  Future<void> clear() async {
    await _storage.delete(key: _pairKey);
    await _deleteLegacy();
  }

  Future<void> _deleteLegacy() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }
}

/// Keeps tokens in memory only. Used by demo mode and tests.
class InMemoryTokenStorage implements TokenStorage {
  AuthTokens? tokens;

  @override
  Future<void> save(AuthTokens tokens) async => this.tokens = tokens;

  @override
  Future<AuthTokens?> read() async => tokens;

  @override
  Future<void> clear() async => tokens = null;
}

final tokenStorageProvider = Provider<TokenStorage>(
  (ref) => SecureTokenStorage(),
);
