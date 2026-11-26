import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/api/api_exception.dart';

void main() {
  final options = RequestOptions(path: '/auth/register');

  DioException badResponse(Object? data) => DioException(
    requestOptions: options,
    type: DioExceptionType.badResponse,
    response: Response(requestOptions: options, statusCode: 409, data: data),
  );

  test('reads a top-level code', () {
    final error = ApiException.fromDio(badResponse({'code': 'email_taken'}));
    expect(error.code, ApiException.emailTaken);
    expect(error.statusCode, 409);
  });

  test('reads a nested error code', () {
    final error = ApiException.fromDio(
      badResponse({
        'error': {'code': 'plan_limit'},
      }),
    );
    expect(error.code, 'plan_limit');
  });

  test('falls back to unknown without a code', () {
    expect(
      ApiException.fromDio(badResponse('oops')).code,
      ApiException.unknown,
    );
  });

  test('connection problems are network errors', () {
    final error = ApiException.fromDio(
      DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
      ),
    );
    expect(error.code, ApiException.network);
  });
}
