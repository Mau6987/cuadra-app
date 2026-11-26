// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_preferences.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserPreferences {

 AppThemePreference get theme; String? get accentColor;@JsonKey(name: 'hide_amounts') bool get privateMode;@JsonKey(name: 'week_starts_on') int get weekStart;@JsonKey(name: 'agenda_view') String get agendaView;@JsonKey(name: 'agenda_reminder_minutes') int get agendaReminderMinutes;
/// Create a copy of UserPreferences
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserPreferencesCopyWith<UserPreferences> get copyWith => _$UserPreferencesCopyWithImpl<UserPreferences>(this as UserPreferences, _$identity);

  /// Serializes this UserPreferences to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserPreferences;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserPreferences&&(identical(other.theme, _this.theme) || other.theme == _this.theme)&&(identical(other.accentColor, _this.accentColor) || other.accentColor == _this.accentColor)&&(identical(other.privateMode, _this.privateMode) || other.privateMode == _this.privateMode)&&(identical(other.weekStart, _this.weekStart) || other.weekStart == _this.weekStart)&&(identical(other.agendaView, _this.agendaView) || other.agendaView == _this.agendaView)&&(identical(other.agendaReminderMinutes, _this.agendaReminderMinutes) || other.agendaReminderMinutes == _this.agendaReminderMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserPreferences;
  return Object.hash(runtimeType,_this.theme,_this.accentColor,_this.privateMode,_this.weekStart,_this.agendaView,_this.agendaReminderMinutes);
}

@override
String toString() {
  final _this = this as UserPreferences;
  return 'UserPreferences(theme: ${_this.theme}, accentColor: ${_this.accentColor}, privateMode: ${_this.privateMode}, weekStart: ${_this.weekStart}, agendaView: ${_this.agendaView}, agendaReminderMinutes: ${_this.agendaReminderMinutes})';
}


}

/// @nodoc
abstract mixin class $UserPreferencesCopyWith<$Res>  {
  factory $UserPreferencesCopyWith(UserPreferences value, $Res Function(UserPreferences) _then) = _$UserPreferencesCopyWithImpl;
@useResult
$Res call({
 AppThemePreference theme, String? accentColor,@JsonKey(name: 'hide_amounts') bool privateMode,@JsonKey(name: 'week_starts_on') int weekStart,@JsonKey(name: 'agenda_view') String agendaView,@JsonKey(name: 'agenda_reminder_minutes') int agendaReminderMinutes
});




}
/// @nodoc
class _$UserPreferencesCopyWithImpl<$Res>
    implements $UserPreferencesCopyWith<$Res> {
  _$UserPreferencesCopyWithImpl(this._self, this._then);

  final UserPreferences _self;
  final $Res Function(UserPreferences) _then;

/// Create a copy of UserPreferences
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? theme = null,Object? accentColor = freezed,Object? privateMode = null,Object? weekStart = null,Object? agendaView = null,Object? agendaReminderMinutes = null,}) {
  return _then(UserPreferences(
theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as AppThemePreference,accentColor: freezed == accentColor ? _self.accentColor : accentColor // ignore: cast_nullable_to_non_nullable
as String?,privateMode: null == privateMode ? _self.privateMode : privateMode // ignore: cast_nullable_to_non_nullable
as bool,weekStart: null == weekStart ? _self.weekStart : weekStart // ignore: cast_nullable_to_non_nullable
as int,agendaView: null == agendaView ? _self.agendaView : agendaView // ignore: cast_nullable_to_non_nullable
as String,agendaReminderMinutes: null == agendaReminderMinutes ? _self.agendaReminderMinutes : agendaReminderMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UserPreferences].
extension UserPreferencesPatterns on UserPreferences {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserPreferences value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserPreferences value)  $default,){
final _that = this;
switch (_that) {
case _UserPreferences():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserPreferences value)?  $default,){
final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppThemePreference theme,  String? accentColor, @JsonKey(name: 'hide_amounts')  bool privateMode, @JsonKey(name: 'week_starts_on')  int weekStart, @JsonKey(name: 'agenda_view')  String agendaView, @JsonKey(name: 'agenda_reminder_minutes')  int agendaReminderMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that.theme,_that.accentColor,_that.privateMode,_that.weekStart,_that.agendaView,_that.agendaReminderMinutes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppThemePreference theme,  String? accentColor, @JsonKey(name: 'hide_amounts')  bool privateMode, @JsonKey(name: 'week_starts_on')  int weekStart, @JsonKey(name: 'agenda_view')  String agendaView, @JsonKey(name: 'agenda_reminder_minutes')  int agendaReminderMinutes)  $default,) {final _that = this;
switch (_that) {
case _UserPreferences():
return $default(_that.theme,_that.accentColor,_that.privateMode,_that.weekStart,_that.agendaView,_that.agendaReminderMinutes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppThemePreference theme,  String? accentColor, @JsonKey(name: 'hide_amounts')  bool privateMode, @JsonKey(name: 'week_starts_on')  int weekStart, @JsonKey(name: 'agenda_view')  String agendaView, @JsonKey(name: 'agenda_reminder_minutes')  int agendaReminderMinutes)?  $default,) {final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that.theme,_that.accentColor,_that.privateMode,_that.weekStart,_that.agendaView,_that.agendaReminderMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserPreferences implements UserPreferences {
  const _UserPreferences({this.theme = AppThemePreference.system, this.accentColor, @JsonKey(name: 'hide_amounts') this.privateMode = false, @JsonKey(name: 'week_starts_on') this.weekStart = 1, @JsonKey(name: 'agenda_view') this.agendaView = 'list', @JsonKey(name: 'agenda_reminder_minutes') this.agendaReminderMinutes = 15});
  factory _UserPreferences.fromJson(Map<String, dynamic> json) => _$UserPreferencesFromJson(json);

@override@JsonKey() final  AppThemePreference theme;
@override final  String? accentColor;
@override@JsonKey(name: 'hide_amounts') final  bool privateMode;
@override@JsonKey(name: 'week_starts_on') final  int weekStart;
@override@JsonKey(name: 'agenda_view') final  String agendaView;
@override@JsonKey(name: 'agenda_reminder_minutes') final  int agendaReminderMinutes;

/// Create a copy of UserPreferences
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserPreferencesCopyWith<_UserPreferences> get copyWith => __$UserPreferencesCopyWithImpl<_UserPreferences>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserPreferencesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPreferences&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.accentColor, accentColor) || other.accentColor == accentColor)&&(identical(other.privateMode, privateMode) || other.privateMode == privateMode)&&(identical(other.weekStart, weekStart) || other.weekStart == weekStart)&&(identical(other.agendaView, agendaView) || other.agendaView == agendaView)&&(identical(other.agendaReminderMinutes, agendaReminderMinutes) || other.agendaReminderMinutes == agendaReminderMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,theme,accentColor,privateMode,weekStart,agendaView,agendaReminderMinutes);
}

@override
String toString() {
    return 'UserPreferences(theme: $theme, accentColor: $accentColor, privateMode: $privateMode, weekStart: $weekStart, agendaView: $agendaView, agendaReminderMinutes: $agendaReminderMinutes)';
}


}

/// @nodoc
abstract mixin class _$UserPreferencesCopyWith<$Res> implements $UserPreferencesCopyWith<$Res> {
  factory _$UserPreferencesCopyWith(_UserPreferences value, $Res Function(_UserPreferences) _then) = __$UserPreferencesCopyWithImpl;
@override @useResult
$Res call({
 AppThemePreference theme, String? accentColor,@JsonKey(name: 'hide_amounts') bool privateMode,@JsonKey(name: 'week_starts_on') int weekStart,@JsonKey(name: 'agenda_view') String agendaView,@JsonKey(name: 'agenda_reminder_minutes') int agendaReminderMinutes
});




}
/// @nodoc
class __$UserPreferencesCopyWithImpl<$Res>
    implements _$UserPreferencesCopyWith<$Res> {
  __$UserPreferencesCopyWithImpl(this._self, this._then);

  final _UserPreferences _self;
  final $Res Function(_UserPreferences) _then;

/// Create a copy of UserPreferences
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? theme = null,Object? accentColor = freezed,Object? privateMode = null,Object? weekStart = null,Object? agendaView = null,Object? agendaReminderMinutes = null,}) {
  return _then(_UserPreferences(
theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as AppThemePreference,accentColor: freezed == accentColor ? _self.accentColor : accentColor // ignore: cast_nullable_to_non_nullable
as String?,privateMode: null == privateMode ? _self.privateMode : privateMode // ignore: cast_nullable_to_non_nullable
as bool,weekStart: null == weekStart ? _self.weekStart : weekStart // ignore: cast_nullable_to_non_nullable
as int,agendaView: null == agendaView ? _self.agendaView : agendaView // ignore: cast_nullable_to_non_nullable
as String,agendaReminderMinutes: null == agendaReminderMinutes ? _self.agendaReminderMinutes : agendaReminderMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
