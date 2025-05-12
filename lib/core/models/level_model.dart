import 'package:json_annotation/json_annotation.dart';

part 'level_model.g.dart';

@JsonSerializable()
class LevelAuthorization {
  final bool join;

  LevelAuthorization({required this.join});

  factory LevelAuthorization.fromJson(Map<String, dynamic> json) =>
      _$LevelAuthorizationFromJson(json);

  Map<String, dynamic> toJson() => _$LevelAuthorizationToJson(this);

  @override
  String toString() => 'LevelAuthorization(join: $join)';
}

@JsonSerializable(explicitToJson: true)
class Level {
  final int id;
  final String name;
  final String description;

  @JsonKey(name: 'is_paid')
  final bool isPaid;

  @JsonKey(name: 'has_discount')
  final bool hasDiscount;

  final num price;

  @JsonKey(name: 'discount_price', includeIfNull: false)
  final num? discountPrice;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'created_at_formatted')
  final String createdAtFormatted;

  @JsonKey(includeIfNull: false)
  final int? points;

  @JsonKey(name: 'minimum_points', includeIfNull: false)
  final int? minimumPoints;

  @JsonKey(includeIfNull: false)
  final bool? passed;

  @JsonKey(name: 'total_questions', includeIfNull: false)
  final int? totalQuestions;

  @JsonKey(name: 'total_answered', includeIfNull: false)
  final int? totalAnswered;

  @JsonKey(includeIfNull: false)
  final LevelAuthorization? authorize;

  Level({
    required this.id,
    required this.name,
    required this.description,
    required this.isPaid,
    required this.hasDiscount,
    required this.price,
    this.discountPrice,
    required this.createdAt,
    required this.createdAtFormatted,
    this.points,
    this.minimumPoints,
    this.passed,
    this.totalQuestions,
    this.totalAnswered,
    this.authorize,
  });

  factory Level.fromJson(Map<String, dynamic> json) => _$LevelFromJson(json);

  Map<String, dynamic> toJson() => _$LevelToJson(this);

  @override
  String toString() {
    return 'Level(id: $id, name: $name, price: $price, points: $points, passed: $passed, authorize: $authorize)';
  }
}
