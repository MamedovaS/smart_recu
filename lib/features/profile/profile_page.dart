import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/core/validators.dart';
import 'package:smart_recu/features/auth/logout.dart';
import 'package:smart_recu/state/auth/auth_cubit.dart';
import 'package:smart_recu/state/auth/auth_state.dart';
import 'package:smart_recu/widgets/app_text_field.dart';
import 'package:smart_recu/widgets/confirm_dialog.dart';
import 'package:smart_recu/widgets/info_row.dart';
import 'package:smart_recu/widgets/primary_button.dart';
import 'package:smart_recu/widgets/responsive_body.dart';

/// Stateful only because it owns the name text controller.
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final TextEditingController _name = TextEditingController(
    text: context.read<AuthCubit>().state.user?.name ?? '',
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    final AuthCubit cubit = context.read<AuthCubit>();
    final NavigatorState navigator = Navigator.of(context);
    final bool ok = await confirmDialog(
      context,
      title: 'Delete account?',
      message: 'Your account will be removed.',
      confirmLabel: 'Delete',
    );
    if (ok) {
      navigator.popUntil((Route<dynamic> route) => route.isFirst);
      await cubit.deleteAccount();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ResponsiveBody(
        child: BlocBuilder<AuthCubit, AuthState>(
          buildWhen: (AuthState a, AuthState b) =>
              a.user != b.user || a.busy != b.busy,
          builder: (BuildContext context, AuthState state) {
            return Column(
              children: <Widget>[
                const CircleAvatar(
                  radius: 48,
                  child: Icon(Icons.person, size: 48),
                ),
                const SizedBox(height: 16),
                InfoRow(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: state.user?.email ?? '-',
                ),
                const SizedBox(height: 8),
                AppTextField(
                  label: 'Name',
                  icon: Icons.person_outline,
                  controller: _name,
                  validator: Validators.name,
                ),
                PrimaryButton(
                  label: 'Save changes',
                  loading: state.busy,
                  onPressed: () =>
                      context.read<AuthCubit>().updateName(_name.text),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => confirmAndLogout(context),
                  child: const Text('Log out'),
                ),
                TextButton(
                  onPressed: _delete,
                  child: const Text('Delete account'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
