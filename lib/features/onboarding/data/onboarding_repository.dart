import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';

/// The API calls of the onboarding (spec 007). Every method throws
/// [ApiException] with the API `code` when the call fails.
abstract interface class OnboardingRepository {
  /// Whether the onboarding finished and which steps were saved (RF-10).
  Future<OnboardingStatus> status();

  Future<List<Country>> countries();

  Future<List<Institution>> institutions(String countryCode);

  Future<List<CurrencyOption>> currencies();

  /// Step 1: the main currency. Also seeds the initial categories (RF-12).
  Future<void> saveMainCurrency(String currency);

  Future<List<Category>> categories({String? type});

  /// Step 2. Returns the new account's id. The first one becomes the default.
  Future<String> createAccount(NewAccount account);

  /// `PATCH /v1/accounts/{id}`: a new opening balance for an account the
  /// onboarding already created (BUG-036). The API moves its balance by the
  /// difference.
  Future<void> updateOpeningBalance(String accountId, Money openingBalance);

  /// Steps 3 and 4, on the default account.
  Future<void> createRecurringRule(NewRecurringRule rule);

  /// Closes the onboarding (RF-7). [decimals] are the main currency's.
  Future<OnboardingSummary> complete({required int decimals});
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioOnboardingRepository implements OnboardingRepository {
  DioOnboardingRepository(this._dio);

  final Dio _dio;

  @override
  Future<OnboardingStatus> status() async => OnboardingStatus.fromJson(
    await _get<Map<String, dynamic>>('/v1/onboarding'),
  );

  @override
  Future<List<Country>> countries() async =>
      _list(await _get<List<dynamic>>('/v1/countries'), Country.fromJson);

  @override
  Future<List<Institution>> institutions(String countryCode) async => _list(
    await _get<List<dynamic>>(
      '/v1/institutions',
      query: {'country': countryCode},
    ),
    Institution.fromJson,
  );

  @override
  Future<List<CurrencyOption>> currencies() async => _list(
    await _get<List<dynamic>>('/v1/currencies'),
    CurrencyOption.fromJson,
  );

  @override
  Future<void> saveMainCurrency(String currency) => _send(
    () => _dio.put<void>('/v1/me/settings', data: {'main_currency': currency}),
  );

  @override
  Future<List<Category>> categories({String? type}) async => _list(
    await _get<List<dynamic>>('/v1/categories', query: {'type': ?type}),
    Category.fromJson,
  );

  @override
  Future<String> createAccount(NewAccount account) async {
    final response = await _send(
      () => _dio.post<Map<String, dynamic>>(
        '/v1/accounts',
        data: account.toJson(),
      ),
    );
    return response.data!['id'] as String;
  }

  @override
  Future<void> updateOpeningBalance(String accountId, Money openingBalance) =>
      _send(
        () => _dio.patch<void>(
          '/v1/accounts/$accountId',
          data: {'opening_balance': openingBalance.toApi()},
        ),
      );

  @override
  Future<void> createRecurringRule(NewRecurringRule rule) =>
      _send(() => _dio.post<void>('/v1/recurring-rules', data: rule.toJson()));

  @override
  Future<OnboardingSummary> complete({required int decimals}) async {
    final response = await _send(
      () => _dio.post<Map<String, dynamic>>('/v1/onboarding/complete'),
    );
    return OnboardingSummary.fromJson(response.data!, decimals: decimals);
  }

  Future<T> _get<T>(String path, {Map<String, dynamic>? query}) async {
    final response = await _send(
      () => _dio.get<T>(path, queryParameters: query),
    );
    return response.data as T;
  }

  Future<Response<T>> _send<T>(Future<Response<T>> Function() call) async {
    try {
      return await call();
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  List<T> _list<T>(
    List<dynamic> items,
    T Function(Map<String, dynamic>) fromJson,
  ) => [for (final item in items) fromJson(item as Map<String, dynamic>)];
}

final onboardingRepositoryProvider = Provider<OnboardingRepository>(
  (ref) => DioOnboardingRepository(ref.watch(dioProvider)),
);
