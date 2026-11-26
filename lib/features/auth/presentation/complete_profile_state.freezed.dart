// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complete_profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompleteProfileState {

 OAuthRegistrationRequired? get registration; String get firstName; String get lastName; String get email; bool get acceptedTerms; CompleteProfileStatus get status;/// API error `code` from the last attempt, if it failed.
 String? get errorCode;
/// Create a copy of CompleteProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompleteProfileStateCopyWith<CompleteProfileState> get copyWith => _$CompleteProfileStateCopyWithImpl<CompleteProfileState>(this as CompleteProfileState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompleteProfileState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompleteProfileState&&(identical(other.registration, _this.registration) || other.registration == _this.registration)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.acceptedTerms, _this.acceptedTerms) || other.acceptedTerms == _this.acceptedTerms)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode));
}


@override
int get hashCode {
  final _this = this as CompleteProfileState;
  return Object.hash(runtimeType,_this.registration,_this.firstName,_this.lastName,_this.email,_this.acceptedTerms,_this.status,_this.errorCode);
}

@override
String toString() {
  final _this = this as CompleteProfileState;
  return 'CompleteProfileState(registration: ${_this.registration}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, email: ${_this.email}, acceptedTerms: ${_this.acceptedTerms}, status: ${_this.status}, errorCode: ${_this.errorCode})';
}


}

/// @nodoc
abstract mixin class $CompleteProfileStateCopyWith<$Res>  {
  factory $CompleteProfileStateCopyWith(CompleteProfileState value, $Res Function(CompleteProfileState) _then) = _$CompleteProfileStateCopyWithImpl;
@useResult
$Res call({
 OAuthRegistrationRequired? registration, String firstName, String lastName, String email, bool acceptedTerms, CompleteProfileStatus status, String? errorCode
});




}
/// @nodoc
class _$CompleteProfileStateCopyWithImpl<$Res>
    implements $CompleteProfileStateCopyWith<$Res> {
  _$CompleteProfileStateCopyWithImpl(this._self, this._then);

  final CompleteProfileState _self;
  final $Res Function(CompleteProfileState) _then;

/// Create a copy of CompleteProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? registration = freezed,Object? firstName = null,Object? lastName = null,Object? email = null,Object? acceptedTerms = null,Object? status = null,Object? errorCode = freezed,}) {
  return _then(CompleteProfileState(
registration: freezed == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as OAuthRegistrationRequired?,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,acceptedTerms: null == acceptedTerms ? _self.acceptedTerms : acceptedTerms // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CompleteProfileStatus,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CompleteProfileState].
extension CompleteProfileStatePatterns on CompleteProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompleteProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompleteProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompleteProfileState value)  $default,){
final _that = this;
switch (_that) {
case _CompleteProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompleteProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _CompleteProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OAuthRegistrationRequired? registration,  String firstName,  String lastName,  String email,  bool acceptedTerms,  CompleteProfileStatus status,  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompleteProfileState() when $default != null:
return $default(_that.registration,_that.firstName,_that.lastName,_that.email,_that.acceptedTerms,_that.status,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OAuthRegistrationRequired? registration,  String firstName,  String lastName,  String email,  bool acceptedTerms,  CompleteProfileStatus status,  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _CompleteProfileState():
return $default(_that.registration,_that.firstName,_that.lastName,_that.email,_that.acceptedTerms,_that.status,_that.errorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OAuthRegistrationRequired? registration,  String firstName,  String lastName,  String email,  bool acceptedTerms,  CompleteProfileStatus status,  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _CompleteProfileState() when $default != null:
return $default(_that.registration,_that.firstName,_that.lastName,_that.email,_that.acceptedTerms,_that.status,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc


class _CompleteProfileState extends CompleteProfileState {
  const _CompleteProfileState({this.registration, this.firstName = '', this.lastName = '', this.email = '', this.acceptedTerms = false, this.status = CompleteProfileStatus.editing, this.errorCode}): super._();
  

@override final  OAuthRegistrationRequired? registration;
@override@JsonKey() final  String firstName;
@override@JsonKey() final  String lastName;
@override@JsonKey() final  String email;
@override@JsonKey() final  bool acceptedTerms;
@override@JsonKey() final  CompleteProfileStatus status;
/// API error `code` from the last attempt, if it failed.
@override final  String? errorCode;

/// Create a copy of CompleteProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteProfileStateCopyWith<_CompleteProfileState> get copyWith => __$CompleteProfileStateCopyWithImpl<_CompleteProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteProfileState&&(identical(other.registration, registration) || other.registration == registration)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.acceptedTerms, acceptedTerms) || other.acceptedTerms == acceptedTerms)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,registration,firstName,lastName,email,acceptedTerms,status,errorCode);
}

@override
String toString() {
    return 'CompleteProfileState(registration: $registration, firstName: $firstName, lastName: $lastName, email: $email, acceptedTerms: $acceptedTerms, status: $status, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$CompleteProfileStateCopyWith<$Res> implements $CompleteProfileStateCopyWith<$Res> {
  factory _$CompleteProfileStateCopyWith(_CompleteProfileState value, $Res Function(_CompleteProfileState) _then) = __$CompleteProfileStateCopyWithImpl;
@override @useResult
$Res call({
 OAuthRegistrationRequired? registration, String firstName, String lastName, String email, bool acceptedTerms, CompleteProfileStatus status, String? errorCode
});




}
/// @nodoc
class __$CompleteProfileStateCopyWithImpl<$Res>
    implements _$CompleteProfileStateCopyWith<$Res> {
  __$CompleteProfileStateCopyWithImpl(this._self, this._then);

  final _CompleteProfileState _self;
  final $Res Function(_CompleteProfileState) _then;

/// Create a copy of CompleteProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? registration = freezed,Object? firstName = null,Object? lastName = null,Object? email = null,Object? acceptedTerms = null,Object? status = null,Object? errorCode = freezed,}) {
  return _then(_CompleteProfileState(
registration: freezed == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as OAuthRegistrationRequired?,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,acceptedTerms: null == acceptedTerms ? _self.acceptedTerms : acceptedTerms // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CompleteProfileStatus,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
