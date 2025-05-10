import 'package:json_annotation/json_annotation.dart';

part 'child_model.g.dart';

@JsonSerializable()
class ChildModel {
  ChildModel({
    required this.id,
    required this.name,
    required this.bio,
    required this.username,
    required this.gender,
    required this.genderLocaled,
    required this.birthdate,
    required this.age,
    required this.image,
    required this.type,
    required this.typeLocaled,
    required this.lastActivityAt,
    required this.createdAt,
    required this.createdAtFormatted,
  });

  final int? id;
  final String? name;
  final dynamic bio;
  final String? username;
  final String? gender;

  @JsonKey(name: 'gender_localed')
  final String? genderLocaled;
  final DateTime? birthdate;
  final int? age;
  final String? image;
  final String? type;

  @JsonKey(name: 'type_localed')
  final String? typeLocaled;

  @JsonKey(name: 'last_activity_at')
  final dynamic lastActivityAt;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'created_at_formatted')
  final String? createdAtFormatted;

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
