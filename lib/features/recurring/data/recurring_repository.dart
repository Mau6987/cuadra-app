import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';

/// The fixed incomes and expenses (backend spec 002, RF-21, RF-29 to RF-31,
/// and spec 003, RF-17). Every method throws [ApiException] when it fails.
abstract interface class RecurringRepository {
  /// `GET /v1/recurring-rules`: the next one due first.
  Future<List<RecurringRule>> rules(CurrencyCatalog catalog);

  /// `POST /v1/recurring-rules`.
  Future<void> create(RecurringDraft draft);

  /// `PATCH /v1/recurring-rules/{id}`: only what changed.
  Future<void> update(RecurringRule rule, RecurringDraft draft);

  /// `DELETE /v1/recurring-rules/{id}`: the movements it registered stay.
  Future<void> delete(String id);

  /// `POST /v1/recurring-rules/{id}/payments`: registers its amount today
  /// and moves it to the next due date.
  Future<void> pay(
    String id, {
    required String accountId,
    required String idempotencyKey,
  });

  /// `POST /v1/recurring-rules/{id}/skip`: it was paid outside the app, so
  /// it moves to the next due date without registering anything (spec 003,
  /// RF-22).
  Future<void> skip(String id);

  /// `GET /v1/recurring-rules/{id}/receipt`: the photo of the receipt.
  Future<Uint8List> receipt(String id);

  /// `PUT /v1/recurring-rules/{id}/receipt`: JPEG, PNG or WebP up to 5 MB; it
  /// replaces the one before.
  Future<void> attachReceipt(String id, Uint8List photo);

  /// `DELETE /v1/recurring-rules/{id}/receipt`.
  Future<void> removeReceipt(String id);
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioRecurringRepository implements RecurringRepository {
  DioRecurringRepository(this._dio);

  final Dio _dio;

  @override
  Future<List<RecurringRule>> rules(CurrencyCatalog catalog) async {
    final response = await _send(
      () => _dio.get<List<dynamic>>('/v1/recurring-rules'),
    );
    return [
      for (final row in response.data!.cast<Map<String, dynamic>>())
        RecurringRule.fromJson(
          row,
          decimals: catalog.decimalsOf(row['currency'] as String),
        ),
    ];
  }

  @override
  Future<void> create(RecurringDraft draft) => _send(
    () => _dio.post<void>('/v1/recurring-rules', data: draft.toCreateJson()),
  );

  @override
  Future<void> update(RecurringRule rule, RecurringDraft draft) async {
    final changes = draft.toUpdateJson(rule);
    if (changes.isEmpty) return;
    await _send(
      () => _dio.patch<void>('/v1/recurring-rules/${rule.id}', data: changes),
    );
  }

  @override
  Future<void> delete(String id) =>
      _send(() => _dio.delete<void>('/v1/recurring-rules/$id'));

  @override
  Future<void> pay(
    String id, {
    required String accountId,
    required String idempotencyKey,
  }) => _send(
    () => _dio.post<void>(
      '/v1/recurring-rules/$id/payments',
      data: {'account_id': accountId},
      options: Options(headers: {'Idempotency-Key': idempotencyKey}),
    ),
  );

  @override
  Future<void> skip(String id) =>
      _send(() => _dio.post<void>('/v1/recurring-rules/$id/skip'));

  @override
  Future<Uint8List> receipt(String id) async {
    final response = await _send(
      () => _dio.get<List<int>>(
        '/v1/recurring-rules/$id/receipt',
        options: Options(responseType: ResponseType.bytes),
      ),
    );
    return Uint8List.fromList(response.data!);
  }

  @override
  Future<void> attachReceipt(String id, Uint8List photo) => _send(
    () => _dio.put<void>(
      '/v1/recurring-rules/$id/receipt',
      data: photo,
      options: Options(contentType: 'image/jpeg'),
    ),
  );

  @override
  Future<void> removeReceipt(String id) =>
      _send(() => _dio.delete<void>('/v1/recurring-rules/$id/receipt'));

  Future<Response<T>> _send<T>(Future<Response<T>> Function() call) async {
    try {
      return await call();
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final recurringRepositoryProvider = Provider<RecurringRepository>(
  (ref) => DioRecurringRepository(ref.watch(dioProvider)),
);
