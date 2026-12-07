import '../json.dart';
import 'user.dart';

enum ActivityType {
  taskCreated('task_created'),
  taskUpdated('task_updated'),
  taskAssigned('task_assigned'),
  taskStatusChanged('task_status_changed'),
  taskDeleted('task_deleted'),
  commentAdded('comment_added'),
  projectCreated('project_created'),
  projectUpdated('project_updated'),
  projectMemberAdded('project_member_added'),

  /// A type this version of the package does not know yet.
  unknown('unknown');

  const ActivityType(this.wire);

  final String wire;

  static ActivityType fromWire(String value) =>
      values.firstWhere((type) => type.wire == value, orElse: () => unknown);
}

/// One entry of an activity feed, newest first. [details] is a snapshot taken
/// when the event happened, so it stays readable after the task changes or is
/// deleted.
class Activity {
  const Activity({
    required this.id,
    required this.type,
    required this.projectId,
    required this.createdAt,
    this.taskId,
    this.actor,
    this.details = const {},
  });

  final String id;
  final ActivityType type;
  final String projectId;
  final String? taskId;

  /// Null when the user who acted has been deleted.
  final User? actor;
  final Map<String, dynamic> details;
  final String createdAt;

  String? get taskName => details['taskName'] as String?;
  String? get projectName => details['projectName'] as String?;

  /// Previous and new value: status for [ActivityType.taskStatusChanged],
  /// assignee name for [ActivityType.taskAssigned].
  String? get from => details['from'] as String?;
  String? get to => details['to'] as String?;

  /// Assignee ids for [ActivityType.taskAssigned].
  String? get fromId => details['fromId'] as String?;
  String? get toId => details['toId'] as String?;

  /// Member id and name for [ActivityType.projectMemberAdded].
  String? get memberId => details['memberId'] as String?;
  String? get memberName => details['memberName'] as String?;

  /// Comment id and text for [ActivityType.commentAdded].
  String? get commentId => details['commentId'] as String?;
  String? get text => details['text'] as String?;

  /// Changed field names for [ActivityType.taskUpdated] and [ActivityType.projectUpdated].
  List<String> get fields => [for (final field in details['fields'] as List? ?? const []) field as String];

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
        id: readId(json['id']),
        type: ActivityType.fromWire(json['type'] as String),
        projectId: readId(json['projectId']),
        taskId: readOptionalId(json['taskId']),
        actor: json['actor'] == null ? null : User.fromJson((json['actor'] as Map).cast<String, dynamic>()),
        details: (json['details'] as Map?)?.cast<String, dynamic>() ?? const {},
        createdAt: json['created_at'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.wire,
        'projectId': projectId,
        'taskId': taskId,
        'actor': actor?.toJson(),
        'details': details,
        'created_at': createdAt,
      };
}
