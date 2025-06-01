// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'child_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ChildModelAdapter extends TypeAdapter<ChildModel> {
  @override
  final int typeId = 1;

  @override
  ChildModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ChildModel(
      id: fields[0] as int?,
      name: fields[1] as String?,
      bio: fields[2] as String?,
      username: fields[10] as String?,
      gender: fields[11] as String?,
      genderLocaled: fields[12] as String?,
      birthdate: fields[13] as DateTime?,
      age: fields[3] as int?,
      image: fields[4] as String?,
      type: fields[5] as String?,
      typeLocaled: fields[6] as String?,
      lastActivityAt: fields[7] as dynamic,
      createdAt: fields[8] as String?,
      createdAtFormatted: fields[9] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, ChildModel obj) {
    writer
      ..writeByte(14)
      ..writeByte(10)
      ..write(obj.username)
      ..writeByte(11)
      ..write(obj.gender)
      ..writeByte(12)
      ..write(obj.genderLocaled)
      ..writeByte(13)
      ..write(obj.birthdate)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.bio)
      ..writeByte(3)
      ..write(obj.age)
      ..writeByte(4)
      ..write(obj.image)
      ..writeByte(5)
      ..write(obj.type)
      ..writeByte(6)
      ..write(obj.typeLocaled)
      ..writeByte(7)
      ..write(obj.lastActivityAt)
      ..writeByte(8)
      ..write(obj.createdAt)
      ..writeByte(9)
      ..write(obj.createdAtFormatted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChildModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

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
