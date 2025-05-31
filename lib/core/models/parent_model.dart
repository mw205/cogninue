import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:json_annotation/json_annotation.dart';

import '../utils/constants/constants.dart';

part 'parent_model.g.dart';

@JsonSerializable()
@HiveType(typeId: kParentBoxTypeId) // Unique typeId
class ParentModel extends HiveObject {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String? name;

  @HiveField(2)
  final String? email;

  @JsonKey(name: 'email_verified_at')
  @HiveField(3)
  final String? emailVerifiedAt;

  @HiveField(4)
  final String? gender;

  @JsonKey(name: 'gender_localed')
  @HiveField(5)
  final String? genderLocaled;

  @HiveField(6)
  final String? birthdate; // Store dynamic as String?

  @JsonKey(name: 'unread_notifications_count')
  @HiveField(7)
  final int? unreadNotificationsCount;

  @HiveField(8)
  final String? image;

  @HiveField(9)
  final String? type;

  @JsonKey(name: 'type_localed')
  @HiveField(10)
  final String? typeLocaled;

  @JsonKey(name: 'completed_profile')
  @HiveField(11)
  final bool? completedProfile;

  @JsonKey(name: 'last_activity_at')
  @HiveField(12)
  final String? lastActivityAt; // Store dynamic as String?

  @JsonKey(name: 'created_at')
  @HiveField(13)
  final String? createdAt;

  @JsonKey(name: 'created_at_formatted')
  @HiveField(14)
  final String? createdAtFormatted;

  ParentModel({
    this.id,
    this.name,
    this.email,
    this.emailVerifiedAt,
    this.gender,
    this.genderLocaled,
    this.birthdate,
    this.unreadNotificationsCount,
    this.image,
    this.type,
    this.typeLocaled,
    this.completedProfile,
    this.lastActivityAt,
    this.createdAt,
    this.createdAtFormatted,
  });

  factory ParentModel.fromJson(Map<String, dynamic> json) {
    final original = _$ParentModelFromJson(json);
    return ParentModel(
      id: original.id,
      name: original.name,
      email: original.email,
      emailVerifiedAt: json['email_verified_at']?.toString(), // Convert
      gender: json['gender']?.toString(), // Convert
      genderLocaled: original.genderLocaled,
      birthdate: json['birthdate']?.toString(), // Convert
      unreadNotificationsCount: original.unreadNotificationsCount,
      image: original.image,
      type: original.type,
      typeLocaled: original.typeLocaled,
      completedProfile: original.completedProfile,
      lastActivityAt: json['last_activity_at']?.toString(), // Convert
      createdAt: original.createdAt,
      createdAtFormatted: original.createdAtFormatted,
    );
  }

  Map<String, dynamic> toJson() {
    final json = _$ParentModelToJson(this);
    // Ensure dynamic fields are handled correctly if needed
    json['email_verified_at'] = emailVerifiedAt;
    json['gender'] = gender;
    json['birthdate'] = birthdate;
    json['last_activity_at'] = lastActivityAt;
    return json;
  }
}
