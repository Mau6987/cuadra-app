import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/billing/domain/plan.dart';

/// The plans and the user's own (backend spec 011). Throws [ApiException]
/// when the call fails.
abstract interface class PlansRepository {
  /// `GET /v1/plans`: from the free one up.
  Future<List<Plan>> plans();

  /// `GET /v1/me/plan`: the plan that applies today and how much is used.
  Future<MyPlan> myPlan();

  /// `PUT /v1/me/plan` (MM-187): moves to the plan [code] right away, with
  /// no charge yet, and answers the new plan.
  Future<MyPlan> changePlan(String code);
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioPlansRepository implements PlansRepository {
  DioPlansRepository(this._dio);

  final Dio _dio;

  @override
  Future<List<Plan>> plans() async {
    try {
      final response = await _dio.get<List<dynamic>>('/v1/plans');
      return [
        for (final plan in response.data!)
          Plan.fromJson(plan as Map<String, dynamic>),
      ];
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  @override
  Future<MyPlan> myPlan() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/v1/me/plan');
      return MyPlan.fromJson(response.data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  @override
  Future<MyPlan> changePlan(String code) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        '/v1/me/plan',
        data: {'code': code},
      );
      return MyPlan.fromJson(response.data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// The plans of the API (`docs/api.md`, `GET /v1/plans`), Gratuito and
/// Premium, for the demo mode: nobody can buy them yet.
class DemoPlansRepository implements PlansRepository {
  DemoPlansRepository();

  /// The demo starts on the free plan and remembers the one picked.
  String _current = 'free';

  static Map<String, dynamic> _feature(
    String key,
    String description,
    int? limit, {
    String? period = 'total',
    int? used,
  }) => {
    'key': key,
    'description': description,
    'enabled': true,
    'limit': limit,
    'period': period,
    'used': ?used,
  };

  static List<Map<String, dynamic>> _features(
    List<int?> limits, {
    bool story = false,
    List<int>? used,
  }) => [
    _feature('finance.currencies', 'Monedas', limits[0], used: used?[0]),
    _feature('finance.cards', 'Tarjetas activas', limits[1], used: used?[1]),
    _feature('goals.active', 'Metas activas', limits[2], used: used?[2]),
    _feature('planning.budgets', 'Presupuestos', limits[3], used: used?[3]),
    _feature(
      'ai.voice',
      'Registros por voz al mes',
      limits[4],
      period: 'month',
      used: used?[4],
    ),
    _feature(
      'planning.affordability_checks',
      'Consultas de Can I Afford It? al mes',
      limits[5],
      period: 'month',
      used: used?[5],
    ),
    {
      'key': 'reports.money_story',
      'description': 'Money Story del mes',
      'enabled': story,
      'limit': null,
      'period': null,
    },
  ];

  static Map<String, dynamic> _price(
    String monthly,
    String yearly,
    String perMonth,
  ) => {
    'currency': 'BOB',
    'monthly': monthly,
    'yearly': yearly,
    'yearly_per_month': perMonth,
    'yearly_saving_pct': '16.7',
    'purchasable': false,
  };

  @override
  Future<List<Plan>> plans() async => _catalog();

  /// The plans, apart from [plans] so the plan of the user does not count
  /// as a call to the list.
  static List<Plan> _catalog() => [
    Plan.fromJson({
      'code': 'free',
      'name': 'Gratuito',
      'description': 'Lo esencial para empezar.',
      'tier': 0,
      'prices': const <dynamic>[],
      'features': _features([1, 1, null, 3, 30, 10]),
    }),
    Plan.fromJson({
      'code': 'paid_3',
      'name': 'Premium',
      'description': 'Todo sin límites.',
      'tier': 3,
      'prices': [_price('79.00', '790.00', '65.83')],
      'features': _features([null, null, null, null, null, null], story: true),
    }),
  ];

  @override
  Future<MyPlan> myPlan() async {
    final plan = _catalog().firstWhere((p) => p.code == _current);
    const used = [1, 1, 1, 2, 4, 3];
    return MyPlan(
      code: plan.code,
      name: plan.name,
      tier: plan.tier,
      status: plan.isFree ? 'free' : 'active',
      features: [
        for (final (i, f) in plan.features.indexed)
          PlanFeature(
            key: f.key,
            description: f.description,
            enabled: f.enabled,
            limit: f.limit,
            period: f.period,
            used: f.isSwitch || i >= used.length ? null : used[i],
          ),
      ],
    );
  }

  @override
  Future<MyPlan> changePlan(String code) async {
    if (!_catalog().any((p) => p.code == code)) {
      throw const ApiException(ApiException.notFound);
    }
    _current = code;
    return await myPlan();
  }
}

final plansRepositoryProvider = Provider<PlansRepository>(
  (ref) => DioPlansRepository(ref.watch(dioProvider)),
);
