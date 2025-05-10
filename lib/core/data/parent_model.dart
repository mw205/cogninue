import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'parent_model.g.dart';

@JsonSerializable()
class ParentModel {
  ParentModel({
    required this.id,
    required this.name,
    required this.email,
    required this.emailVerifiedAt,
    required this.gender,
    required this.genderLocaled,
    required this.birthdate,
    required this.unreadNotificationsCount,
    required this.image,
    required this.type,
    required this.typeLocaled,
    required this.completedProfile,
    required this.lastActivityAt,
    required this.createdAt,
    required this.createdAtFormatted,
  });

  final int? id;
  final String? name;
  final String? email;

  @JsonKey(name: 'email_verified_at')
  final dynamic emailVerifiedAt;
  final dynamic gender;

  @JsonKey(name: 'gender_localed')
  final String? genderLocaled;
  final dynamic birthdate;

  @JsonKey(name: 'unread_notifications_count')
  final int? unreadNotificationsCount;
  final String? image;
  final String? type;

  @JsonKey(name: 'type_localed')
  final String? typeLocaled;

  @JsonKey(name: 'completed_profile')
  final bool? completedProfile;

  @JsonKey(name: 'last_activity_at')
  final dynamic lastActivityAt;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'created_at_formatted')
  final String? createdAtFormatted;

  ParentModel copyWith({
    int? id,
    String? name,
    String? email,
    dynamic emailVerifiedAt,
    dynamic gender,
    String? genderLocaled,
    dynamic birthdate,
    int? unreadNotificationsCount,
    String? image,
    String? type,
    String? typeLocaled,
    bool? completedProfile,
    dynamic lastActivityAt,
    String? createdAt,
    String? createdAtFormatted,
  }) {
    return ParentModel(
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
    );
  }

  factory ParentModel.fromJson(Map<String, dynamic> json) =>
      _$ParentModelFromJson(json);

  Map<String, dynamic> toJson() => _$ParentModelToJson(this);

  @override
  String toString() {
    return "$id, $name, $email, $emailVerifiedAt, $gender, $genderLocaled, $birthdate, $unreadNotificationsCount, $image, $type, $typeLocaled, $completedProfile, $lastActivityAt, $createdAt, $createdAtFormatted, ";
  }
}
