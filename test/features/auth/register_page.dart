import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/core/validators.dart';
import 'package:smart_recu/data/connectivity/connectivity_service.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/widgets/app_text_field.dart';
import 'package:smart_recu/widgets/auth_header.dart';
import 'package:smart_recu/widgets/primary_button.dart';
import 'package:smart_recu/widgets/responsive_body.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final AuthService auth = context.read<AuthService>();
    final ConnectivityService network = context.read<ConnectivityService>();
    final NavigatorState navigator = Navigator.of(context);
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    setState(() => _loading = true);
    try {
      if (!await network.isOnline()) {
        throw const NetworkException(
          'No internet connection. Connect to the network and try again.',
        );
      }
      await auth.register(
        name: _name.text,
        email: _email.text,
        password: _password.text,
      );
      messenger.showSnackBar(
        const SnackBar(content: Text('Account created. Please sign in.')),
      );
      navigator.pushReplacementNamed(Routes.login);
    } on AppException catch (error) {
      messenger.showSnackBar(SnackBar(content: Text(error.message)));
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: ResponsiveBody(
          child: Form(
            key: _formKey,
            child: Column(
              children: <Widget>[
                const AuthHeader(
                  title: 'Join Smart Recu',
                  subtitle: 'Create an account to manage your devices',
                ),
                const SizedBox(height: 24),
                AppTextField(
                  label: 'Name',
                  icon: Icons.person_outline,
                  controller: _name,
                  validator: Validators.name,
                ),
                AppTextField(
                  label: 'Email',
                  icon: Icons.email_outlined,
                  controller: _email,
                  validator: Validators.email,
                  keyboardType: TextInputType.emailAddress,
                ),
                AppTextField(
                  label: 'Password',
                  icon: Icons.lock_outline,
                  controller: _password,
                  obscureText: true,
                  validator: Validators.password,
                ),
                AppTextField(
                  label: 'Confirm password',
                  icon: Icons.lock_reset,
                  controller: _confirm,
                  obscureText: true,
                  validator: Validators.matches(() => _password.text),
                ),
                PrimaryButton(
                  label: 'Create account',
                  loading: _loading,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
