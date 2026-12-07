import 'package:task_tracker_shared/task_tracker_shared.dart';
import 'package:test/test.dart';

const _user = {'id': 'u1', 'email': 'a@b.c', 'full_name': 'Ann', 'avatar': null, 'roleId': 'r1'};

const _summary = {
  'id': 't1',
  'name': 'Land',
  'description': 'Eagle',
  'status': 'open',
  'projectId': 'p1',
  'createdById': 'u1',
  'assigneeId': null,
  'created_at': '2026-01-01T00:00:00.000Z',
  'updated_at': '2026-01-02T00:00:00.000Z',
};

void main() {
  group('wire format round trips', () {
    final cases = <String, (Map<String, dynamic>, Map<String, dynamic> Function(Map<String, dynamic>))>{
      'ApiMessage': ({'result': 'ok', 'statusCode': 200}, (j) => ApiMessage.fromJson(j).toJson()),
      'LoginRequest': ({'email': 'a@b.c', 'password': 'p'}, (j) => LoginRequest.fromJson(j).toJson()),
      'SignUpRequest': (
        {'email': 'a@b.c', 'password': 'p', 'full_name': 'Ann', 'avatar': null, 'roleId': 'r1'},
        (j) => SignUpRequest.fromJson(j).toJson(),
      ),
      'TokenResponse': ({'token': 'x'}, (j) => TokenResponse.fromJson(j).toJson()),
      'User': (_user, (j) => User.fromJson(j).toJson()),
      'ProjectRequest': (
        {'name': 'Apollo', 'description': '', 'teamMembers': ['u1']},
        (j) => ProjectRequest.fromJson(j).toJson(),
      ),
      'Project': (
        {
          'id': 'p1',
          'name': 'Apollo',
          'description': 'Moon',
          'created_at': '2026-01-01',
          'updated_at': '2026-01-02',
          'teamMembers': [_user],
        },
        (j) => Project.fromJson(j).toJson(),
      ),
      'TaskRequest': (
        {
          'name': 'Land',
          'description': '',
          'status': null,
          'projectId': 'p1',
          'assigneeId': 'u1',
          'linkedTasks': ['t0'],
        },
        (j) => TaskRequest.fromJson(j).toJson(),
      ),
      'CommentRequest': ({'text': 'Done'}, (j) => CommentRequest.fromJson(j).toJson()),
      'Comment': (
        {'id': 'c1', 'taskId': 't1', 'text': 'Done', 'created_at': '2026-01-01T00:00:00.000Z', 'author': _user},
        (j) => Comment.fromJson(j).toJson(),
      ),
      'TaskSummary': (_summary, (j) => TaskSummary.fromJson(j).toJson()),
      'Task': (
        {
          ..._summary,
          'assigneeId': 'u1',
          'createdBy': _user,
          'assignee': _user,
          'linkedTasks': [_summary],
        },
        (j) => Task.fromJson(j).toJson(),
      ),
    };

    cases.forEach((name, testCase) {
      test(name, () => expect(testCase.$2(testCase.$1), testCase.$1));
    });
  });

  group('Activity', () {
    final json = {
      'id': '42',
      'type': 'task_assigned',
      'projectId': 'p1',
      'taskId': 't1',
      'actor': _user,
      'details': {'taskName': 'Land', 'fromId': null, 'from': null, 'toId': 'u1', 'to': 'Ann'},
      'created_at': '2026-01-01T00:00:00.000Z',
    };

    test('round trips', () => expect(Activity.fromJson(json).toJson(), json));

    test('exposes details', () {
      final activity = Activity.fromJson(json);
      expect(activity.type, ActivityType.taskAssigned);
      expect(activity.taskName, 'Land');
      expect(activity.to, 'Ann');
      expect(activity.from, isNull);
    });

    test('unknown types and deleted actors parse', () {
      final activity = Activity.fromJson({...json, 'type': 'something_new', 'actor': null});
      expect(activity.type, ActivityType.unknown);
      expect(activity.actor, isNull);
    });
  });

  group('Role', () {
    final json = {
      'id': 'r1',
      'name': 'Member',
      'isAdmin': false,
      for (final permission in Permission.values) permission.name: permission == Permission.canGetTasks,
    };

    test('round trips every permission flag', () {
      expect(Role.fromJson(json).toJson(), json);
    });

    test('allows only granted permissions', () {
      final role = Role.fromJson(json);
      expect(role.allows(Permission.canGetTasks), isTrue);
      expect(role.allows(Permission.canDeleteTasks), isFalse);
    });

    test('admin allows everything', () {
      final admin = Role.fromJson({...json, 'isAdmin': true});
      expect(Permission.values.every(admin.allows), isTrue);
    });
  });

  group('tolerant parsing', () {
    test('integer ids become strings', () {
      expect(User.fromJson({..._user, 'id': 5, 'roleId': 2}).id, '5');
    });

    test('a task without assignee parses', () {
      final task = Task.fromJson({..._summary, 'createdBy': _user, 'assignee': null});
      expect(task.assignee, isNull);
      expect(task.linkedTasks, isEmpty);
    });

    test('optional request fields default', () {
      final request = TaskRequest.fromJson({'name': 'x', 'projectId': 'p1'});
      expect(request.description, '');
      expect(request.linkedTasks, isEmpty);
    });

    test('wrong types are rejected', () {
      expect(() => User.fromJson({..._user, 'id': true}), throwsFormatException);
      expect(() => LoginRequest.fromJson({'email': 1, 'password': 'p'}), throwsA(isA<TypeError>()));
    });
  });

  test('route helpers fill path parameters', () {
    expect(ApiRoutes.tasksOfProject('p1'), '/projects/p1/tasks/');
    expect(ApiRoutes.taskById('t1'), '/tasks/t1');
  });
}
