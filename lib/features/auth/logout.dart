import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/state/auth/auth_cubit.dart';
import 'package:smart_recu/widgets/confirm_dialog.dart';

/// Asks for confirmation, closes pushed pages and ends the session.
Future<void> confirmAndLogout(BuildContext context) async {
  final AuthCubit cubit = context.read<AuthCubit>();
  final NavigatorState navigator = Navigator.of(context);
  final bool ok = await confirmDialog(
    context,
    title: 'Log out?',
    message: 'You will need to sign in again.',
    confirmLabel: 'Log out',
  );
  if (ok) {
    navigator.popUntil((Route<dynamic> route) => route.isFirst);
    await cubit.logout();
  }
}
