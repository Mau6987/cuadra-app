import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/money_flow/domain/money_flow.dart';

/// The Money Flow reports (spec 004). Throws [ApiException] on failure.
abstract interface class MoneyFlowRepository {
  /// `GET /v1/reports/money-flow?currency=&period=`: the month of [month],
  /// or the current period when it is null.
  Future<MoneyFlowReport> report(CurrencyInfo currency, {DateTime? month});

  /// `GET /v1/reports/money-flow/categories?group=&currency=&period=`.
  Future<List<MoneyFlowCategory>> categories(
    MoneyFlowGroup group,
    CurrencyInfo currency, {
    DateTime? month,
  });
}

/// `period=YYYY-MM`, the month the reports cover.
Map<String, dynamic> _period(DateTime? month) => {
  if (month != null)
    'period':
        '${month.year.toString().padLeft(4, '0')}-'
        '${month.month.toString().padLeft(2, '0')}',
};

// Hand-written until the backend's openapi.json drives lib/api/.
class DioMoneyFlowRepository implements MoneyFlowRepository {
  DioMoneyFlowRepository(this._dio);

  final Dio _dio;

  @override
  Future<MoneyFlowReport> report(
    CurrencyInfo currency, {
    DateTime? month,
  }) async => MoneyFlowReport.fromJson(
    await _get('/v1/reports/money-flow', {
      'currency': currency.code,
      ..._period(month),
    }),
    decimals: currency.decimals,
  );

  @override
  Future<List<MoneyFlowCategory>> categories(
    MoneyFlowGroup group,
    CurrencyInfo currency, {
    DateTime? month,
  }) async {
    final body = await _get('/v1/reports/money-flow/categories', {
      'group': group.api,
      'currency': currency.code,
      ..._period(month),
    });
    return [
      for (final row in body['items'] as List<dynamic>)
        MoneyFlowCategory.fromJson(
          row as Map<String, dynamic>,
          currency: currency.code,
          decimals: currency.decimals,
        ),
    ];
  }

  Future<Map<String, dynamic>> _get(
    String path,
    Map<String, dynamic> query,
  ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: query,
      );
      return response.data!;
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// The mockup's numbers ("Money Flow"), for the demo mode: the same for
/// every month, over the demo catalog's categories.
class DemoMoneyFlowRepository implements MoneyFlowRepository {
  const DemoMoneyFlowRepository();

  @override
  Future<MoneyFlowReport> report(
    CurrencyInfo currency, {
    DateTime? month,
  }) async {
    final start = month ?? DateTime(2026, 10);
    final end = DateTime(start.year, start.month + 1, 0);
    String day(DateTime d) => d.toIso8601String().substring(0, 10);
    return MoneyFlowReport.fromJson({
      'currency': currency.code,
      'period_starts_on': day(start),
      'period_ends_on': day(end),
      'nodes': currency.isMain
          ? {
              'income': '3000.00',
              'needs': '820.00',
              'lifestyle': '420.00',
              'goals': '800.00',
              'available': '960.00',
            }
          : {
              'income': '0.00',
              'needs': '15.00',
              'lifestyle': '0.00',
              'goals': '0.00',
              'available': '-15.00',
            },
    }, decimals: currency.decimals);
  }

  @override
  Future<List<MoneyFlowCategory>> categories(
    MoneyFlowGroup group,
    CurrencyInfo currency, {
    DateTime? month,
  }) async => [
    for (final (id, name, amount)
        in group == MoneyFlowGroup.needs
            ? const [
                ('c-home', 'Vivienda', '500.00'),
                ('c-transport', 'Transporte', '140.00'),
                ('c-food', 'Comida', '120.00'),
                (null, null, '60.00'),
              ]
            : const [
                ('c-fun', 'Ocio', '180.00'),
                ('c-subs', 'Suscripciones', '110.00'),
                ('c-coffee', 'Café', '90.00'),
                ('c-travel', 'Viajes', '40.00'),
              ])
      MoneyFlowCategory.fromJson(
        {'category_id': id, 'name': name, 'amount': amount},
        currency: currency.code,
        decimals: currency.decimals,
      ),
  ];
}

final moneyFlowRepositoryProvider = Provider<MoneyFlowRepository>(
  (ref) => DioMoneyFlowRepository(ref.watch(dioProvider)),
);
