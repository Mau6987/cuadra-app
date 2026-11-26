import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/forecast/domain/forecast.dart';

/// The Financial Forecast (backend spec 010). Throws [ApiException] when
/// the call fails.
abstract interface class ForecastRepository {
  /// `GET /v1/forecast?currency=`: the balance of [currency] in 30, 60 and
  /// 90 days, with the [decimals] of that currency.
  Future<Forecast> forecast(String currency, {required int decimals});
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioForecastRepository implements ForecastRepository {
  DioForecastRepository(this._dio);

  final Dio _dio;

  @override
  Future<Forecast> forecast(String currency, {required int decimals}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/v1/forecast',
        queryParameters: {'currency': currency},
      );
      return Forecast.fromJson(response.data!, decimals: decimals);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// The mockup "Forecast" for the demo mode: the PRD §6.18 example in
/// bolivianos (Bs 2.500 today, Bs 3.000 in 30 days) and smaller numbers
/// for the other currencies.
class DemoForecastRepository implements ForecastRepository {
  const DemoForecastRepository();

  /// Balance today, recurring income, recurring expenses, goals, variable
  /// spending: a month of each.
  static const _months = {
    'BOB': ('2500.00', '3000.00', '700.00', '300.00', '1500.00'),
    'USD': ('470.00', '800.00', '300.00', '0.00', '450.00'),
    'EUR': ('40.00', '0.00', '0.00', '0.00', '0.00'),
  };

  static final today = DateTime(2026, 10, 21);

  @override
  Future<Forecast> forecast(String currency, {required int decimals}) async {
    final (balance, income, expenses, goals, variable) =
        _months[currency] ?? ('0.00', '0.00', '0.00', '0.00', '0.00');
    return Forecast.fromJson({
      'currency': currency,
      'balance': balance,
      'points': forecastDemoPoints(
        currency,
        balance: balance,
        monthly: [income, '-$expenses', '-$goals', '-$variable'],
        decimals: decimals,
      ),
      'goes_negative_on': null,
      'limited_history': false,
      'assumptions': {
        'recurring_income': income,
        'recurring_expenses': expenses,
        'goal_contributions': goals,
        'variable_spending': variable,
        'history_months': 3,
      },
    }, decimals: decimals);
  }
}

/// The three points of a demo, a month apart from
/// [DemoForecastRepository.today]:
/// the API's job, done here only for the made-up numbers.
List<Map<String, dynamic>> forecastDemoPoints(
  String currency, {
  required String balance,
  required List<String> monthly,
  required int decimals,
}) {
  final start = Decimal.parse(balance);
  final change = monthly.map(Decimal.parse).fold(Decimal.zero, (a, b) => a + b);
  return [
    for (final n in [1, 2, 3])
      {
        'days': 30 * n,
        'on': DemoForecastRepository.today
            .add(Duration(days: 30 * n))
            .toIso8601String()
            .substring(0, 10),
        'balance': (start + change * Decimal.fromInt(n)).toStringAsFixed(
          decimals,
        ),
      },
  ];
}

final forecastRepositoryProvider = Provider<ForecastRepository>(
  (ref) => DioForecastRepository(ref.watch(dioProvider)),
);
