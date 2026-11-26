import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';

/// The personalization saved in the API, so it follows the user to every
/// device (spec 001, RF-13 to RF-17). Throws [ApiException] on failure.
abstract interface class PreferencesRepository {
  /// `GET /v1/me/preferences`.
  Future<UserPreferences> preferences();

  /// `PATCH /v1/me/preferences` with the whole set; answers what was saved.
  Future<UserPreferences> save(UserPreferences preferences);
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioPreferencesRepository implements PreferencesRepository {
  DioPreferencesRepository(this._dio);

  final Dio _dio;

  @override
  Future<UserPreferences> preferences() =>
      _send(() => _dio.get<Map<String, dynamic>>('/v1/me/preferences'));

  @override
  Future<UserPreferences> save(UserPreferences preferences) => _send(
    () => _dio.patch<Map<String, dynamic>>(
      '/v1/me/preferences',
      data: preferences.toJson(),
    ),
  );

  Future<UserPreferences> _send(
    Future<Response<Map<String, dynamic>>> Function() call,
  ) async {
    try {
      return UserPreferences.fromJson((await call()).data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// In memory, for the demo mode and the tests. [failNext] makes the next
/// save fail as if there were no connection.
class InMemoryPreferencesRepository implements PreferencesRepository {
  InMemoryPreferencesRepository([this.saved = const UserPreferences()]);

  UserPreferences saved;
  bool failNext = false;

  @override
  Future<UserPreferences> preferences() async => saved;

  @override
  Future<UserPreferences> save(UserPreferences preferences) async {
    if (failNext) {
      failNext = false;
      throw const ApiException(ApiException.network);
    }
    return saved = preferences;
  }
}

final preferencesRepositoryProvider = Provider<PreferencesRepository>(
  (ref) => DioPreferencesRepository(ref.watch(dioProvider)),
);
