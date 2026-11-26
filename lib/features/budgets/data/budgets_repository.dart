import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/budgets/domain/budget.dart';

/// The budgets by category (backend spec 009, RF-1 to RF-9). Every method
/// throws [ApiException] when the call fails.
abstract interface class BudgetsRepository {
  /// `GET /v1/budgets`: every currency, each with its month and its pace.
  Future<List<Budget>> budgets(CurrencyCatalog catalog);

  /// `POST /v1/budgets`.
  Future<Budget> create(BudgetDraft draft);

  /// `PATCH /v1/budgets/{id}`: only the limit, from this month on.
  Future<Budget> update(String id, Money amount);

  /// `DELETE /v1/budgets/{id}`: the expenses stay.
  Future<void> delete(String id);
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioBudgetsRepository implements BudgetsRepository {
  DioBudgetsRepository(this._dio);

  final Dio _dio;

  @override
  Future<List<Budget>> budgets(CurrencyCatalog catalog) async {
    final response = await _send(() => _dio.get<List<dynamic>>('/v1/budgets'));
    return [
      for (final row in response.data!.cast<Map<String, dynamic>>())
        Budget.fromJson(
          row,
          decimals: catalog.decimalsOf(row['currency'] as String),
        ),
    ];
  }

  @override
  Future<Budget> create(BudgetDraft draft) async {
    final response = await _send(
      () =>
          _dio.post<Map<String, dynamic>>('/v1/budgets', data: draft.toJson()),
    );
    return Budget.fromJson(response.data!, decimals: draft.amount.decimals);
  }

  @override
  Future<Budget> update(String id, Money amount) async {
    final response = await _send(
      () => _dio.patch<Map<String, dynamic>>(
        '/v1/budgets/$id',
        data: {'amount': amount.toApi()},
      ),
    );
    return Budget.fromJson(response.data!, decimals: amount.decimals);
  }

  @override
  Future<void> delete(String id) =>
      _send(() => _dio.delete<void>('/v1/budgets/$id'));

  Future<Response<T>> _send<T>(Future<Response<T>> Function() call) async {
    try {
      return await call();
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final budgetsRepositoryProvider = Provider<BudgetsRepository>(
  (ref) => DioBudgetsRepository(ref.watch(dioProvider)),
);
