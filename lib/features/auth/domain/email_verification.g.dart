// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_verification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EmailVerification _$EmailVerificationFromJson(Map<String, dynamic> json) =>
    _EmailVerification(
      id: json['id'] as String,
      email: json['email'] as String,
      status: $enumDecode(_$EmailVerificationStatusEnumMap, json['status']),
      expiresAt: DateTime.parse(json['expires_at'] as String),
      resendAvailableAt: DateTime.parse(json['resend_available_at'] as String),
    );

Map<String, dynamic> _$EmailVerificationToJson(_EmailVerification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'status': _$EmailVerificationStatusEnumMap[instance.status]!,
      'expires_at': instance.expiresAt.toIso8601String(),
      'resend_available_at': instance.resendAvailableAt.toIso8601String(),
    };

const _$EmailVerificationStatusEnumMap = {
  EmailVerificationStatus.pending: 'pending',
  EmailVerificationStatus.verified: 'verified',
  EmailVerificationStatus.expired: 'expired',
};
