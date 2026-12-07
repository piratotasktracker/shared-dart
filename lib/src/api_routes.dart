/// REST paths. Path parameters use shelf_router's `<name>` syntax; build
/// concrete paths with the helper methods.
abstract final class ApiRoutes {
  static const health = '/';
  static const login = '/login';
  static const signUp = '/signUp';
  static const me = '/me';
  static const users = '/users';
  static const user = '/users/<id>';
  static const projects = '/projects';
  static const project = '/projects/<id>';
  static const projectTasks = '/projects/<id>/tasks/';
  static const tasks = '/tasks';
  static const myTasks = '/tasks/me';
  static const task = '/tasks/<id>';
  static const taskComments = '/tasks/<id>/comments';
  static const taskComment = '/tasks/<id>/comments/<commentId>';
  static const activity = '/activity';
  static const projectActivity = '/projects/<id>/activity';
  static const roles = '/roles';
  static const role = '/roles/<id>';

  static String userById(String id) => '/users/$id';
  static String projectById(String id) => '/projects/$id';
  static String tasksOfProject(String projectId) => '/projects/$projectId/tasks/';
  static String taskById(String id) => '/tasks/$id';
  static String commentsOfTask(String taskId) => '/tasks/$taskId/comments';
  static String commentById(String taskId, String commentId) => '/tasks/$taskId/comments/$commentId';
  static String roleById(String id) => '/roles/$id';
  static String activityOfProject(String projectId) => '/projects/$projectId/activity';
}

/// Query parameters of the activity feeds: page size and the id of the last
/// entry already shown, to load older entries.
abstract final class ActivityQuery {
  static const limit = 'limit';
  static const before = 'before';
  static const defaultLimit = 30;
  static const maxLimit = 100;
}
