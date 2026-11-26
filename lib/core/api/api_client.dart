import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/session_expired.dart';
import 'package:moneymap_app/core/storage/token_storage.dart';

const _apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://localhost:8000',
);

/// Adds an `X-Request-ID` header so each call can be traced in the API logs.
class RequestIdInterceptor extends Interceptor {
  RequestIdInterceptor([Random? random]) : _random = random ?? Random.secure();

  final Random _random;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['X-Request-ID'] = List.generate(
      16,
      (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    handler.next(options);
  }
}

/// Sends the access token, when there is one, as a bearer token.
class TokenInterceptor extends Interceptor {
  TokenInterceptor(this._storage);

  final TokenStorage _storage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final tokens = await _storage.read();
    if (tokens != null) {
      options.headers['Authorization'] = 'Bearer ${tokens.accessToken}';
    }
    handler.next(options);
  }
}

/// Renews the access token when a call answers 401 (spec 003, RF-19).
///
/// Being a [QueuedInterceptor], failed calls wait in line: the first one
/// rotates the refresh token and the rest just retry with the new access
/// token. If the refresh fails, the tokens are cleared and the session is
/// reported as expired (RF-20).
class RefreshInterceptor extends QueuedInterceptor {
  RefreshInterceptor(this._storage, this._plainDio, this._onSessionExpired);

  static const refreshPath = '/v1/auth/refresh';
  static const _retriedKey = 'auth_retried';

  final TokenStorage _storage;

  /// Without interceptors, so the refresh and the retry never queue here.
  final Dio _plainDio;
  final void Function() _onSessionExpired;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    // Login, register and refresh answer 401 for bad credentials, not for
    // an expired token: those errors go straight to the caller.
    if (err.response?.statusCode != 401 ||
        options.extra[_retriedKey] == true ||
        options.path.startsWith('/v1/auth/')) {
      return handler.next(err);
    }
    final tokens = await _storage.read();
    if (tokens == null) return handler.next(err);

    var accessToken = tokens.accessToken;
    // Another call in the queue may have rotated the tokens already.
    if (options.headers['Authorization'] == 'Bearer $accessToken') {
      try {
        final renewed = await _refresh(tokens.refreshToken);
        await _storage.save(renewed);
        accessToken = renewed.accessToken;
      } on DioException catch (error) {
        // A refresh that the API rejected with 401/403 is definitive: the
        // refresh token is invalid, expired or was reused. Any other failure
        // (no connection, timeout, 5xx) is transient: keep the session and
        // let the next call try again. Logging out here was BUG-053.
        if (_isDefinitive(error)) {
          await _storage.clear();
          _onSessionExpired();
          return handler.next(err);
        }
        return handler.reject(_unavailable(options));
      } on Object catch (_) {
        // A malformed refresh response is not a reason to lose the session.
        return handler.reject(_unavailable(options));
      }
    }

    options
      ..headers['Authorization'] = 'Bearer $accessToken'
      ..extra[_retriedKey] = true;
    try {
      handler.resolve(await _plainDio.fetch<dynamic>(options));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  /// Only a 401/403 from the refresh endpoint means the session is over.
  bool _isDefinitive(DioException error) {
    final status = error.response?.statusCode;
    return status == 401 || status == 403;
  }

  /// The access token expired and the refresh could not be reached: the call
  /// fails as a network error, but the tokens stay.
  DioException _unavailable(RequestOptions options) => DioException(
    requestOptions: options,
    type: DioExceptionType.connectionError,
    error: 'refresh_unavailable',
  );

  Future<AuthTokens> _refresh(String refreshToken) async {
    final response = await _plainDio.post<Map<String, dynamic>>(
      refreshPath,
      data: {'refresh_token': refreshToken},
    );
    final body = response.data!;
    return AuthTokens(
      accessToken: body['access_token'] as String,
      refreshToken: body['refresh_token'] as String,
    );
  }
}

BaseOptions _baseOptions() => BaseOptions(
  baseUrl: _apiBaseUrl,
  connectTimeout: const Duration(seconds: 10),
  receiveTimeout: const Duration(seconds: 15),
  contentType: Headers.jsonContentType,
);

final dioProvider = Provider<Dio>((ref) {
  final storage = ref.watch(tokenStorageProvider);
  final dio = Dio(_baseOptions());
  dio.interceptors.addAll([
    RequestIdInterceptor(),
    TokenInterceptor(storage),
    RefreshInterceptor(
      storage,
      Dio(_baseOptions())..interceptors.add(RequestIdInterceptor()),
      ref.read(sessionExpiredProvider.notifier).notify,
    ),
  ]);
  return dio;
});
