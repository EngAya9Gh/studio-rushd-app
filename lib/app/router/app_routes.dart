/// Route paths, in one place so screens never hard-code strings.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String update = '/update';

  // Signed-out screens live under /welcome, so going to one keeps Welcome
  // underneath it and the back button works.
  static const String welcome = '/welcome';
  static const String signIn = '/welcome/sign-in';
  static const String forgotPassword = '/welcome/sign-in/forgot';
  static const String signUp = '/welcome/sign-up';

  /// Takes `?email=`.
  static const String checkInbox = '/welcome/check-inbox';

  // Signed-in tabs, then full-screen pages above them.
  static const String home = '/';
  static const String library = '/library';
  static const String plan = '/plan';
  static const String account = '/account';
  static const String create = '/create';

  static bool isSignedOutOnly(String location) => location.startsWith(welcome);
}
