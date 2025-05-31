import 'package:json_annotation/json_annotation.dart';

part 'child_data_request_body.g.dart';

@JsonSerializable()
class ChildDataRequestBody {
  final String name;
  final String? username;
  final String password;
  @JsonKey(name: 'password_confirmation')
  final String passwordConfirmation;
  final String gender;
  final String birthdate; // Format: YYYY-MM-DD
  @JsonKey(name: 'device_serial_number')
  final String? deviceSerialNumber;
  final String? bio; // Optional
  final String? avatar; // Optional, holds media token

  ChildDataRequestBody({
    required this.name,
    this.username,
    required this.password,
    required this.passwordConfirmation,
    required this.gender,
    required this.birthdate,
    this.deviceSerialNumber,
    this.bio,
    this.avatar,
  });

  factory ChildDataRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ChildDataRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$ChildDataRequestBodyToJson(this);
}
