import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/goals/domain/goal.dart';

/// The goals and their contributions (spec 005, RF-1 to RF-3, RF-8, RF-9).
/// Every method throws [ApiException] when the call fails.
abstract interface class GoalsRepository {
  /// `GET /v1/goals`: the highest priority first.
  Future<List<Goal>> goals(CurrencyCatalog catalog);

  /// `POST /v1/goals`.
  Future<Goal> create(GoalDraft draft);

  /// `PATCH /v1/goals/{id}`: name, target, date and priority.
  Future<Goal> update(String id, GoalDraft draft);

  /// `DELETE /v1/goals/{id}`: no account changes.
  Future<void> delete(String id);

  /// `POST /v1/goals/{id}/contributions`, in the goal's currency: the
  /// money leaves [accountId] (spec 005, RF-21).
  Future<Goal> contribute(
    String id,
    Money amount, {
    required String accountId,
    required DateTime on,
    required String idempotencyKey,
  });

  /// `POST /v1/goals/{id}/withdrawals`: the saved money goes back to
  /// [accountId] (spec 005, RF-20).
  Future<Goal> withdraw(
    String id,
    Money amount, {
    required String accountId,
    required DateTime on,
    required String idempotencyKey,
  });
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioGoalsRepository implements GoalsRepository {
  DioGoalsRepository(this._dio);

  final Dio _dio;

  @override
  Future<List<Goal>> goals(CurrencyCatalog catalog) async {
    final response = await _send(() => _dio.get<List<dynamic>>('/v1/goals'));
    return [
      for (final row in response.data!.cast<Map<String, dynamic>>())
        Goal.fromJson(
          row,
          decimals: catalog.decimalsOf(row['currency'] as String),
        ),
    ];
  }

  @override
  Future<Goal> create(GoalDraft draft) async {
    final response = await _send(
      () => _dio.post<Map<String, dynamic>>('/v1/goals', data: draft.toJson()),
    );
    return Goal.fromJson(response.data!, decimals: draft.target.decimals);
  }

  @override
  Future<Goal> update(String id, GoalDraft draft) async {
    final response = await _send(
      () => _dio.patch<Map<String, dynamic>>(
        '/v1/goals/$id',
        data: draft.toJson(withCurrency: false),
      ),
    );
    return Goal.fromJson(response.data!, decimals: draft.target.decimals);
  }

  @override
  Future<void> delete(String id) =>
      _send(() => _dio.delete<void>('/v1/goals/$id'));

  @override
  Future<Goal> contribute(
    String id,
    Money amount, {
    required String accountId,
    required DateTime on,
    required String idempotencyKey,
  }) => _move('/v1/goals/$id/contributions', idempotencyKey, amount, {
    'amount': amount.toApi(),
    'account_id': accountId,
    'contributed_on': on.toIso8601String().substring(0, 10),
  });

  @override
  Future<Goal> withdraw(
    String id,
    Money amount, {
    required String accountId,
    required DateTime on,
    required String idempotencyKey,
  }) => _move('/v1/goals/$id/withdrawals', idempotencyKey, amount, {
    'amount': amount.toApi(),
    'account_id': accountId,
    'withdrawn_on': on.toIso8601String().substring(0, 10),
  });

  Future<Goal> _move(
    String path,
    String idempotencyKey,
    Money amount,
    Map<String, dynamic> data,
  ) async {
    final response = await _send(
      () => _dio.post<Map<String, dynamic>>(
        path,
        data: data,
        options: Options(headers: {'Idempotency-Key': idempotencyKey}),
      ),
    );
    return Goal.fromJson(
      response.data!['goal'] as Map<String, dynamic>,
      decimals: amount.decimals,
    );
  }

  Future<Response<T>> _send<T>(Future<Response<T>> Function() call) async {
    try {
      return await call();
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final goalsRepositoryProvider = Provider<GoalsRepository>(
  (ref) => DioGoalsRepository(ref.watch(dioProvider)),
);
