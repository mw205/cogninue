import 'package:json_annotation/json_annotation.dart';

part 'level_model.g.dart';

@JsonSerializable()
class Level {
  final int id;
  final String name;
  final String description;
  final double price;
  final double? discountPrice;
  final DateTime createdAt;
  final DateTime updatedAt;

  Level({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.discountPrice,
    required this.createdAt,
    required this.updatedAt,
  });

  bool hasDiscount() => discountPrice != null && discountPrice! < price;

  bool isPaid() => price > 0;

  factory Level.fromJson(Map<String, dynamic> json) => _$LevelFromJson(json);
  Map<String, dynamic> toJson() => _$LevelToJson(this);
}
