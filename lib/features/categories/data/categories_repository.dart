import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';

/// The user's categories (spec 007, RF-14 to RF-17). Throws
/// [ApiException] when the call fails.
abstract interface class CategoriesRepository {
  /// `GET /v1/categories`: both types, in the API's order.
  Future<List<TransactionCategory>> categories();

  /// `POST /v1/categories`.
  Future<TransactionCategory> create(CategoryDraft draft);

  /// `PATCH /v1/categories/{id}`.
  Future<TransactionCategory> update(String id, CategoryDraft draft);

  /// `DELETE /v1/categories/{id}`: its movements stay, without category.
  Future<void> delete(String id);
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioCategoriesRepository implements CategoriesRepository {
  DioCategoriesRepository(this._dio);

  final Dio _dio;

  @override
  Future<List<TransactionCategory>> categories() async {
    final response = await _send(
      () => _dio.get<List<dynamic>>('/v1/categories'),
    );
    return [
      for (final row in response.data!)
        TransactionCategory.fromJson(row as Map<String, dynamic>),
    ];
  }

  @override
  Future<TransactionCategory> create(CategoryDraft draft) async {
    final response = await _send(
      () => _dio.post<Map<String, dynamic>>(
        '/v1/categories',
        data: draft.toJson(),
      ),
    );
    return TransactionCategory.fromJson(response.data!);
  }

  @override
  Future<TransactionCategory> update(String id, CategoryDraft draft) async {
    final response = await _send(
      () => _dio.patch<Map<String, dynamic>>(
        '/v1/categories/$id',
        data: draft.toJson(),
      ),
    );
    return TransactionCategory.fromJson(response.data!);
  }

  @override
  Future<void> delete(String id) =>
      _send(() => _dio.delete<void>('/v1/categories/$id'));

  Future<Response<T>> _send<T>(Future<Response<T>> Function() call) async {
    try {
      return await call();
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// The starting categories of the onboarding, for the demo mode, kept in
/// memory with the API's name rule.
class DemoCategoriesRepository implements CategoriesRepository {
  DemoCategoriesRepository();

  late final List<TransactionCategory> rows = [
    for (final (id, name, type, icon, color, group) in _rows)
      TransactionCategory(
        id: id,
        name: name,
        type: CategoryType.fromApi(type),
        icon: icon,
        color: color,
        moneyFlowGroup: group,
      ),
  ];
  int _next = 0;

  static const List<(String, String, String, String, String, String?)> _rows = [
    ('c-food', 'Comida', 'expense', 'restaurant', '#D25A42', 'needs'),
    (
      'c-transport',
      'Transporte',
      'expense',
      'directions_bus',
      '#2E8A62',
      'needs',
    ),
    ('c-home', 'Vivienda', 'expense', 'home', '#3E4BD2', 'needs'),
    ('c-fun', 'Ocio', 'expense', 'movie', '#E2A93C', 'lifestyle'),
    (
      'c-subs',
      'Suscripciones',
      'expense',
      'subscriptions',
      '#7C3AED',
      'lifestyle',
    ),
    ('c-salary', 'Salario', 'income', 'payments', '#2E8A62', null),
    ('c-freelance', 'Independiente', 'income', 'work', '#3E4BD2', null),
  ];

  @override
  Future<List<TransactionCategory>> categories() async => [...rows];

  @override
  Future<TransactionCategory> create(CategoryDraft draft) async {
    _checkName(draft);
    final saved = draft.toCategory('c-new-${_next++}');
    rows.add(saved);
    return saved;
  }

  @override
  Future<TransactionCategory> update(String id, CategoryDraft draft) async {
    _checkName(draft, except: id);
    final index = rows.indexWhere((c) => c.id == id);
    if (index < 0) throw const ApiException(ApiException.notFound);
    return rows[index] = draft.toCategory(id);
  }

  @override
  Future<void> delete(String id) async => rows.removeWhere((c) => c.id == id);

  void _checkName(CategoryDraft draft, {String? except}) {
    final name = draft.name.trim().toLowerCase();
    if (rows.any(
      (c) =>
          c.id != except &&
          c.type == draft.type &&
          c.name.toLowerCase() == name,
    )) {
      throw const ApiException(ApiException.categoryNameTaken);
    }
  }
}

final categoriesRepositoryProvider = Provider<CategoriesRepository>(
  (ref) => DioCategoriesRepository(ref.watch(dioProvider)),
);
