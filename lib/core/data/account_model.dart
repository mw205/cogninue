import 'package:json_annotation/json_annotation.dart';
part 'account_model.g.dart';
@JsonSerializable()
class Account {
  final int id;
  final int userId;
  final String type;
  final String provider;
  final String providerAccountId;
  final String? refreshToken;
  // Use @JsonKey if JSON key differs from field name (e.g., access_token)
  // @JsonKey(name: 'access_token')
  final String? accessToken;
  final String? tokenType;
  final String? scope;
  final String? idToken;
  final String? oauthTokenSecret;
  final int? expiresAt;
  final int? refreshTokenExpiresIn;
  final DateTime createdAt;
  final DateTime updatedAt;

  Account({
    required this.id,
    required this.userId,
    required this.type,
    required this.provider,
    required this.providerAccountId,
    this.refreshToken,
    this.accessToken,
    this.tokenType,
    this.scope,
    this.idToken,
    this.oauthTokenSecret,
    this.expiresAt,
    this.refreshTokenExpiresIn,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Account.fromJson(Map<String, dynamic> json) =>
      _$AccountFromJson(json);
  Map<String, dynamic> toJson() => _$AccountToJson(this);
}
