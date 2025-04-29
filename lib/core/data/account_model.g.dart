// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Account _$AccountFromJson(Map<String, dynamic> json) => Account(
      id: (json['id'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      type: json['type'] as String,
      provider: json['provider'] as String,
      providerAccountId: json['providerAccountId'] as String,
      refreshToken: json['refreshToken'] as String?,
      accessToken: json['accessToken'] as String?,
      tokenType: json['tokenType'] as String?,
      scope: json['scope'] as String?,
      idToken: json['idToken'] as String?,
      oauthTokenSecret: json['oauthTokenSecret'] as String?,
      expiresAt: (json['expiresAt'] as num?)?.toInt(),
      refreshTokenExpiresIn: (json['refreshTokenExpiresIn'] as num?)?.toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$AccountToJson(Account instance) => <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'type': instance.type,
      'provider': instance.provider,
      'providerAccountId': instance.providerAccountId,
      'refreshToken': instance.refreshToken,
      'accessToken': instance.accessToken,
      'tokenType': instance.tokenType,
      'scope': instance.scope,
      'idToken': instance.idToken,
      'oauthTokenSecret': instance.oauthTokenSecret,
      'expiresAt': instance.expiresAt,
      'refreshTokenExpiresIn': instance.refreshTokenExpiresIn,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
