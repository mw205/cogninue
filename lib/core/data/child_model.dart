import 'package:json_annotation/json_annotation.dart';
part 'child_model.g.dart';
@JsonSerializable()
class Child {
  final int id;
  final String name;
  final DateTime? birthdate;
  final String username;
  // Password field removed - should not be in frontend model
  final int parentId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Child({
    required this.id,
    required this.name,
    this.birthdate,
    required this.username,
    required this.parentId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Child.fromJson(Map<String, dynamic> json) => _$ChildFromJson(json);
  Map<String, dynamic> toJson() => _$ChildToJson(this);
}
