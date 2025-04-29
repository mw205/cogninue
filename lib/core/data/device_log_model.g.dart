// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceLog _$DeviceLogFromJson(Map<String, dynamic> json) => DeviceLog(
      id: (json['id'] as num).toInt(),
      deviceId: (json['deviceId'] as num).toInt(),
      title: json['title'] as String,
      message: json['message'] as String,
      sent: json['sent'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$DeviceLogToJson(DeviceLog instance) => <String, dynamic>{
      'id': instance.id,
      'deviceId': instance.deviceId,
      'title': instance.title,
      'message': instance.message,
      'sent': instance.sent,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
