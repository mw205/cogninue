// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parent_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ParentModelAdapter extends TypeAdapter<ParentModel> {
  @override
  final int typeId = 13;

  @override
  ParentModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ParentModel(
      id: fields[0] as int?,
      name: fields[1] as String?,
      email: fields[2] as String?,
      emailVerifiedAt: fields[3] as String?,
      gender: fields[4] as String?,
      genderLocaled: fields[5] as String?,
      birthdate: fields[6] as String?,
      unreadNotificationsCount: fields[7] as int?,
      image: fields[8] as String?,
      type: fields[9] as String?,
      typeLocaled: fields[10] as String?,
      completedProfile: fields[11] as bool?,
      lastActivityAt: fields[12] as String?,
      createdAt: fields[13] as String?,
      createdAtFormatted: fields[14] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, ParentModel obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.emailVerifiedAt)
      ..writeByte(4)
      ..write(obj.gender)
      ..writeByte(5)
      ..write(obj.genderLocaled)
      ..writeByte(6)
      ..write(obj.birthdate)
      ..writeByte(7)
      ..write(obj.unreadNotificationsCount)
      ..writeByte(8)
      ..write(obj.image)
      ..writeByte(9)
      ..write(obj.type)
      ..writeByte(10)
      ..write(obj.typeLocaled)
      ..writeByte(11)
      ..write(obj.completedProfile)
      ..writeByte(12)
      ..write(obj.lastActivityAt)
      ..writeByte(13)
      ..write(obj.createdAt)
      ..writeByte(14)
      ..write(obj.createdAtFormatted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ParentModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParentModel _$ParentModelFromJson(Map<String, dynamic> json) => ParentModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      email: json['email'] as String?,
      emailVerifiedAt: json['email_verified_at'] as String?,
      gender: json['gender'] as String?,
      genderLocaled: json['gender_localed'] as String?,
      birthdate: json['birthdate'] as String?,
      unreadNotificationsCount:
          (json['unread_notifications_count'] as num?)?.toInt(),
      image: json['image'] as String?,
      type: json['type'] as String?,
      typeLocaled: json['type_localed'] as String?,
      completedProfile: json['completed_profile'] as bool?,
      lastActivityAt: json['last_activity_at'] as String?,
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
