import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/agenda/domain/agenda_event.dart';

abstract interface class AgendaRepository {
  /// Lista eventos en el rango `[from, to]` con ocurrencias expandidas (RF-2).
  Future<List<AgendaEvent>> getEvents({
    required DateTime from,
    required DateTime to,
    String? kind,
    String? activityType,
  });

  /// Lista las próximas ocurrencias desde el momento actual (RF-6).
  Future<List<AgendaEvent>> getUpcoming({int limit = 10});

  /// Obtiene un evento base por su ID (RF-3).
  Future<AgendaEvent> getEvent(String id);

  /// Crea un nuevo evento o recordatorio (RF-1 / RF-5 / RF-6).
  Future<AgendaEvent> create(AgendaEventDraft draft);

  /// Actualiza solo los campos cambiados de un evento (RF-8).
  Future<AgendaEvent> update(String id, Map<String, dynamic> patch);

  /// Borra lógicamente un evento (RF-7).
  Future<void> delete(String id);
}

class DioAgendaRepository implements AgendaRepository {
  DioAgendaRepository(this._dio);

  final Dio _dio;

  @override
  Future<List<AgendaEvent>> getEvents({
    required DateTime from,
    required DateTime to,
    String? kind,
    String? activityType,
  }) async {
    final query = <String, dynamic>{
      'from': from.toUtc().toIso8601String(),
      'to': to.toUtc().toIso8601String(),
      'kind': ?kind,
      'activity_type': ?activityType,
    };

    final response = await _send(
      () => _dio.get<List<dynamic>>('/v1/agenda', queryParameters: query),
    );
    return [
      for (final row in response.data!.cast<Map<String, dynamic>>())
        AgendaEvent.fromJson(row),
    ];
  }

  @override
  Future<List<AgendaEvent>> getUpcoming({int limit = 10}) async {
    final response = await _send(
      () => _dio.get<List<dynamic>>(
        '/v1/agenda/upcoming',
        queryParameters: {'limit': limit},
      ),
    );
    return [
      for (final row in response.data!.cast<Map<String, dynamic>>())
        AgendaEvent.fromJson(row),
    ];
  }

  @override
  Future<AgendaEvent> getEvent(String id) async {
    final response = await _send(
      () => _dio.get<Map<String, dynamic>>('/v1/agenda/$id'),
    );
    return AgendaEvent.fromJson(response.data!);
  }

  @override
  Future<AgendaEvent> create(AgendaEventDraft draft) async {
    final response = await _send(
      () => _dio.post<Map<String, dynamic>>('/v1/agenda', data: draft.toJson()),
    );
    return AgendaEvent.fromJson(response.data!);
  }

  @override
  Future<AgendaEvent> update(String id, Map<String, dynamic> patch) async {
    final response = await _send(
      () => _dio.patch<Map<String, dynamic>>('/v1/agenda/$id', data: patch),
    );
    return AgendaEvent.fromJson(response.data!);
  }

  @override
  Future<void> delete(String id) async {
    await _send(() => _dio.delete<void>('/v1/agenda/$id'));
  }

  Future<Response<T>> _send<T>(Future<Response<T>> Function() call) async {
    try {
      return await call();
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final agendaRepositoryProvider = Provider<AgendaRepository>(
  (ref) => DioAgendaRepository(ref.watch(dioProvider)),
);
