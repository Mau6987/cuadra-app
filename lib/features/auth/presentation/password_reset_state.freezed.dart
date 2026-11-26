// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'password_reset_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PasswordResetState {

 String get email;/// When the last code was asked for: the countdowns run from here. The
/// API answers without a body, so the app keeps this itself.
 DateTime? get codeSentAt;/// The digits typed on "Revisa tu correo".
 String get code;/// The six digits opened the password screen. The API only checks the
/// code together with the new password, never alone.
 bool get codeAccepted;/// When a `Retry-After` on a 429 blocks asking again, on the device
/// clock.
 DateTime? get resendBlockedUntil; String get password; String get passwordConfirmation;/// The new password was saved: "Contraseña actualizada".
 bool get done; PasswordResetAction? get action;/// API error `code` from the last attempt, if it failed.
 String? get errorCode;
/// Create a copy of PasswordResetState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordResetStateCopyWith<PasswordResetState> get copyWith => _$PasswordResetStateCopyWithImpl<PasswordResetState>(this as PasswordResetState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PasswordResetState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordResetState&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.codeSentAt, _this.codeSentAt) || other.codeSentAt == _this.codeSentAt)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.codeAccepted, _this.codeAccepted) || other.codeAccepted == _this.codeAccepted)&&(identical(other.resendBlockedUntil, _this.resendBlockedUntil) || other.resendBlockedUntil == _this.resendBlockedUntil)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.passwordConfirmation, _this.passwordConfirmation) || other.passwordConfirmation == _this.passwordConfirmation)&&(identical(other.done, _this.done) || other.done == _this.done)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode));
}


@override
int get hashCode {
  final _this = this as PasswordResetState;
  return Object.hash(runtimeType,_this.email,_this.codeSentAt,_this.code,_this.codeAccepted,_this.resendBlockedUntil,_this.password,_this.passwordConfirmation,_this.done,_this.action,_this.errorCode);
}

@override
String toString() {
  final _this = this as PasswordResetState;
  return 'PasswordResetState(email: ${_this.email}, codeSentAt: ${_this.codeSentAt}, code: ${_this.code}, codeAccepted: ${_this.codeAccepted}, resendBlockedUntil: ${_this.resendBlockedUntil}, password: ${_this.password}, passwordConfirmation: ${_this.passwordConfirmation}, done: ${_this.done}, action: ${_this.action}, errorCode: ${_this.errorCode})';
}


}

/// @nodoc
abstract mixin class $PasswordResetStateCopyWith<$Res>  {
  factory $PasswordResetStateCopyWith(PasswordResetState value, $Res Function(PasswordResetState) _then) = _$PasswordResetStateCopyWithImpl;
@useResult
$Res call({
 String email, DateTime? codeSentAt, String code, bool codeAccepted, DateTime? resendBlockedUntil, String password, String passwordConfirmation, bool done, PasswordResetAction? action, String? errorCode
});




}
/// @nodoc
class _$PasswordResetStateCopyWithImpl<$Res>
    implements $PasswordResetStateCopyWith<$Res> {
  _$PasswordResetStateCopyWithImpl(this._self, this._then);

  final PasswordResetState _self;
  final $Res Function(PasswordResetState) _then;

/// Create a copy of PasswordResetState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? codeSentAt = freezed,Object? code = null,Object? codeAccepted = null,Object? resendBlockedUntil = freezed,Object? password = null,Object? passwordConfirmation = null,Object? done = null,Object? action = freezed,Object? errorCode = freezed,}) {
  return _then(PasswordResetState(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,codeSentAt: freezed == codeSentAt ? _self.codeSentAt : codeSentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,codeAccepted: null == codeAccepted ? _self.codeAccepted : codeAccepted // ignore: cast_nullable_to_non_nullable
as bool,resendBlockedUntil: freezed == resendBlockedUntil ? _self.resendBlockedUntil : resendBlockedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,passwordConfirmation: null == passwordConfirmation ? _self.passwordConfirmation : passwordConfirmation // ignore: cast_nullable_to_non_nullable
as String,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as PasswordResetAction?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PasswordResetState].
extension PasswordResetStatePatterns on PasswordResetState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PasswordResetState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PasswordResetState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PasswordResetState value)  $default,){
final _that = this;
switch (_that) {
case _PasswordResetState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PasswordResetState value)?  $default,){
final _that = this;
switch (_that) {
case _PasswordResetState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  DateTime? codeSentAt,  String code,  bool codeAccepted,  DateTime? resendBlockedUntil,  String password,  String passwordConfirmation,  bool done,  PasswordResetAction? action,  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PasswordResetState() when $default != null:
return $default(_that.email,_that.codeSentAt,_that.code,_that.codeAccepted,_that.resendBlockedUntil,_that.password,_that.passwordConfirmation,_that.done,_that.action,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  DateTime? codeSentAt,  String code,  bool codeAccepted,  DateTime? resendBlockedUntil,  String password,  String passwordConfirmation,  bool done,  PasswordResetAction? action,  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _PasswordResetState():
return $default(_that.email,_that.codeSentAt,_that.code,_that.codeAccepted,_that.resendBlockedUntil,_that.password,_that.passwordConfirmation,_that.done,_that.action,_that.errorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  DateTime? codeSentAt,  String code,  bool codeAccepted,  DateTime? resendBlockedUntil,  String password,  String passwordConfirmation,  bool done,  PasswordResetAction? action,  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _PasswordResetState() when $default != null:
return $default(_that.email,_that.codeSentAt,_that.code,_that.codeAccepted,_that.resendBlockedUntil,_that.password,_that.passwordConfirmation,_that.done,_that.action,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc


class _PasswordResetState extends PasswordResetState {
  const _PasswordResetState({this.email = '', this.codeSentAt, this.code = '', this.codeAccepted = false, this.resendBlockedUntil, this.password = '', this.passwordConfirmation = '', this.done = false, this.action, this.errorCode}): super._();
  

@override@JsonKey() final  String email;
/// When the last code was asked for: the countdowns run from here. The
/// API answers without a body, so the app keeps this itself.
@override final  DateTime? codeSentAt;
/// The digits typed on "Revisa tu correo".
@override@JsonKey() final  String code;
/// The six digits opened the password screen. The API only checks the
/// code together with the new password, never alone.
@override@JsonKey() final  bool codeAccepted;
/// When a `Retry-After` on a 429 blocks asking again, on the device
/// clock.
@override final  DateTime? resendBlockedUntil;
@override@JsonKey() final  String password;
@override@JsonKey() final  String passwordConfirmation;
/// The new password was saved: "Contraseña actualizada".
@override@JsonKey() final  bool done;
@override final  PasswordResetAction? action;
/// API error `code` from the last attempt, if it failed.
@override final  String? errorCode;

/// Create a copy of PasswordResetState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PasswordResetStateCopyWith<_PasswordResetState> get copyWith => __$PasswordResetStateCopyWithImpl<_PasswordResetState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PasswordResetState&&(identical(other.email, email) || other.email == email)&&(identical(other.codeSentAt, codeSentAt) || other.codeSentAt == codeSentAt)&&(identical(other.code, code) || other.code == code)&&(identical(other.codeAccepted, codeAccepted) || other.codeAccepted == codeAccepted)&&(identical(other.resendBlockedUntil, resendBlockedUntil) || other.resendBlockedUntil == resendBlockedUntil)&&(identical(other.password, password) || other.password == password)&&(identical(other.passwordConfirmation, passwordConfirmation) || other.passwordConfirmation == passwordConfirmation)&&(identical(other.done, done) || other.done == done)&&(identical(other.action, action) || other.action == action)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,codeSentAt,code,codeAccepted,resendBlockedUntil,password,passwordConfirmation,done,action,errorCode);
}

@override
String toString() {
    return 'PasswordResetState(email: $email, codeSentAt: $codeSentAt, code: $code, codeAccepted: $codeAccepted, resendBlockedUntil: $resendBlockedUntil, password: $password, passwordConfirmation: $passwordConfirmation, done: $done, action: $action, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$PasswordResetStateCopyWith<$Res> implements $PasswordResetStateCopyWith<$Res> {
  factory _$PasswordResetStateCopyWith(_PasswordResetState value, $Res Function(_PasswordResetState) _then) = __$PasswordResetStateCopyWithImpl;
@override @useResult
$Res call({
 String email, DateTime? codeSentAt, String code, bool codeAccepted, DateTime? resendBlockedUntil, String password, String passwordConfirmation, bool done, PasswordResetAction? action, String? errorCode
});




}
/// @nodoc
class __$PasswordResetStateCopyWithImpl<$Res>
    implements _$PasswordResetStateCopyWith<$Res> {
  __$PasswordResetStateCopyWithImpl(this._self, this._then);

  final _PasswordResetState _self;
  final $Res Function(_PasswordResetState) _then;

/// Create a copy of PasswordResetState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? codeSentAt = freezed,Object? code = null,Object? codeAccepted = null,Object? resendBlockedUntil = freezed,Object? password = null,Object? passwordConfirmation = null,Object? done = null,Object? action = freezed,Object? errorCode = freezed,}) {
  return _then(_PasswordResetState(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,codeSentAt: freezed == codeSentAt ? _self.codeSentAt : codeSentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,codeAccepted: null == codeAccepted ? _self.codeAccepted : codeAccepted // ignore: cast_nullable_to_non_nullable
as bool,resendBlockedUntil: freezed == resendBlockedUntil ? _self.resendBlockedUntil : resendBlockedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,passwordConfirmation: null == passwordConfirmation ? _self.passwordConfirmation : passwordConfirmation // ignore: cast_nullable_to_non_nullable
as String,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as PasswordResetAction?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
