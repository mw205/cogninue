import 'dart:convert';

import 'package:cogninue/core/utils/helpers/date_time_helper.dart';
import 'package:json_annotation/json_annotation.dart';

part 'verification_token.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.none,
    createToJson: true) // Explicitly keep camelCase
class VerificationToken {
  final int id;
  final String token;
  // Use @JsonKey to map private field if needed, or make public if serialized
  @JsonKey(name: 'payload')
  final String? _payload;
  final DateTime expiresAt;
  // Handle potential null/missing IP from JSON if necessary
  @JsonKey(defaultValue: 'N/A')
  final String ipAddress;
  final String email;
  final DateTime createdAt;
  final DateTime updatedAt;

  VerificationToken({
    required this.id,
    required this.token,
    String? payload,
    required this.expiresAt,
    required this.ipAddress,
    required this.email,
    required this.createdAt,
    required this.updatedAt,
  }) : _payload = payload;

  // Helper methods remain, exclude from JSON
  Map<String, dynamic> decodePayload() {
    if (_payload == null || _payload.isEmpty) return {};
    try {
      final decodedBytes = base64Url.decode(base64Url.normalize(_payload));
      final decodedJson = utf8.decode(decodedBytes);
      final data = jsonDecode(decodedJson);
      return (data is Map) ? data.cast<String, dynamic>() : {};
    } catch (e) {
      return {};
    }
  }

  String getEmail() => email;

  String generateLink() {
    return "Token: $token (Expires: ${expiresAt.format('yyyy-MM-dd HH:mm')})";
  }

  bool isExpired() => DateTime.now().isAfter(expiresAt);

  factory VerificationToken.fromJson(Map<String, dynamic> json) =>
      _$VerificationTokenFromJson(json);
  Map<String, dynamic> toJson() => _$VerificationTokenToJson(this);
}
