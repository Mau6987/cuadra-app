import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_preferences.freezed.dart';
part 'user_preferences.g.dart';

enum AppThemePreference {
  @JsonValue('system')
  system,
  @JsonValue('light')
  light,
  @JsonValue('dark')
  dark,
}

/// Personalization synced through the API (spec 001, RF-13 to RF-17).
@freezed
abstract class UserPreferences with _$UserPreferences {
  const factory UserPreferences({
    @Default(AppThemePreference.system) AppThemePreference theme,
    String? accentColor,
    // The API's names (`GET /v1/me/preferences`).
    @JsonKey(name: 'hide_amounts') @Default(false) bool privateMode,
    @JsonKey(name: 'week_starts_on') @Default(1) int weekStart,
    // Agenda's own preferences (spec 012, RF-1 and RF-11).
    @JsonKey(name: 'agenda_view') @Default('list') String agendaView,
    @JsonKey(name: 'agenda_reminder_minutes')
    @Default(15)
    int agendaReminderMinutes,
  }) = _UserPreferences;

  factory UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);
}
