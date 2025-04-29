import 'package:json_annotation/json_annotation.dart';
part 'user_model.g.dart';
@JsonSerializable()
class User {
  final int id;
  final String name;
  final String email;
  final String? image;
  final int? parentId;
  final DateTime? emailVerifiedAt;
  final DateTime? lastActivityAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.image,
    this.parentId,
    this.emailVerifiedAt,
    this.lastActivityAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
