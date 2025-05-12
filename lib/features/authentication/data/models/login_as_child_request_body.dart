import 'dart:convert';

class LoginAsChildRequestBody {
  final String username;
  final String password;

  LoginAsChildRequestBody({required this.username, required this.password});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': username,
      'password': password,
    };
  }

  factory LoginAsChildRequestBody.fromMap(Map<String, dynamic> map) {
    return LoginAsChildRequestBody(
      username: map['username'] as String,
      password: map['password'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory LoginAsChildRequestBody.fromJson(String source) =>
      LoginAsChildRequestBody.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );
}
