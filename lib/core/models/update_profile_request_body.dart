import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_profile_request_body.g.dart';

@JsonSerializable()
class UpdateProfileRequestBody {
  String name;
  String email;
  ///media token
  String avatar;
  /// "male" or "female"
  String gender;
  /// Format: Y-m-d
  String birthdate;
  String password;
  @JsonKey(name: 'password_confirmation')
  String passwordConfirmation;

  UpdateProfileRequestBody({
    required this.name,
    required this.email,
    required this.avatar,
    required this.gender,
    required this.birthdate,
    required this.password,
    required this.passwordConfirmation,
  });

  factory UpdateProfileRequestBody.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProfileRequestBodyToJson(this);
}
