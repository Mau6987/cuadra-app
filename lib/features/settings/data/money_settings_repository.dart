import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';

/// The main currency, Mis monedas and the planned savings (spec 002, RF-13
/// and RF-14; spec 003, RF-4). Every method throws [ApiException] when the
/// call fails.
abstract interface class MoneySettingsRepository {
  /// The planned savings of the period, in the main currency; null when
  /// they were never set. The API has no `GET /v1/me/settings`: they come
  /// in Safe to Spend's breakdown (`GET /v1/safe-to-spend`).
  Future<Money?> plannedSavings(CurrencyCatalog catalog);

  /// `PUT /v1/me/settings` with `main_currency`.
  Future<void> setMainCurrency(String code);

  /// `PUT /v1/me/settings` with `planned_savings`.
  Future<void> setPlannedSavings(Money amount);

  /// `PUT /v1/me/currencies/{code}`.
  Future<void> addCurrency(String code);

  /// `DELETE /v1/me/currencies/{code}`: `currency_in_use` for the main one
  /// or one with active accounts.
  Future<void> removeCurrency(String code);
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioMoneySettingsRepository implements MoneySettingsRepository {
  DioMoneySettingsRepository(this._dio);

  final Dio _dio;

  @override
  Future<Money?> plannedSavings(CurrencyCatalog catalog) async {
    final json = (await _send(
      () => _dio.get<Map<String, dynamic>>('/v1/safe-to-spend'),
    )).data!;
    final value = json['planned_savings'] as String?;
    if (value == null) return null;
    final currency = json['currency'] as String;
    return Money.fromApi(
      value,
      currency,
      decimals: catalog.decimalsOf(currency),
    );
  }

  @override
  Future<void> setMainCurrency(String code) => _send(
    () => _dio.put<void>('/v1/me/settings', data: {'main_currency': code}),
  );

  @override
  Future<void> setPlannedSavings(Money amount) => _send(
    () => _dio.put<void>(
      '/v1/me/settings',
      data: {'planned_savings': amount.toApi()},
    ),
  );

  @override
  Future<void> addCurrency(String code) =>
      _send(() => _dio.put<void>('/v1/me/currencies/$code'));

  @override
  Future<void> removeCurrency(String code) =>
      _send(() => _dio.delete<void>('/v1/me/currencies/$code'));

  Future<Response<T>> _send<T>(Future<Response<T>> Function() call) async {
    try {
      return await call();
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final moneySettingsRepositoryProvider = Provider<MoneySettingsRepository>(
  (ref) => DioMoneySettingsRepository(ref.watch(dioProvider)),
);
