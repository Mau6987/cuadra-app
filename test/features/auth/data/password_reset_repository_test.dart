import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/data/password_reset_repository.dart';

/// Answers every call with [statusCode] and [body], and keeps the requests.
class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this.statusCode, [this.body]);

  final int statusCode;
  final Map<String, dynamic>? body;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final body = this.body;
    return ResponseBody.fromString(
      body == null ? '' : jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// docs/api.md of the backend: spec 008, RF-1 to RF-15.
void main() {
  DioPasswordResetRepository repositoryWith(_StubAdapter adapter) =>
      DioPasswordResetRepository(Dio()..httpClientAdapter = adapter);

  test('asks for the code with the email (202 without a body)', () async {
    final adapter = _StubAdapter(202);

    await repositoryWith(adapter).requestCode('ana@correo.com');

    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/v1/auth/password-reset');
    expect(request.data, {'email': 'ana@correo.com'});
  });

  test('checks the code with the email and the code only (204)', () async {
    final adapter = _StubAdapter(204);

    await repositoryWith(adapter)
        .verifyCode(email: 'ana@correo.com', code: '123456');

    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/v1/auth/password-reset/verify');
    expect(request.data, {'email': 'ana@correo.com', 'code': '123456'});
  });

  test('saves with the email, the code and new_password (204)', () async {
    final adapter = _StubAdapter(204);

    await repositoryWith(adapter).confirm(
      email: 'ana@correo.com',
      code: '123456',
      newPassword: 'clave-nueva-456',
    );

    final request = adapter.requests.single;
    expect(request.path, '/v1/auth/password-reset/confirm');
    expect(request.data, {
      'email': 'ana@correo.com',
      'code': '123456',
      'new_password': 'clave-nueva-456',
    });
  });

  test('maps a refused code to invalid_reset_code', () async {
    final adapter = _StubAdapter(401, {
      'type': 'about:blank',
      'status': 401,
      'code': 'invalid_reset_code',
      'detail': 'Ese código no sirve o venció: pedí uno nuevo',
    });

    await expectLater(
      repositoryWith(adapter)
          .verifyCode(email: 'ana@correo.com', code: '000000'),
      throwsA(
        isA<ApiException>().having(
          (error) => error.code,
          'code',
          ApiException.invalidResetCode,
        ),
      ),
    );
  });
}
