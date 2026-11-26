// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_preferences.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserPreferences _$UserPreferencesFromJson(Map<String, dynamic> json) =>
    _UserPreferences(
      theme:
          $enumDecodeNullable(_$AppThemePreferenceEnumMap, json['theme']) ??
          AppThemePreference.system,
      accentColor: json['accent_color'] as String?,
      privateMode: json['hide_amounts'] as bool? ?? false,
      weekStart: (json['week_starts_on'] as num?)?.toInt() ?? 1,
      agendaView: json['agenda_view'] as String? ?? 'list',
      agendaReminderMinutes:
          (json['agenda_reminder_minutes'] as num?)?.toInt() ?? 15,
    );

Map<String, dynamic> _$UserPreferencesToJson(_UserPreferences instance) =>
    <String, dynamic>{
      'theme': _$AppThemePreferenceEnumMap[instance.theme]!,
      'accent_color': instance.accentColor,
      'hide_amounts': instance.privateMode,
      'week_starts_on': instance.weekStart,
      'agenda_view': instance.agendaView,
      'agenda_reminder_minutes': instance.agendaReminderMinutes,
    };

const _$AppThemePreferenceEnumMap = {
  AppThemePreference.system: 'system',
  AppThemePreference.light: 'light',
  AppThemePreference.dark: 'dark',
};
