import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_profile_request_body.g.dart';

@JsonSerializable()
class UpdateProfileRequestBody {
  String name;
  String email;
  String avatar;
  String gender;
  String birthdate;
  String password;
  String passwordConfirmation;

  UpdateProfileRequestBody(
      {required this.name,
      required this.email,
      required this.avatar,
      required this.gender,
      required this.birthdate,
      required this.password,
      required this.passwordConfirmation});
  factory UpdateProfileRequestBody.fromJson(json) =>
      _$UpdateProfileRequestBodyFromJson(json);
  Map<String, dynamic> toJson() => _$UpdateProfileRequestBodyToJson(this);
}
