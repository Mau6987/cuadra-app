// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignUpState {

 String get email; EmailVerification? get verification;/// The user tapped "Ya verifiqué" and the link was still unopened.
 bool get checkedWhilePending;/// The link was resent at least once (03b's subtitle).
 bool get resent;/// When the API refused a resend with `Retry-After`, on the device clock.
 DateTime? get resendBlockedUntil; SignUpAction? get action;/// API error `code` from the last attempt, if it failed.
 String? get errorCode;
/// Create a copy of SignUpState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpStateCopyWith<SignUpState> get copyWith => _$SignUpStateCopyWithImpl<SignUpState>(this as SignUpState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SignUpState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpState&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.verification, _this.verification) || other.verification == _this.verification)&&(identical(other.checkedWhilePending, _this.checkedWhilePending) || other.checkedWhilePending == _this.checkedWhilePending)&&(identical(other.resent, _this.resent) || other.resent == _this.resent)&&(identical(other.resendBlockedUntil, _this.resendBlockedUntil) || other.resendBlockedUntil == _this.resendBlockedUntil)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode));
}


@override
int get hashCode {
  final _this = this as SignUpState;
  return Object.hash(runtimeType,_this.email,_this.verification,_this.checkedWhilePending,_this.resent,_this.resendBlockedUntil,_this.action,_this.errorCode);
}

@override
String toString() {
  final _this = this as SignUpState;
  return 'SignUpState(email: ${_this.email}, verification: ${_this.verification}, checkedWhilePending: ${_this.checkedWhilePending}, resent: ${_this.resent}, resendBlockedUntil: ${_this.resendBlockedUntil}, action: ${_this.action}, errorCode: ${_this.errorCode})';
}


}

/// @nodoc
abstract mixin class $SignUpStateCopyWith<$Res>  {
  factory $SignUpStateCopyWith(SignUpState value, $Res Function(SignUpState) _then) = _$SignUpStateCopyWithImpl;
@useResult
$Res call({
 String email, EmailVerification? verification, bool checkedWhilePending, bool resent, DateTime? resendBlockedUntil, SignUpAction? action, String? errorCode
});


$EmailVerificationCopyWith<$Res>? get verification;

}
/// @nodoc
class _$SignUpStateCopyWithImpl<$Res>
    implements $SignUpStateCopyWith<$Res> {
  _$SignUpStateCopyWithImpl(this._self, this._then);

  final SignUpState _self;
  final $Res Function(SignUpState) _then;

/// Create a copy of SignUpState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? verification = freezed,Object? checkedWhilePending = null,Object? resent = null,Object? resendBlockedUntil = freezed,Object? action = freezed,Object? errorCode = freezed,}) {
  return _then(SignUpState(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,verification: freezed == verification ? _self.verification : verification // ignore: cast_nullable_to_non_nullable
as EmailVerification?,checkedWhilePending: null == checkedWhilePending ? _self.checkedWhilePending : checkedWhilePending // ignore: cast_nullable_to_non_nullable
as bool,resent: null == resent ? _self.resent : resent // ignore: cast_nullable_to_non_nullable
as bool,resendBlockedUntil: freezed == resendBlockedUntil ? _self.resendBlockedUntil : resendBlockedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as SignUpAction?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SignUpState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmailVerificationCopyWith<$Res>? get verification {
    if (_self.verification == null) {
    return null;
  }

  return $EmailVerificationCopyWith<$Res>(_self.verification!, (value) {
    return _then(_self.copyWith(verification: value));
  });
}
}


/// Adds pattern-matching-related methods to [SignUpState].
extension SignUpStatePatterns on SignUpState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignUpState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignUpState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignUpState value)  $default,){
final _that = this;
switch (_that) {
case _SignUpState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignUpState value)?  $default,){
final _that = this;
switch (_that) {
case _SignUpState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  EmailVerification? verification,  bool checkedWhilePending,  bool resent,  DateTime? resendBlockedUntil,  SignUpAction? action,  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignUpState() when $default != null:
return $default(_that.email,_that.verification,_that.checkedWhilePending,_that.resent,_that.resendBlockedUntil,_that.action,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  EmailVerification? verification,  bool checkedWhilePending,  bool resent,  DateTime? resendBlockedUntil,  SignUpAction? action,  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _SignUpState():
return $default(_that.email,_that.verification,_that.checkedWhilePending,_that.resent,_that.resendBlockedUntil,_that.action,_that.errorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  EmailVerification? verification,  bool checkedWhilePending,  bool resent,  DateTime? resendBlockedUntil,  SignUpAction? action,  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _SignUpState() when $default != null:
return $default(_that.email,_that.verification,_that.checkedWhilePending,_that.resent,_that.resendBlockedUntil,_that.action,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc


class _SignUpState extends SignUpState {
  const _SignUpState({this.email = '', this.verification, this.checkedWhilePending = false, this.resent = false, this.resendBlockedUntil, this.action, this.errorCode}): super._();
  

@override@JsonKey() final  String email;
@override final  EmailVerification? verification;
/// The user tapped "Ya verifiqué" and the link was still unopened.
@override@JsonKey() final  bool checkedWhilePending;
/// The link was resent at least once (03b's subtitle).
@override@JsonKey() final  bool resent;
/// When the API refused a resend with `Retry-After`, on the device clock.
@override final  DateTime? resendBlockedUntil;
@override final  SignUpAction? action;
/// API error `code` from the last attempt, if it failed.
@override final  String? errorCode;

/// Create a copy of SignUpState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignUpStateCopyWith<_SignUpState> get copyWith => __$SignUpStateCopyWithImpl<_SignUpState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignUpState&&(identical(other.email, email) || other.email == email)&&(identical(other.verification, verification) || other.verification == verification)&&(identical(other.checkedWhilePending, checkedWhilePending) || other.checkedWhilePending == checkedWhilePending)&&(identical(other.resent, resent) || other.resent == resent)&&(identical(other.resendBlockedUntil, resendBlockedUntil) || other.resendBlockedUntil == resendBlockedUntil)&&(identical(other.action, action) || other.action == action)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,verification,checkedWhilePending,resent,resendBlockedUntil,action,errorCode);
}

@override
String toString() {
    return 'SignUpState(email: $email, verification: $verification, checkedWhilePending: $checkedWhilePending, resent: $resent, resendBlockedUntil: $resendBlockedUntil, action: $action, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$SignUpStateCopyWith<$Res> implements $SignUpStateCopyWith<$Res> {
  factory _$SignUpStateCopyWith(_SignUpState value, $Res Function(_SignUpState) _then) = __$SignUpStateCopyWithImpl;
@override @useResult
$Res call({
 String email, EmailVerification? verification, bool checkedWhilePending, bool resent, DateTime? resendBlockedUntil, SignUpAction? action, String? errorCode
});


@override $EmailVerificationCopyWith<$Res>? get verification;

}
/// @nodoc
class __$SignUpStateCopyWithImpl<$Res>
    implements _$SignUpStateCopyWith<$Res> {
  __$SignUpStateCopyWithImpl(this._self, this._then);

  final _SignUpState _self;
  final $Res Function(_SignUpState) _then;

/// Create a copy of SignUpState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? verification = freezed,Object? checkedWhilePending = null,Object? resent = null,Object? resendBlockedUntil = freezed,Object? action = freezed,Object? errorCode = freezed,}) {
  return _then(_SignUpState(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,verification: freezed == verification ? _self.verification : verification // ignore: cast_nullable_to_non_nullable
as EmailVerification?,checkedWhilePending: null == checkedWhilePending ? _self.checkedWhilePending : checkedWhilePending // ignore: cast_nullable_to_non_nullable
as bool,resent: null == resent ? _self.resent : resent // ignore: cast_nullable_to_non_nullable
as bool,resendBlockedUntil: freezed == resendBlockedUntil ? _self.resendBlockedUntil : resendBlockedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as SignUpAction?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SignUpState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmailVerificationCopyWith<$Res>? get verification {
    if (_self.verification == null) {
    return null;
  }

  return $EmailVerificationCopyWith<$Res>(_self.verification!, (value) {
    return _then(_self.copyWith(verification: value));
  });
}
}

// dart format on
