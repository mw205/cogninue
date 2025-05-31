import 'package:json_annotation/json_annotation.dart';

part 'add_child_request_body.g.dart';

@JsonSerializable()
class AddChildRequestBody {
  final String name;
  final String username;
  final String password;
  @JsonKey(name: 'password_confirmation')
  final String passwordConfirmation;
  final String gender;
  final String birthdate; // Format: YYYY-MM-DD
  @JsonKey(name: 'device_serial_number')
  final String deviceSerialNumber;
  final String? bio; // Optional
  final String? avatar; // Optional, holds media token

  AddChildRequestBody({
    required this.name,
    required this.username,
    required this.password,
    required this.passwordConfirmation,
    required this.gender,
    required this.birthdate,
    required this.deviceSerialNumber,
    this.bio,
    this.avatar,
  });

  factory AddChildRequestBody.fromJson(Map<String, dynamic> json) =>
      _$AddChildRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$AddChildRequestBodyToJson(this);
}
