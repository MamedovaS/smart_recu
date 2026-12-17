import 'package:flutter/widgets.dart';
import 'package:smart_recu/features/auth/register_page.dart';
import 'package:smart_recu/features/profile/profile_page.dart';

/// Login and home are not routes: `AuthGate` picks them from the auth state.
abstract final class Routes {
  static const String register = '/register';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> get table => <String, WidgetBuilder>{
        register: (_) => const RegisterPage(),
        profile: (_) => const ProfilePage(),
      };
}
