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
  static const roles = '/roles';
  static const role = '/roles/<id>';

  static String userById(String id) => '/users/$id';
  static String projectById(String id) => '/projects/$id';
  static String tasksOfProject(String projectId) => '/projects/$projectId/tasks/';
  static String taskById(String id) => '/tasks/$id';
  static String roleById(String id) => '/roles/$id';
}
