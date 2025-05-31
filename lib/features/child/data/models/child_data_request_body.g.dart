// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'child_data_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChildDataRequestBody _$ChildDataRequestBodyFromJson(
        Map<String, dynamic> json) =>
    ChildDataRequestBody(
      name: json['name'] as String,
      username: json['username'] as String?,
      password: json['password'] as String,
      passwordConfirmation: json['password_confirmation'] as String,
      gender: json['gender'] as String,
      birthdate: json['birthdate'] as String,
      deviceSerialNumber: json['device_serial_number'] as String?,
      bio: json['bio'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$ChildDataRequestBodyToJson(
        ChildDataRequestBody instance) =>
    <String, dynamic>{
      'name': instance.name,
      'username': instance.username,
      'password': instance.password,
      'password_confirmation': instance.passwordConfirmation,
      'gender': instance.gender,
      'birthdate': instance.birthdate,
      'device_serial_number': instance.deviceSerialNumber,
      'bio': instance.bio,
      'avatar': instance.avatar,
    };
