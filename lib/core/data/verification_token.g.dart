// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verification_token.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerificationToken _$VerificationTokenFromJson(Map<String, dynamic> json) =>
    VerificationToken(
      id: (json['id'] as num).toInt(),
      token: json['token'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      ipAddress: json['ipAddress'] as String? ?? 'N/A',
      email: json['email'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$VerificationTokenToJson(VerificationToken instance) =>
    <String, dynamic>{
      'id': instance.id,
      'token': instance.token,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'ipAddress': instance.ipAddress,
      'email': instance.email,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
