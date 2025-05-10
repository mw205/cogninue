import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class User {
  final int id;
  final String name;
  final String? email; // Nullable: Present in parent, not in child
  final String? emailVerifiedAt; // Nullable: Present in parent, can be null
  final String? gender; // Can be null or have a value like "male"
  final String genderLocaled;
  final String? birthdate; // Can be null or have a date string
  final int? unreadNotificationsCount; // Nullable: Present in parent
  final String image;
  final String type; // "parent" or "child"
  final String typeLocaled;
  final bool? completedProfile; // Nullable: Present in parent
  final String? lastActivityAt; // Can be null
  final String createdAt;
  final String createdAtFormatted;
  final String? bio; // Nullable: Present in child
  final String? username; // Nullable: Present in child
  final int? age; // Nullable: Present in child

  User({
    required this.id,
    required this.name,
    this.email,
    this.emailVerifiedAt,
    this.gender,
    required this.genderLocaled,
    this.birthdate,
    this.unreadNotificationsCount,
    required this.image,
    required this.type,
    required this.typeLocaled,
    this.completedProfile,
    this.lastActivityAt,
    required this.createdAt,
    required this.createdAtFormatted,
    this.bio,
    this.username,
    this.age,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? emailVerifiedAt,
    String? gender,
    String? genderLocaled,
    String? birthdate,
    int? unreadNotificationsCount,
    String? image,
    String? type,
    String? typeLocaled,
    bool? completedProfile,
    String? lastActivityAt,
    String? createdAt,
    String? createdAtFormatted,
    String? bio,
    String? username,
    int? age,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      gender: gender ?? this.gender,
      genderLocaled: genderLocaled ?? this.genderLocaled,
      birthdate: birthdate ?? this.birthdate,
      unreadNotificationsCount:
          unreadNotificationsCount ?? this.unreadNotificationsCount,
      image: image ?? this.image,
      type: type ?? this.type,
      typeLocaled: typeLocaled ?? this.typeLocaled,
      completedProfile: completedProfile ?? this.completedProfile,
      lastActivityAt: lastActivityAt ?? this.lastActivityAt,
      createdAt: createdAt ?? this.createdAt,
      createdAtFormatted: createdAtFormatted ?? this.createdAtFormatted,
      bio: bio ?? this.bio,
      username: username ?? this.username,
      age: age ?? this.age,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, type: $type, email: $email, username: $username)';
  }
}
