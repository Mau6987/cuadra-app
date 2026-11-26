import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/features/notifications/data/notification_settings_repository.dart';
import 'package:moneymap_app/features/notifications/domain/notification_setting.dart';

/// The notices of "Notificaciones". A switch moves at once and goes back
/// if the API refuses the change (RF-12).
class NotificationSettingsController
    extends AsyncNotifier<List<NotificationSetting>> {
  NotificationSettingsRepository get _repository =>
      ref.read(notificationSettingsRepositoryProvider);

  @override
  Future<List<NotificationSetting>> build() =>
      ref.watch(notificationSettingsRepositoryProvider).settings();

  /// Throws the API's error after putting the switch back.
  Future<void> toggle(
    NotificationSetting setting, {
    required bool enabled,
  }) async {
    final before = state.value;
    if (before == null || !setting.canDisable) return;
    state = AsyncData([
      for (final s in before)
        if (s.type == setting.type) s.withEnabled(enabled: enabled) else s,
    ]);
    try {
      await _repository.set(setting.type, enabled: enabled);
    } on Exception {
      state = AsyncData(before);
      rethrow;
    }
  }
}

final AsyncNotifierProvider<
  NotificationSettingsController,
  List<NotificationSetting>
>
notificationSettingsProvider = AsyncNotifierProvider.autoDispose(
  NotificationSettingsController.new,
  retry: (retryCount, error) => null,
);
