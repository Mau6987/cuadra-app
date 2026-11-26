import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/movements/data/movements_repository.dart';
import 'package:moneymap_app/features/movements/domain/goal_movement.dart';
import 'package:moneymap_app/features/movements/domain/movements_query.dart';

/// REQ-056: the goals' contributions and withdrawals for the "Metas" filter
/// of Movimientos. They move money from an account but are not movements of
/// `/v1/transactions`. Throws [ApiException] when the call fails.
abstract interface class GoalMovementsRepository {
  /// `GET /v1/goals/movements` with the account and dates of [query] (the
  /// search and the category do not apply): the newest first, by pages.
  Future<GoalMovementsPage> page(
    CurrencyCatalog catalog, {
    MovementsQuery query = const MovementsQuery(),
    String? cursor,
  });
}

class DioGoalMovementsRepository implements GoalMovementsRepository {
  DioGoalMovementsRepository(this._dio);

  final Dio _dio;

  @override
  Future<GoalMovementsPage> page(
    CurrencyCatalog catalog, {
    MovementsQuery query = const MovementsQuery(),
    String? cursor,
  }) async {
    final parameters = query.toParameters()
      ..remove('q')
      ..remove('category_id');
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/v1/goals/movements',
        queryParameters: {
          'limit': movementsPageSize,
          ...parameters,
          'cursor': ?cursor,
        },
      );
      final body = response.data!;
      return GoalMovementsPage(
        items: [
          for (final row in body['items'] as List<dynamic>)
            _movement(row as Map<String, dynamic>, catalog),
        ],
        nextCursor: body['next_cursor'] as String?,
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  GoalMovement _movement(Map<String, dynamic> json, CurrencyCatalog catalog) =>
      GoalMovement.fromJson(
        json,
        decimals: catalog.decimalsOf(json['currency'] as String),
      );
}

/// [GoalMovementsRepository] in memory for the demo mode, over the demo
/// accounts: two contributions and a withdrawal of one goal.
class DemoGoalMovementsRepository implements GoalMovementsRepository {
  DemoGoalMovementsRepository();

  final List<Map<String, dynamic>> rows = [
    _row('gm3', 'withdrawal', 'demo-cash', '100.00', '2026-10-16'),
    _row('gm2', 'contribution', 'demo-bnb', '300.00', '2026-10-10'),
    _row('gm1', 'contribution', 'demo-cash', '200.00', '2026-09-25'),
  ];

  static Map<String, dynamic> _row(
    String id,
    String kind,
    String account,
    String amount,
    String day,
  ) => {
    'id': id,
    'kind': kind,
    'goal_id': 'g1',
    'goal_name': 'Fondo de emergencia',
    'account_id': account,
    'amount': amount,
    'currency': 'BOB',
    'occurred_on': day,
  };

  @override
  Future<GoalMovementsPage> page(
    CurrencyCatalog catalog, {
    MovementsQuery query = const MovementsQuery(),
    String? cursor,
  }) async {
    final items = [
      for (final row in rows)
        if (_matches(row, query))
          GoalMovement.fromJson(
            row,
            decimals: catalog.decimalsOf(row['currency'] as String),
          ),
    ];
    return GoalMovementsPage(items: items);
  }

  bool _matches(Map<String, dynamic> row, MovementsQuery query) {
    final day = DateTime.parse(row['occurred_on'] as String);
    if (query.accountId != null && row['account_id'] != query.accountId) {
      return false;
    }
    if (query.from != null && day.isBefore(query.from!)) return false;
    if (query.to != null && day.isAfter(query.to!)) return false;
    return true;
  }
}

final goalMovementsRepositoryProvider = Provider<GoalMovementsRepository>(
  (ref) => DioGoalMovementsRepository(ref.watch(dioProvider)),
);
