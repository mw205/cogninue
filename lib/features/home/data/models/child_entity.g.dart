// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'child_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ChildEntityAdapter extends TypeAdapter<ChildEntity> {
  @override
  final int typeId = 0;

  @override
  ChildEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ChildEntity(
      id: fields[0] as int?,
      name: fields[1] as String?,
      bio: fields[2] as String?,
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
  void write(BinaryWriter writer, ChildEntity obj) {
    writer
      ..writeByte(10)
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
      other is ChildEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
