import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/data/models/user.dart';
import 'package:smart_recu/domain/auth_service.dart';

/// Decides where to go on start: a saved session means automatic sign in.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _route();
  }

  Future<void> _route() async {
    final AuthService auth = context.read<AuthService>();
    final NavigatorState navigator = Navigator.of(context);
    final User? user = await auth.currentUser();
    navigator.pushReplacementNamed(user == null ? Routes.login : Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
