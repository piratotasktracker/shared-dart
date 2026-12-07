import '../json.dart';
import 'user.dart';

class ProjectRequest {
  const ProjectRequest({required this.name, this.description = '', this.teamMembers = const []});

  final String name;
  final String description;

  /// User ids.
  final List<String> teamMembers;

  factory ProjectRequest.fromJson(Map<String, dynamic> json) => ProjectRequest(
        name: json['name'] as String,
        description: json['description'] as String? ?? '',
        teamMembers: [for (final id in json['teamMembers'] as List? ?? const []) readId(id)],
      );

  Map<String, dynamic> toJson() => {'name': name, 'description': description, 'teamMembers': teamMembers};
}

class Project {
  const Project({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    this.teamMembers = const [],
  });

  final String id;
  final String name;
  final String description;
  final String createdAt;
  final String updatedAt;
  final List<User> teamMembers;

  factory Project.fromJson(Map<String, dynamic> json) => Project(
        id: readId(json['id']),
        name: json['name'] as String,
        description: json['description'] as String? ?? '',
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
        teamMembers: readList(json['teamMembers'], User.fromJson),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'teamMembers': [for (final member in teamMembers) member.toJson()],
      };
}
