// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) =>
    _RegisterRequest(
      verificationId: json['verification_id'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      password: json['password'] as String,
      termsVersion: json['terms_version'] as String? ?? currentTermsVersion,
    );

Map<String, dynamic> _$RegisterRequestToJson(_RegisterRequest instance) =>
    <String, dynamic>{
      'verification_id': instance.verificationId,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'password': instance.password,
      'terms_version': instance.termsVersion,
    };
