part of 'app_router.dart';

abstract class Routes {
  static const String splash = _Paths.splash;
  static const String login = _Paths.login;
  static const String signup = _Paths.signup;
  static const String home = _Paths.home;
  static const String searchProperty = _Paths.searchProperty;
}

abstract class _Paths {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String signup = '/signup';


  static const String home = '/home';
  static const String searchProperty = '/searchProperty';
}
