// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parent_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParentModel _$ParentModelFromJson(Map<String, dynamic> json) => ParentModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      email: json['email'] as String?,
      emailVerifiedAt: json['email_verified_at'],
      gender: json['gender'],
      genderLocaled: json['gender_localed'] as String?,
      birthdate: json['birthdate'],
      unreadNotificationsCount:
          (json['unread_notifications_count'] as num?)?.toInt(),
      image: json['image'] as String?,
      type: json['type'] as String?,
      typeLocaled: json['type_localed'] as String?,
      completedProfile: json['completed_profile'] as bool?,
      lastActivityAt: json['last_activity_at'],
      createdAt: json['created_at'] as String?,
      createdAtFormatted: json['created_at_formatted'] as String?,
    );

Map<String, dynamic> _$ParentModelToJson(ParentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'email_verified_at': instance.emailVerifiedAt,
      'gender': instance.gender,
      'gender_localed': instance.genderLocaled,
      'birthdate': instance.birthdate,
      'unread_notifications_count': instance.unreadNotificationsCount,
      'image': instance.image,
      'type': instance.type,
      'type_localed': instance.typeLocaled,
      'completed_profile': instance.completedProfile,
      'last_activity_at': instance.lastActivityAt,
      'created_at': instance.createdAt,
      'created_at_formatted': instance.createdAtFormatted,
    };
