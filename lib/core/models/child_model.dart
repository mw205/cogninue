import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../features/home/data/models/child_entity.dart';
import '../utils/constants/constants.dart';

part 'child_model.g.dart';

@JsonSerializable()
@HiveType(typeId: kChildModelBoxTypeId)
class ChildModel extends ChildEntity {
  ChildModel({
    required super.id,
    required super.name,
    required super.bio,
    required this.username,
    required this.gender,
    required this.genderLocaled,
    required this.birthdate,
    required super.age,
    required super.image,
    required super.type,
    required super.typeLocaled,
    required super.lastActivityAt,
    required super.createdAt,
    required super.createdAtFormatted,
  });

  @HiveField(10)
  final String? username;

  @HiveField(11)
  final String? gender;

  @JsonKey(name: 'gender_localed')
  @HiveField(12)
  final String? genderLocaled;

  @HiveField(13)
  final DateTime? birthdate;

  ChildModel copyWith({
    int? id,
    String? name,
    dynamic bio,
    String? username,
    String? gender,
    String? genderLocaled,
    DateTime? birthdate,
    int? age,
    String? image,
    String? type,
    String? typeLocaled,
    dynamic lastActivityAt,
    String? createdAt,
    String? createdAtFormatted,
  }) {
    return ChildModel(
      id: id ?? this.id,
      name: name ?? this.name,
      bio: bio ?? this.bio,
      username: username ?? this.username,
      gender: gender ?? this.gender,
      genderLocaled: genderLocaled ?? this.genderLocaled,
      birthdate: birthdate ?? this.birthdate,
      age: age ?? this.age,
      image: image ?? this.image,
      type: type ?? this.type,
      typeLocaled: typeLocaled ?? this.typeLocaled,
      lastActivityAt: lastActivityAt ?? this.lastActivityAt,
      createdAt: createdAt ?? this.createdAt,
      createdAtFormatted: createdAtFormatted ?? this.createdAtFormatted,
    );
  }

  factory ChildModel.fromJson(Map<String, dynamic> json) =>
      _$ChildModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChildModelToJson(this);

  @override
  String toString() {
    return "$id, $name, $bio, $username, $gender, $genderLocaled, $birthdate, $age, $image, $type, $typeLocaled, $lastActivityAt, $createdAt, $createdAtFormatted, ";
  }
}
