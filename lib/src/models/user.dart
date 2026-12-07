import '../json.dart';

class User {
  const User({
    required this.id,
    required this.email,
    required this.fullName,
    required this.roleId,
    this.avatar,
  });

  final String id;
  final String email;
  final String fullName;
  final String? avatar;

  /// Empty when the user has no role.
  final String roleId;

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: readId(json['id']),
        email: json['email'] as String,
        fullName: json['full_name'] as String,
        avatar: json['avatar'] as String?,
        roleId: readOptionalId(json['roleId']) ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'full_name': fullName,
        'avatar': avatar,
        'roleId': roleId,
      };
}
