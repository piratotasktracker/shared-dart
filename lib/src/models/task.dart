import '../json.dart';
import 'user.dart';

/// Body of task create and update requests. The author is taken from the
/// access token, never from the request.
class TaskRequest {
  const TaskRequest({
    required this.name,
    required this.projectId,
    this.description = '',
    this.status,
    this.assigneeId,
    this.linkedTasks = const [],
  });

  final String name;
  final String description;
  final String? status;
  final String projectId;
  final String? assigneeId;

  /// Task ids.
  final List<String> linkedTasks;

  factory TaskRequest.fromJson(Map<String, dynamic> json) => TaskRequest(
        name: json['name'] as String,
        description: json['description'] as String? ?? '',
        status: json['status'] as String?,
        projectId: readId(json['projectId']),
        assigneeId: readOptionalId(json['assigneeId']),
        linkedTasks: [for (final id in json['linkedTasks'] as List? ?? const []) readId(id)],
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'status': status,
        'projectId': projectId,
        'assigneeId': assigneeId,
        'linkedTasks': linkedTasks,
      };
}

/// A task without its relations, as listed in [Task.linkedTasks].
class TaskSummary {
  const TaskSummary({
    required this.id,
    required this.name,
    required this.projectId,
    required this.createdById,
    required this.createdAt,
    required this.updatedAt,
    this.description = '',
    this.status,
    this.assigneeId,
  });

  final String id;
  final String name;
  final String description;
  final String? status;
  final String projectId;
  final String createdById;
  final String? assigneeId;
  final String createdAt;
  final String updatedAt;

  factory TaskSummary.fromJson(Map<String, dynamic> json) => TaskSummary(
        id: readId(json['id']),
        name: json['name'] as String,
        description: json['description'] as String? ?? '',
        status: json['status'] as String?,
        projectId: readId(json['projectId']),
        createdById: readId(json['createdById']),
        assigneeId: readOptionalId(json['assigneeId']),
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'status': status,
        'projectId': projectId,
        'createdById': createdById,
        'assigneeId': assigneeId,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class Task extends TaskSummary {
  const Task({
    required super.id,
    required super.name,
    required super.projectId,
    required super.createdById,
    required super.createdAt,
    required super.updatedAt,
    required this.createdBy,
    super.description,
    super.status,
    super.assigneeId,
    this.assignee,
    this.linkedTasks = const [],
  });

  final User createdBy;
  final User? assignee;
  final List<TaskSummary> linkedTasks;

  factory Task.fromJson(Map<String, dynamic> json) {
    final summary = TaskSummary.fromJson(json);
    return Task(
      id: summary.id,
      name: summary.name,
      description: summary.description,
      status: summary.status,
      projectId: summary.projectId,
      createdById: summary.createdById,
      assigneeId: summary.assigneeId,
      createdAt: summary.createdAt,
      updatedAt: summary.updatedAt,
      createdBy: User.fromJson((json['createdBy'] as Map).cast<String, dynamic>()),
      assignee: json['assignee'] == null ? null : User.fromJson((json['assignee'] as Map).cast<String, dynamic>()),
      linkedTasks: readList(json['linkedTasks'], TaskSummary.fromJson),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        ...super.toJson(),
        'createdBy': createdBy.toJson(),
        'assignee': assignee?.toJson(),
        'linkedTasks': [for (final task in linkedTasks) task.toJson()],
      };
}
