import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';

/// The API calls of the accounts screens (spec 002). Every method throws
/// [ApiException] with the API `code` when the call fails.
abstract interface class AccountsRepository {
  /// `GET /v1/currencies`: Mis monedas first, then the rest.
  Future<CurrencyCatalog> currencies();

  /// `GET /v1/accounts`: the active ones, the default first.
  Future<List<Account>> accounts(CurrencyCatalog catalog);

  /// `POST /v1/accounts`.
  Future<Account> create(AccountDraft draft, CurrencyCatalog catalog);

  /// `PATCH /v1/accounts/{id}`: only what is sent changes. A currency that
  /// can no longer change answers `account_currency_locked` (RF-15).
  Future<Account> update(
    String id, {
    required CurrencyCatalog catalog,
    String? name,
    String? currency,
  });

  /// `GET /v1/countries` and `GET /v1/institutions?country=`: the banks of
  /// the country whose local currency is [currency], for a card.
  Future<List<Institution>> institutionsFor(String currency);
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioAccountsRepository implements AccountsRepository {
  DioAccountsRepository(this._dio);

  final Dio _dio;

  @override
  Future<CurrencyCatalog> currencies() async => CurrencyCatalog([
    for (final row in await _get<List<dynamic>>('/v1/currencies'))
      CurrencyInfo.fromJson(row as Map<String, dynamic>),
  ]);

  @override
  Future<List<Account>> accounts(CurrencyCatalog catalog) async => [
    for (final row in await _get<List<dynamic>>('/v1/accounts'))
      _account(row as Map<String, dynamic>, catalog),
  ];

  @override
  Future<Account> create(AccountDraft draft, CurrencyCatalog catalog) async {
    final response = await _send(
      () =>
          _dio.post<Map<String, dynamic>>('/v1/accounts', data: draft.toJson()),
    );
    return _account(response.data!, catalog);
  }

  @override
  Future<Account> update(
    String id, {
    required CurrencyCatalog catalog,
    String? name,
    String? currency,
  }) async {
    final response = await _send(
      () => _dio.patch<Map<String, dynamic>>(
        '/v1/accounts/$id',
        data: {'name': ?name, 'currency': ?currency},
      ),
    );
    return _account(response.data!, catalog);
  }

  @override
  Future<List<Institution>> institutionsFor(String currency) async {
    final countries = await _get<List<dynamic>>('/v1/countries');
    final country = countries.cast<Map<String, dynamic>>().where(
      (c) => c['currency'] == currency,
    );
    if (country.isEmpty) return const [];
    return [
      for (final row in await _get<List<dynamic>>(
        '/v1/institutions',
        query: {'country': country.first['code']},
      ))
        Institution.fromJson(row as Map<String, dynamic>),
    ];
  }

  Account _account(Map<String, dynamic> json, CurrencyCatalog catalog) =>
      Account.fromJson(
        json,
        decimals: catalog.decimalsOf(json['currency'] as String),
      );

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
}

final accountsRepositoryProvider = Provider<AccountsRepository>(
  (ref) => DioAccountsRepository(ref.watch(dioProvider)),
);
