import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/state/auth/auth_cubit.dart';
import 'package:smart_recu/state/auth/auth_state.dart';

class Greeting extends StatelessWidget {
  const Greeting({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      buildWhen: (AuthState a, AuthState b) => a.user != b.user,
      builder: (BuildContext context, AuthState state) {
        final String? name = state.user?.name;
        if (name == null) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            'Hello, $name',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        );
      },
    );
  }
}
