import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/core/validators.dart';
import 'package:smart_recu/state/auth/auth_cubit.dart';
import 'package:smart_recu/state/auth/auth_state.dart';
import 'package:smart_recu/widgets/app_text_field.dart';
import 'package:smart_recu/widgets/auth_header.dart';
import 'package:smart_recu/widgets/primary_button.dart';
import 'package:smart_recu/widgets/responsive_body.dart';

/// Stateful only because it owns the text controllers.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().login(_email.text, _password.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ResponsiveBody(
          child: Form(
            key: _formKey,
            child: Column(
              children: <Widget>[
                const SizedBox(height: 24),
                const AuthHeader(
                  title: 'Smart Recu',
                  subtitle: 'Control your recuperator from anywhere',
                ),
                const SizedBox(height: 32),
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
                  validator: (String? v) =>
                      Validators.notEmpty(v, 'Enter your password'),
                ),
                BlocBuilder<AuthCubit, AuthState>(
                  buildWhen: (AuthState a, AuthState b) => a.busy != b.busy,
                  builder: (BuildContext context, AuthState state) {
                    return PrimaryButton(
                      label: 'Sign in',
                      loading: state.busy,
                      onPressed: _submit,
                    );
                  },
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, Routes.register),
                  child: const Text('No account? Register'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
