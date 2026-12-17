import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/widgets/confirm_dialog.dart';

/// Asks for confirmation, then ends the session and opens the login page.
Future<void> confirmAndLogout(BuildContext context) async {
  final AuthService auth = context.read<AuthService>();
  final NavigatorState navigator = Navigator.of(context);
  final bool ok = await confirmDialog(
    context,
    title: 'Log out?',
    message: 'You will need to sign in again.',
    confirmLabel: 'Log out',
  );
  if (!ok) {
    return;
  }
  await auth.logout();
  navigator.pushNamedAndRemoveUntil(
    Routes.login,
    (Route<dynamic> route) => false,
  );
}
