class LoginRequest {
  const LoginRequest({required this.email, required this.password});

  final String email;
  final String password;

  factory LoginRequest.fromJson(Map<String, dynamic> json) => LoginRequest(
        email: json['email'] as String,
        password: json['password'] as String,
      );

  Map<String, dynamic> toJson() => {'email': email, 'password': password};
}

class SignUpRequest {
  const SignUpRequest({
    required this.email,
    required this.password,
    this.fullName,
    this.avatar,
    this.roleId,
  });

  final String email;
  final String password;
  final String? fullName;
  final String? avatar;
  final String? roleId;

  factory SignUpRequest.fromJson(Map<String, dynamic> json) => SignUpRequest(
        email: json['email'] as String,
        password: json['password'] as String,
        fullName: json['full_name'] as String?,
        avatar: json['avatar'] as String?,
        roleId: json['roleId'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
        'full_name': fullName,
        'avatar': avatar,
        'roleId': roleId,
      };
}

class TokenResponse {
  const TokenResponse({required this.token});

  final String token;

  factory TokenResponse.fromJson(Map<String, dynamic> json) => TokenResponse(token: json['token'] as String);

  Map<String, dynamic> toJson() => {'token': token};
}
