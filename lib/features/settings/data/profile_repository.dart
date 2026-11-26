import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/settings/domain/profile.dart';

/// The profile in "Ajustes" (spec 001, RF-10 and RF-11). Throws
/// [ApiException] when the call fails.
abstract interface class ProfileRepository {
  /// `GET /v1/me`.
  Future<Profile> profile();

  /// `PATCH /v1/me` with only [changes]; answers the saved profile.
  Future<Profile> update(Map<String, Object?> changes);
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioProfileRepository implements ProfileRepository {
  DioProfileRepository(this._dio);

  final Dio _dio;

  @override
  Future<Profile> profile() =>
      _send(() => _dio.get<Map<String, dynamic>>('/v1/me'));

  @override
  Future<Profile> update(Map<String, Object?> changes) =>
      _send(() => _dio.patch<Map<String, dynamic>>('/v1/me', data: changes));

  Future<Profile> _send(
    Future<Response<Map<String, dynamic>>> Function() call,
  ) async {
    try {
      return Profile.fromJson((await call()).data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// The demo's Ana López, kept in memory.
class DemoProfileRepository implements ProfileRepository {
  DemoProfileRepository();

  Map<String, dynamic> row = {
    'email': 'ana@demo.com',
    'first_name': 'Ana',
    'last_name': 'López',
    'display_name': 'Ana',
    'country_code': 'BO',
    'city': 'La Paz',
    'occupation': 'employee',
  };

  final updates = <Map<String, Object?>>[];

  @override
  Future<Profile> profile() async => Profile.fromJson(row);

  @override
  Future<Profile> update(Map<String, Object?> changes) async {
    updates.add(changes);
    row = {...row, ...changes};
    return Profile.fromJson(row);
  }
}

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => DioProfileRepository(ref.watch(dioProvider)),
);
