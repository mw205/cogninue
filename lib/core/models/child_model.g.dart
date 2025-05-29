// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'child_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChildModel _$ChildModelFromJson(Map<String, dynamic> json) => ChildModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      bio: json['bio'] as String?,
      username: json['username'] as String?,
      gender: json['gender'] as String?,
      genderLocaled: json['gender_localed'] as String?,
      birthdate: json['birthdate'] == null
          ? null
          : DateTime.parse(json['birthdate'] as String),
      age: (json['age'] as num?)?.toInt(),
      image: json['image'] as String?,
      type: json['type'] as String?,
      typeLocaled: json['type_localed'] as String?,
      lastActivityAt: json['last_activity_at'],
      createdAt: json['created_at'] as String?,
      createdAtFormatted: json['created_at_formatted'] as String?,
    );

Map<String, dynamic> _$ChildModelToJson(ChildModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'bio': instance.bio,
      'age': instance.age,
      'image': instance.image,
      'type': instance.type,
      'type_localed': instance.typeLocaled,
      'last_activity_at': instance.lastActivityAt,
      'created_at': instance.createdAt,
      'created_at_formatted': instance.createdAtFormatted,
      'username': instance.username,
      'gender': instance.gender,
      'gender_localed': instance.genderLocaled,
      'birthdate': instance.birthdate?.toIso8601String(),
    };
