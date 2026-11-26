// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'email_verification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EmailVerification {

 String get id; String get email; EmailVerificationStatus get status; DateTime get expiresAt;/// When "Reenviar link" can be used again (one minute after each send).
 DateTime get resendAvailableAt;
/// Create a copy of EmailVerification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmailVerificationCopyWith<EmailVerification> get copyWith => _$EmailVerificationCopyWithImpl<EmailVerification>(this as EmailVerification, _$identity);

  /// Serializes this EmailVerification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EmailVerification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailVerification&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.resendAvailableAt, _this.resendAvailableAt) || other.resendAvailableAt == _this.resendAvailableAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EmailVerification;
  return Object.hash(runtimeType,_this.id,_this.email,_this.status,_this.expiresAt,_this.resendAvailableAt);
}

@override
String toString() {
  final _this = this as EmailVerification;
  return 'EmailVerification(id: ${_this.id}, email: ${_this.email}, status: ${_this.status}, expiresAt: ${_this.expiresAt}, resendAvailableAt: ${_this.resendAvailableAt})';
}


}

/// @nodoc
abstract mixin class $EmailVerificationCopyWith<$Res>  {
  factory $EmailVerificationCopyWith(EmailVerification value, $Res Function(EmailVerification) _then) = _$EmailVerificationCopyWithImpl;
@useResult
$Res call({
 String id, String email, EmailVerificationStatus status, DateTime expiresAt, DateTime resendAvailableAt
});




}
/// @nodoc
class _$EmailVerificationCopyWithImpl<$Res>
    implements $EmailVerificationCopyWith<$Res> {
  _$EmailVerificationCopyWithImpl(this._self, this._then);

  final EmailVerification _self;
  final $Res Function(EmailVerification) _then;

/// Create a copy of EmailVerification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? status = null,Object? expiresAt = null,Object? resendAvailableAt = null,}) {
  return _then(EmailVerification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EmailVerificationStatus,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,resendAvailableAt: null == resendAvailableAt ? _self.resendAvailableAt : resendAvailableAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [EmailVerification].
extension EmailVerificationPatterns on EmailVerification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmailVerification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmailVerification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmailVerification value)  $default,){
final _that = this;
switch (_that) {
case _EmailVerification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmailVerification value)?  $default,){
final _that = this;
switch (_that) {
case _EmailVerification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  EmailVerificationStatus status,  DateTime expiresAt,  DateTime resendAvailableAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmailVerification() when $default != null:
return $default(_that.id,_that.email,_that.status,_that.expiresAt,_that.resendAvailableAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  EmailVerificationStatus status,  DateTime expiresAt,  DateTime resendAvailableAt)  $default,) {final _that = this;
switch (_that) {
case _EmailVerification():
return $default(_that.id,_that.email,_that.status,_that.expiresAt,_that.resendAvailableAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  EmailVerificationStatus status,  DateTime expiresAt,  DateTime resendAvailableAt)?  $default,) {final _that = this;
switch (_that) {
case _EmailVerification() when $default != null:
return $default(_that.id,_that.email,_that.status,_that.expiresAt,_that.resendAvailableAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EmailVerification implements EmailVerification {
  const _EmailVerification({required this.id, required this.email, required this.status, required this.expiresAt, required this.resendAvailableAt});
  factory _EmailVerification.fromJson(Map<String, dynamic> json) => _$EmailVerificationFromJson(json);

@override final  String id;
@override final  String email;
@override final  EmailVerificationStatus status;
@override final  DateTime expiresAt;
/// When "Reenviar link" can be used again (one minute after each send).
@override final  DateTime resendAvailableAt;

/// Create a copy of EmailVerification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmailVerificationCopyWith<_EmailVerification> get copyWith => __$EmailVerificationCopyWithImpl<_EmailVerification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmailVerificationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmailVerification&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.status, status) || other.status == status)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.resendAvailableAt, resendAvailableAt) || other.resendAvailableAt == resendAvailableAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,email,status,expiresAt,resendAvailableAt);
}

@override
String toString() {
    return 'EmailVerification(id: $id, email: $email, status: $status, expiresAt: $expiresAt, resendAvailableAt: $resendAvailableAt)';
}


}

/// @nodoc
abstract mixin class _$EmailVerificationCopyWith<$Res> implements $EmailVerificationCopyWith<$Res> {
  factory _$EmailVerificationCopyWith(_EmailVerification value, $Res Function(_EmailVerification) _then) = __$EmailVerificationCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, EmailVerificationStatus status, DateTime expiresAt, DateTime resendAvailableAt
});




}
/// @nodoc
class __$EmailVerificationCopyWithImpl<$Res>
    implements _$EmailVerificationCopyWith<$Res> {
  __$EmailVerificationCopyWithImpl(this._self, this._then);

  final _EmailVerification _self;
  final $Res Function(_EmailVerification) _then;

/// Create a copy of EmailVerification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? status = null,Object? expiresAt = null,Object? resendAvailableAt = null,}) {
  return _then(_EmailVerification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EmailVerificationStatus,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,resendAvailableAt: null == resendAvailableAt ? _self.resendAvailableAt : resendAvailableAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
