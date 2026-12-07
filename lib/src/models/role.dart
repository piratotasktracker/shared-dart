import '../json.dart';
import '../permission.dart';

/// Body of role create and update requests.
class RoleRequest {
  const RoleRequest({required this.name, this.isAdmin = false, this.permissions = const {}});

  final String name;

  /// Admins pass every permission check.
  final bool isAdmin;
  final Set<Permission> permissions;

  bool allows(Permission permission) => isAdmin || permissions.contains(permission);

  factory RoleRequest.fromJson(Map<String, dynamic> json) => RoleRequest(
        name: json['name'] as String,
        isAdmin: json['isAdmin'] as bool? ?? false,
        permissions: {
          for (final permission in Permission.values)
            if (json[permission.name] == true) permission,
        },
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'isAdmin': isAdmin,
        for (final permission in Permission.values) permission.name: permissions.contains(permission),
      };
}

class Role extends RoleRequest {
  const Role({required this.id, required super.name, super.isAdmin, super.permissions});

  final String id;

  factory Role.fromJson(Map<String, dynamic> json) {
    final request = RoleRequest.fromJson(json);
    return Role(id: readId(json['id']), name: request.name, isAdmin: request.isAdmin, permissions: request.permissions);
  }

  @override
  Map<String, dynamic> toJson() => {'id': id, ...super.toJson()};
}
