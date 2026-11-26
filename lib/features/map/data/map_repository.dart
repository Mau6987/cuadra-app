import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/demo/demo_mode.dart';
import 'package:moneymap_app/features/forecast/domain/forecast.dart';
import 'package:moneymap_app/features/map/data/static_map_repository.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';

/// The API calls of the Map and Safe to Spend (specs 003 and 004). Every
/// method throws [ApiException] with the API `code` when the call fails.
abstract interface class MapRepository {
  /// `GET /v1/balances`: one row per currency with accounts.
  Future<List<CurrencyBalance>> balances();

  /// `GET /v1/currencies`: symbols and decimals.
  Future<List<CatalogCurrency>> currencies();

  /// `GET /v1/safe-to-spend?currency=XXX`.
  Future<SafeToSpend> safeToSpend(MapCurrency currency);

  /// `GET /v1/reports/position?currency=XXX`, for the current period, or
  /// for the calendar month [period] (`AAAA-MM`, BUG-025).
  Future<FinancialPosition> position(MapCurrency currency, {String? period});

  /// `GET /v1/me`: the name for the avatar's initials.
  Future<MapProfile> profile();

  /// `GET /v1/accounts`, only the ones in [currency]. Not in the API yet:
  /// listing accounts has no requirement in the backend (`docs/api.md`,
  /// "Huecos que faltan cerrar").
  Future<List<MapAccount>> accounts(MapCurrency currency);

  /// `GET /v1/onboarding`: how many recurring incomes and expenses exist.
  Future<MapSetup> setup();

  /// `GET /v1/reports/money-flow?currency=XXX`, for the current period.
  /// Planned in the API (backend spec 004).
  Future<MoneyFlowSummary> moneyFlow(MapCurrency currency);

  /// `GET /v1/forecast?currency=XXX`, for the card "En 30 días".
  Future<Forecast> forecast(MapCurrency currency);
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioMapRepository implements MapRepository {
  DioMapRepository(this._dio);

  final Dio _dio;

  @override
  Future<List<CurrencyBalance>> balances() async => [
    for (final row in await _get<List<dynamic>>('/v1/balances'))
      CurrencyBalance.fromJson(row as Map<String, dynamic>),
  ];

  @override
  Future<List<CatalogCurrency>> currencies() async => [
    for (final row in await _get<List<dynamic>>('/v1/currencies'))
      CatalogCurrency.fromJson(row as Map<String, dynamic>),
  ];

  @override
  Future<SafeToSpend> safeToSpend(MapCurrency currency) async =>
      SafeToSpend.fromJson(
        safeToSpendFromApi(
          await _get<Map<String, dynamic>>(
            '/v1/safe-to-spend',
            query: {'currency': currency.code},
          ),
        ),
        decimals: currency.decimals,
      );

  @override
  Future<FinancialPosition> position(
    MapCurrency currency, {
    String? period,
  }) async => FinancialPosition.fromJson(
    positionFromApi(
      await _get<Map<String, dynamic>>(
        '/v1/reports/position',
        query: {'currency': currency.code, 'period': ?period},
      ),
    ),
    decimals: currency.decimals,
  );

  @override
  Future<MapProfile> profile() async =>
      MapProfile.fromJson(await _get<Map<String, dynamic>>('/v1/me'));

  @override
  Future<List<MapAccount>> accounts(MapCurrency currency) async => [
    for (final row in await _get<List<dynamic>>('/v1/accounts'))
      if ((row as Map<String, dynamic>)['currency'] == currency.code)
        MapAccount.fromJson(row, decimals: currency.decimals),
  ];

  @override
  Future<MapSetup> setup() async =>
      MapSetup.fromJson(await _get<Map<String, dynamic>>('/v1/onboarding'));

  @override
  Future<MoneyFlowSummary> moneyFlow(MapCurrency currency) async =>
      MoneyFlowSummary.fromJson(
        moneyFlowFromApi(
          await _get<Map<String, dynamic>>(
            '/v1/reports/money-flow',
            query: {'currency': currency.code},
          ),
        ),
        decimals: currency.decimals,
      );

  @override
  Future<Forecast> forecast(MapCurrency currency) async => Forecast.fromJson(
    await _get<Map<String, dynamic>>(
      '/v1/forecast',
      query: {'currency': currency.code},
    ),
    decimals: currency.decimals,
  );

  Future<T> _get<T>(String path, {Map<String, dynamic>? query}) async {
    try {
      final response = await _dio.get<T>(path, queryParameters: query);
      return response.data as T;
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// `GET /v1/safe-to-spend` as `docs/api.md` returns it (`amount` and a
/// `breakdown`), in the flat shape the Map's models read.
Map<String, dynamic> safeToSpendFromApi(Map<String, dynamic> json) => {
  ...json,
  ...?json['breakdown'] as Map<String, dynamic>?,
  'safe_to_spend': json['amount'],
};

/// `GET /v1/reports/position`: today's balance comes as `available_balance`.
Map<String, dynamic> positionFromApi(Map<String, dynamic> json) => {
  ...json,
  'balance': json['available_balance'],
};

/// `GET /v1/reports/money-flow`: the five amounts come under `nodes`.
Map<String, dynamic> moneyFlowFromApi(Map<String, dynamic> json) => {
  ...json,
  ...?json['nodes'] as Map<String, dynamic>?,
};

/// The Map asks the API (MM-184): the backend has every endpoint now, and
/// the mockup's numbers (BOB, USD and EUR) made a user with one currency see
/// three. Only the demo build keeps them, unless `--dart-define=MAP_API=true`.
const mapApiEnabled = bool.fromEnvironment(
  'MAP_API',
  defaultValue: !isDemoMode,
);

/// In the demo, `--dart-define=MAP_EMPTY=true` shows the mockup's empty
/// Map ("10d · Map · sin datos").
const mapEmptyDemo = bool.fromEnvironment('MAP_EMPTY');

final mapRepositoryProvider = Provider<MapRepository>(
  (ref) => mapApiEnabled
      ? DioMapRepository(ref.watch(dioProvider))
      : const StaticMapRepository(),
);
