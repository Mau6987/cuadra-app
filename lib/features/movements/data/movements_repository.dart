import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';
import 'package:moneymap_app/features/movements/domain/movements_query.dart';

/// The history and its edits (spec 002, RF-6, RF-26 and RF-27 of the
/// backend). Every method throws [ApiException] when the call fails.
abstract interface class MovementsRepository {
  /// `GET /v1/transactions` with [query]: the newest first, by pages.
  Future<MovementsPage> page(
    CurrencyCatalog catalog, {
    MovementsQuery query = const MovementsQuery(),
    String? cursor,
  });

  /// `PATCH /v1/transactions/{id}`.
  Future<Movement> update(
    String id,
    MovementChanges changes,
    CurrencyCatalog catalog,
  );

  /// `DELETE /v1/transactions/{id}`: the balance goes back to the account.
  Future<void> delete(String id);

  /// `GET /v1/transactions/{id}/receipt`: the photo of the receipt
  /// (backend spec 014).
  Future<Uint8List> receipt(String id);

  /// `PUT /v1/transactions/{id}/receipt`: JPEG, PNG or WebP up to 5 MB; it
  /// replaces the one before.
  Future<void> attachReceipt(String id, Uint8List photo);

  /// `DELETE /v1/transactions/{id}/receipt`.
  Future<void> removeReceipt(String id);
}

/// How many movements each page brings.
const movementsPageSize = 50;

// Hand-written until the backend's openapi.json drives lib/api/.
class DioMovementsRepository implements MovementsRepository {
  DioMovementsRepository(this._dio);

  final Dio _dio;

  @override
  Future<MovementsPage> page(
    CurrencyCatalog catalog, {
    MovementsQuery query = const MovementsQuery(),
    String? cursor,
  }) async {
    final response = await _send(
      () => _dio.get<Map<String, dynamic>>(
        '/v1/transactions',
        queryParameters: {
          'limit': movementsPageSize,
          ...query.toParameters(),
          'cursor': ?cursor,
        },
      ),
    );
    final body = response.data!;
    return MovementsPage(
      items: [
        for (final row in body['items'] as List<dynamic>)
          _movement(row as Map<String, dynamic>, catalog),
      ],
      nextCursor: body['next_cursor'] as String?,
    );
  }

  @override
  Future<Movement> update(
    String id,
    MovementChanges changes,
    CurrencyCatalog catalog,
  ) async {
    final response = await _send(
      () => _dio.patch<Map<String, dynamic>>(
        '/v1/transactions/$id',
        data: changes.toJson(),
      ),
    );
    return _movement(response.data!, catalog);
  }

  @override
  Future<void> delete(String id) =>
      _send(() => _dio.delete<void>('/v1/transactions/$id'));

  @override
  Future<Uint8List> receipt(String id) async {
    final response = await _send(
      () => _dio.get<List<int>>(
        '/v1/transactions/$id/receipt',
        options: Options(responseType: ResponseType.bytes),
      ),
    );
    return Uint8List.fromList(response.data!);
  }

  @override
  Future<void> attachReceipt(String id, Uint8List photo) => _send(
    () => _dio.put<void>(
      '/v1/transactions/$id/receipt',
      // Raw bytes, not a stream: a retry after a token refresh resends them.
      // The API reads the real type from the bytes.
      data: photo,
      options: Options(contentType: 'image/jpeg'),
    ),
  );

  @override
  Future<void> removeReceipt(String id) =>
      _send(() => _dio.delete<void>('/v1/transactions/$id/receipt'));

  Movement _movement(Map<String, dynamic> json, CurrencyCatalog catalog) =>
      Movement.fromJson(
        json,
        decimals: catalog.decimalsOf(json['currency'] as String),
      );

  Future<Response<T>> _send<T>(Future<Response<T>> Function() call) async {
    try {
      return await call();
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final movementsRepositoryProvider = Provider<MovementsRepository>(
  (ref) => DioMovementsRepository(ref.watch(dioProvider)),
);
