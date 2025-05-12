import 'dart:convert';

class LoginAsParentRequestBody {
  final String username;

  LoginAsParentRequestBody({
    required this.username,
  });

  LoginAsParentRequestBody copyWith({
    String? username,
  }) {
    return LoginAsParentRequestBody(
      username: username ?? this.username,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': username,
    };
  }

  factory LoginAsParentRequestBody.fromMap(Map<String, dynamic> map) {
    return LoginAsParentRequestBody(
      username: map['username'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory LoginAsParentRequestBody.fromJson(String source) =>
      LoginAsParentRequestBody.fromMap(
          json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'LoginAsParentRequestBody(username: $username)';

  @override
  bool operator ==(covariant LoginAsParentRequestBody other) {
    if (identical(this, other)) return true;

    return other.username == username;
  }

  @override
  int get hashCode => username.hashCode;
}
