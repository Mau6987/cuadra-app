import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/notifications/domain/notification_setting.dart';

/// Which notices the user gets (spec 006, RF-11 and RF-12). Every method
/// throws [ApiException] when the call fails.
abstract interface class NotificationSettingsRepository {
  /// `GET /v1/me/notification-settings`.
  Future<List<NotificationSetting>> settings();

  /// `PUT /v1/me/notification-settings` with only [type].
  Future<void> set(String type, {required bool enabled});
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioNotificationSettingsRepository
    implements NotificationSettingsRepository {
  DioNotificationSettingsRepository(this._dio);

  final Dio _dio;

  @override
  Future<List<NotificationSetting>> settings() async {
    final response = await _send(
      () => _dio.get<Map<String, dynamic>>('/v1/me/notification-settings'),
    );
    return [
      for (final row
          in (response.data!['items'] as List<dynamic>)
              .cast<Map<String, dynamic>>())
        NotificationSetting.fromJson(row),
    ];
  }

  @override
  Future<void> set(String type, {required bool enabled}) => _send(
    () => _dio.put<void>(
      '/v1/me/notification-settings',
      data: {
        'items': [
          {'type': type, 'enabled': enabled},
        ],
      },
    ),
  );

  Future<Response<T>> _send<T>(Future<Response<T>> Function() call) async {
    try {
      return await call();
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// The demo's notices, in memory, as the API seeds them.
class DemoNotificationSettingsRepository
    implements NotificationSettingsRepository {
  final rows = <NotificationSetting>[
    for (final (type, description, canDisable) in const [
      ('money_story.ready', 'Tu Monthly Money Story está lista', true),
      ('recurring.due_soon', 'Se acerca un pago o ingreso recurrente', true),
      (
        'goal.milestone',
        'Te falta poco para el próximo hito de una meta',
        true,
      ),
      ('goal.achieved', 'Alcanzaste una meta', true),
      (
        'budget.threshold',
        'Usaste el 80 % del presupuesto de una categoría',
        true,
      ),
      ('budget.exceeded', 'Superaste el presupuesto de una categoría', true),
      ('security.new_login', 'Nuevo inicio de sesión en tu cuenta', false),
    ])
      NotificationSetting(
        type: type,
        description: description,
        enabled: true,
        canDisable: canDisable,
      ),
  ];

  @override
  Future<List<NotificationSetting>> settings() async => List.of(rows);

  @override
  Future<void> set(String type, {required bool enabled}) async {
    final i = rows.indexWhere((r) => r.type == type);
    if (i < 0 || !rows[i].canDisable) {
      throw const ApiException(ApiException.validationError);
    }
    rows[i] = rows[i].withEnabled(enabled: enabled);
  }
}

final notificationSettingsRepositoryProvider =
    Provider<NotificationSettingsRepository>(
      (ref) => DioNotificationSettingsRepository(ref.watch(dioProvider)),
    );
