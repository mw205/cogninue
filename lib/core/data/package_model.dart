import 'package:json_annotation/json_annotation.dart';

part 'package_model.g.dart';

@JsonSerializable()
class PackageModel {
  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'description')
  String description;

  @JsonKey(name: 'price')
  double price;

  @JsonKey(name: 'discount_price')
  double discountPrice;

  @JsonKey(name: 'created_at')
  String createdAt;

  @JsonKey(name: 'created_at_formated')
  String createdAtFormated;

  PackageModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discountPrice,
    required this.createdAt,
    required this.createdAtFormated,
  });

  factory PackageModel.fromJson(Map<String, dynamic> json) =>
      _$PackageModelFromJson(json);

  Map<String, dynamic> toJson() => _$PackageModelToJson(this);
}
