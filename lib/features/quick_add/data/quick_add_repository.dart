import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/quick_add/domain/new_transaction.dart';

/// `POST /v1/transactions` for Quick Add. Throws [ApiException] when the
/// call fails.
abstract interface class QuickAddRepository {
  /// Registers [transaction] and answers its id. The same [idempotencyKey]
  /// on a retry answers the first movement instead of creating a second
  /// one.
  Future<String> register(
    NewTransaction transaction, {
    required String idempotencyKey,
  });
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioQuickAddRepository implements QuickAddRepository {
  DioQuickAddRepository(this._dio);

  final Dio _dio;

  @override
  Future<String> register(
    NewTransaction transaction, {
    required String idempotencyKey,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/v1/transactions',
        data: transaction.toJson(),
        options: Options(headers: {'Idempotency-Key': idempotencyKey}),
      );
      return response.data!['id'] as String;
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// Keeps what the demo registers, in memory. [onRegistered] lets the demo
/// history show it too (and take its receipt).
class DemoQuickAddRepository implements QuickAddRepository {
  DemoQuickAddRepository({this.onRegistered});

  final void Function(String id, NewTransaction transaction)? onRegistered;
  final registered = <NewTransaction>[];

  @override
  Future<String> register(
    NewTransaction transaction, {
    required String idempotencyKey,
  }) async {
    registered.add(transaction);
    final id = 'demo-tx-${registered.length}';
    onRegistered?.call(id, transaction);
    return id;
  }
}

final quickAddRepositoryProvider = Provider<QuickAddRepository>(
  (ref) => DioQuickAddRepository(ref.watch(dioProvider)),
);
