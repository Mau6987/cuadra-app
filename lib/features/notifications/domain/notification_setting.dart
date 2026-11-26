import 'package:flutter/foundation.dart' show immutable;

/// One type of notice of `GET /v1/me/notification-settings` (spec 006,
/// RF-11): whether it is on and whether the user may turn it off. Security
/// and billing notices are always on.
@immutable
class NotificationSetting {
  const NotificationSetting({
    required this.type,
    required this.description,
    required this.enabled,
    required this.canDisable,
  });

  factory NotificationSetting.fromJson(Map<String, dynamic> json) =>
      NotificationSetting(
        type: json['type'] as String,
        description: json['description'] as String? ?? '',
        enabled: json['enabled'] as bool? ?? true,
        canDisable: json['can_disable'] as bool? ?? true,
      );

  /// `goal.milestone`, `budget.threshold`…
  final String type;

  /// The API's sentence, already in Spanish.
  final String description;
  final bool enabled;
  final bool canDisable;

  NotificationSetting withEnabled({required bool enabled}) =>
      NotificationSetting(
        type: type,
        description: description,
        enabled: enabled,
        canDisable: canDisable,
      );
}
