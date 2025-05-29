import 'package:cogninue/core/utils/constants/constants.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'child_entity.g.dart';

@HiveType(typeId: kChildrenBoxTypeId)
class ChildEntity extends HiveObject {
  ChildEntity({
    required this.id,
    required this.name,
    required this.bio,
    required this.age,
    required this.image,
    required this.type,
    required this.typeLocaled,
    required this.lastActivityAt,
    required this.createdAt,
    required this.createdAtFormatted,
  });

  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String? name;

  @HiveField(2)
  final String? bio;

  @HiveField(3)
  final int? age;

  @HiveField(4)
  final String? image;

  @HiveField(5)
  final String? type;

  @HiveField(6)
  @JsonKey(name: 'type_localed')
  final String? typeLocaled;

  @HiveField(7)
  @JsonKey(name: 'last_activity_at')
  final dynamic lastActivityAt;

  @HiveField(8)
  @JsonKey(name: 'created_at')
  final String? createdAt;

  @HiveField(9)
  @JsonKey(name: 'created_at_formatted')
  final String? createdAtFormatted;

  factory ChildEntity.fromJson(Map<String, dynamic> json) {
    return ChildEntity(
      id: json["id"],
      name: json["name"],
      bio: json["bio"],
      age: json["age"],
      image: json["image"],
      type: json["type"],
      typeLocaled: json["type_localed"],
      lastActivityAt: json["last_activity_at"],
      createdAt: json["created_at"],
      createdAtFormatted: json["created_at_formatted"],
    );
  }

  @override
  String toString() {
    return "$id, $name, $bio, $age, $image, $type, $typeLocaled, $lastActivityAt, $createdAt, $createdAtFormatted, ";
  }
}
