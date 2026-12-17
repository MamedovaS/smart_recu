import 'package:flutter/widgets.dart';
import 'package:smart_recu/features/auth/login_page.dart';
import 'package:smart_recu/features/auth/register_page.dart';
import 'package:smart_recu/features/home/home_page.dart';
import 'package:smart_recu/features/profile/profile_page.dart';
import 'package:smart_recu/features/splash/splash_page.dart';

abstract final class Routes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> get table => <String, WidgetBuilder>{
        splash: (_) => const SplashPage(),
        login: (_) => const LoginPage(),
        register: (_) => const RegisterPage(),
        home: (_) => const HomePage(),
        profile: (_) => const ProfilePage(),
      };
}
