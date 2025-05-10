// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String?,
      emailVerifiedAt: json['emailVerifiedAt'] as String?,
      gender: json['gender'] as String?,
      genderLocaled: json['genderLocaled'] as String,
      birthdate: json['birthdate'] as String?,
      unreadNotificationsCount:
          (json['unreadNotificationsCount'] as num?)?.toInt(),
      image: json['image'] as String,
      type: json['type'] as String,
      typeLocaled: json['typeLocaled'] as String,
      completedProfile: json['completedProfile'] as bool?,
      lastActivityAt: json['lastActivityAt'] as String?,
      createdAt: json['createdAt'] as String,
      createdAtFormatted: json['createdAtFormatted'] as String,
      bio: json['bio'] as String?,
      username: json['username'] as String?,
      age: (json['age'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'emailVerifiedAt': instance.emailVerifiedAt,
      'gender': instance.gender,
      'genderLocaled': instance.genderLocaled,
      'birthdate': instance.birthdate,
      'unreadNotificationsCount': instance.unreadNotificationsCount,
      'image': instance.image,
      'type': instance.type,
      'typeLocaled': instance.typeLocaled,
      'completedProfile': instance.completedProfile,
      'lastActivityAt': instance.lastActivityAt,
      'createdAt': instance.createdAt,
      'createdAtFormatted': instance.createdAtFormatted,
      'bio': instance.bio,
      'username': instance.username,
      'age': instance.age,
    };
