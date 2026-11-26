import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/transfers/domain/new_transfer.dart';

/// `POST /v1/transactions` for a transfer. Throws [ApiException] when the
/// call fails.
abstract interface class TransfersRepository {
  /// Registers [transfer]. The same [idempotencyKey] on a retry answers
  /// the first transfer instead of moving the money twice.
  Future<void> register(NewTransfer transfer, {required String idempotencyKey});
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioTransfersRepository implements TransfersRepository {
  DioTransfersRepository(this._dio);

  final Dio _dio;

  @override
  Future<void> register(
    NewTransfer transfer, {
    required String idempotencyKey,
  }) async {
    try {
      await _dio.post<Map<String, dynamic>>(
        '/v1/transactions',
        data: transfer.toJson(),
        options: Options(headers: {'Idempotency-Key': idempotencyKey}),
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// Keeps what the demo transfers, in memory.
class DemoTransfersRepository implements TransfersRepository {
  final registered = <NewTransfer>[];

  @override
  Future<void> register(
    NewTransfer transfer, {
    required String idempotencyKey,
  }) async => registered.add(transfer);
}

final transfersRepositoryProvider = Provider<TransfersRepository>(
  (ref) => DioTransfersRepository(ref.watch(dioProvider)),
);
