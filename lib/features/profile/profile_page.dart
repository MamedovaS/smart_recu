import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/core/validators.dart';
import 'package:smart_recu/data/models/user.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/widgets/app_text_field.dart';
import 'package:smart_recu/widgets/confirm_dialog.dart';
import 'package:smart_recu/widgets/info_row.dart';
import 'package:smart_recu/widgets/primary_button.dart';
import 'package:smart_recu/widgets/responsive_body.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final TextEditingController _name = TextEditingController();
  User? _user;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final User? user = await context.read<AuthService>().currentUser();
    if (!mounted) {
      return;
    }
    setState(() => _user = user);
    _name.text = user?.name ?? '';
  }

  Future<void> _save() async {
    final AuthService auth = context.read<AuthService>();
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    try {
      final User updated = await auth.updateName(_name.text);
      if (mounted) {
        setState(() => _user = updated);
      }
      messenger.showSnackBar(const SnackBar(content: Text('Profile saved')));
    } on AppException catch (error) {
      messenger.showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

  Future<void> _leave({required bool deleteAccount}) async {
    final AuthService auth = context.read<AuthService>();
    final NavigatorState navigator = Navigator.of(context);
    final bool ok = await confirmDialog(
      context,
      title: deleteAccount ? 'Delete account?' : 'Log out?',
      message: deleteAccount
          ? 'Your account will be removed from this device.'
          : 'You will need to sign in again.',
      confirmLabel: deleteAccount ? 'Delete' : 'Log out',
    );
    if (!ok) {
      return;
    }
    if (deleteAccount) {
      await auth.deleteAccount();
    } else {
      await auth.logout();
    }
    navigator.pushNamedAndRemoveUntil(
      Routes.login,
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ResponsiveBody(
        child: Column(
          children: <Widget>[
            const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48)),
            const SizedBox(height: 16),
            InfoRow(
              icon: Icons.email_outlined,
              label: 'Email',
              value: _user?.email ?? '-',
            ),
            const SizedBox(height: 8),
            AppTextField(
              label: 'Name',
              icon: Icons.person_outline,
              controller: _name,
              validator: Validators.name,
            ),
            PrimaryButton(label: 'Save changes', onPressed: _save),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => _leave(deleteAccount: false),
              child: const Text('Log out'),
            ),
            TextButton(
              onPressed: () => _leave(deleteAccount: true),
              child: const Text('Delete account'),
            ),
          ],
        ),
      ),
    );
  }
}
