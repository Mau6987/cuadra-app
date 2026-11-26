import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';

/// "¿Olvidaste tu contraseña?" (spec 009): a code to the email and a new
/// password, over the API's spec 008 (`POST /v1/auth/password-reset`).
/// The API answers the same whether the email has an account or not, so
/// nobody can find out who uses MoneyMap.
abstract interface class PasswordResetRepository {
  /// Sends the code. Answering is the same with or without an account; a
  /// new code replaces the previous one.
  Future<void> requestCode(String email);

  /// Checks the code before asking for the new password, without spending
  /// it (`POST /v1/auth/password-reset/verify`). A wrong, expired or used
  /// code: `invalid_reset_code`. Shares the 5 attempts with [confirm].
  Future<void> verifyCode({required String email, required String code});

  /// Changes the password with the emailed code. The code is wrong, ran
  /// out or was used: `invalid_reset_code`. Closes every other session.
  Future<void> confirm({
    required String email,
    required String code,
    required String newPassword,
  });
}

/// Over the contract of the API's spec 008, already implemented.
class DioPasswordResetRepository implements PasswordResetRepository {
  DioPasswordResetRepository(this._dio);

  static const _base = '/v1/auth/password-reset';

  final Dio _dio;

  @override
  Future<void> requestCode(String email) async {
    try {
      await _dio.post<void>(_base, data: {'email': email});
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  @override
  Future<void> verifyCode({required String email, required String code}) async {
    try {
      await _dio.post<void>(
        '$_base/verify',
        data: {'email': email, 'code': code},
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  @override
  Future<void> confirm({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    try {
      await _dio.post<void>(
        '$_base/confirm',
        data: {'email': email, 'code': code, 'new_password': newPassword},
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final passwordResetRepositoryProvider = Provider<PasswordResetRepository>(
  (ref) => DioPasswordResetRepository(ref.watch(dioProvider)),
);
