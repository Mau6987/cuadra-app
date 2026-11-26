import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/storage/token_storage.dart';

/// A fake API: `/v1/me` wants the current access token, `/v1/auth/refresh`
/// rotates the pair while [refreshWorks] is true.
class _FakeApi implements HttpClientAdapter {
  String validAccess = 'access-2';
  bool refreshWorks = true;
  int refreshCalls = 0;
  DioExceptionType? refreshConnectionError;
  int? refreshStatus;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.path == RefreshInterceptor.refreshPath) {
      refreshCalls++;
      final type = refreshConnectionError;
      if (type != null) {
        throw DioException(requestOptions: options, type: type);
      }
      final status = refreshStatus;
      if (status != null) return _json(status, {'code': 'server_error'});
      if (!refreshWorks) return _json(401, {'code': 'invalid_refresh_token'});
      return _json(200, {
        'access_token': validAccess,
        'refresh_token': 'refresh-2',
      });
    }
    if (options.path == '/v1/auth/login') {
      return _json(401, {'code': 'invalid_credentials'});
    }
    if (options.headers['Authorization'] == 'Bearer $validAccess') {
      return _json(200, {'id': 'u1'});
    }
    return _json(401, {'code': 'unauthorized'});
  }

  ResponseBody _json(int status, Map<String, dynamic> body) =>
      ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}

void main() {
  late _FakeApi api;
  late InMemoryTokenStorage storage;
  late int expiredCalls;
  late Dio dio;

  setUp(() {
    api = _FakeApi();
    storage = InMemoryTokenStorage()
      ..tokens = const AuthTokens(
        accessToken: 'access-1',
        refreshToken: 'refresh-1',
      );
    expiredCalls = 0;
    dio = Dio()
      ..httpClientAdapter = api
      ..interceptors.addAll([
        TokenInterceptor(storage),
        RefreshInterceptor(
          storage,
          Dio()..httpClientAdapter = api,
          () => expiredCalls++,
        ),
      ]);
  });

  test('RF-19 renews an expired token and repeats the call', () async {
    final response = await dio.get<Map<String, dynamic>>('/v1/me');

    expect(response.data, {'id': 'u1'});
    expect(storage.tokens?.accessToken, 'access-2');
    expect(storage.tokens?.refreshToken, 'refresh-2');
  });

  test('RF-19 refreshes once for several calls waiting at once', () async {
    final responses = await Future.wait([
      dio.get<Map<String, dynamic>>('/v1/me'),
      dio.get<Map<String, dynamic>>('/v1/me'),
      dio.get<Map<String, dynamic>>('/v1/me'),
    ]);

    expect(responses.map((r) => r.statusCode), [200, 200, 200]);
    expect(api.refreshCalls, 1);
  });

  test(
    'RF-20 clears the tokens and reports it when the refresh fails',
    () async {
      api.refreshWorks = false;

      await expectLater(
        dio.get<Map<String, dynamic>>('/v1/me'),
        throwsA(isA<DioException>()),
      );
      expect(storage.tokens, isNull);
      expect(expiredCalls, 1);
    },
  );

  test('a network failure during refresh keeps the session', () async {
    api.refreshConnectionError = DioExceptionType.connectionError;

    await expectLater(
      dio.get<Map<String, dynamic>>('/v1/me'),
      throwsA(
        isA<DioException>().having(
          (e) => e.type,
          'type',
          DioExceptionType.connectionError,
        ),
      ),
    );

    expect(storage.tokens?.refreshToken, 'refresh-1');
    expect(expiredCalls, 0);
  });

  test('a 5xx during refresh keeps the session', () async {
    api.refreshStatus = 500;

    await expectLater(
      dio.get<Map<String, dynamic>>('/v1/me'),
      throwsA(isA<DioException>()),
    );

    expect(storage.tokens?.refreshToken, 'refresh-1');
    expect(expiredCalls, 0);
  });

  test(
    'a 401 from the auth endpoints is a real error, not an expiry',
    () async {
      await expectLater(
        dio.post<Map<String, dynamic>>('/v1/auth/login'),
        throwsA(
          isA<DioException>().having(
            (e) => e.response?.statusCode,
            'status',
            401,
          ),
        ),
      );
      expect(api.refreshCalls, 0);
      expect(storage.tokens?.accessToken, 'access-1');
    },
  );
}
