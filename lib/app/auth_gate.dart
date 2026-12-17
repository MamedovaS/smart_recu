import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/features/auth/login_page.dart';
import 'package:smart_recu/features/home/home_page.dart';
import 'package:smart_recu/state/auth/auth_cubit.dart';
import 'package:smart_recu/state/auth/auth_state.dart';

/// Shows the right first screen for the current authentication state.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      buildWhen: (AuthState before, AuthState now) =>
          before.status != now.status,
      builder: (BuildContext context, AuthState state) {
        return switch (state.status) {
          AuthStatus.unknown => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          AuthStatus.authenticated => const HomePage(),
          AuthStatus.unauthenticated => const LoginPage(),
        };
      },
    );
  }
}
