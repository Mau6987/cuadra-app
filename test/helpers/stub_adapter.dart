import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// One canned answer: a status and a JSON body (null for a 204).
typedef StubResponse = (int status, Object? body);

/// Answers each call by `"METHOD /path"` (`"GET /v1/accounts"`), and keeps
/// the requests so a test can check the path, the query and the body.
class RoutedStubAdapter implements HttpClientAdapter {
  RoutedStubAdapter(this.routes);

  final Map<String, StubResponse> routes;
  final requests = <RequestOptions>[];

  /// The JSON body the last request to [route] sent.
  Object? sentTo(String route) =>
      requests.lastWhere((r) => '${r.method} ${r.path}' == route).data;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final route = '${options.method} ${options.path}';
    final (status, body) =
        routes[route] ??
        (404, {'code': 'not_found', 'detail': 'Sin respuesta para $route'});
    return ResponseBody.fromString(
      body == null ? '' : jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [
          if (status >= 400)
            'application/problem+json'
          else
            Headers.jsonContentType,
        ],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// A [Dio] whose calls never leave the test.
Dio stubDio(RoutedStubAdapter adapter) => Dio()..httpClientAdapter = adapter;
