import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/core/validators.dart';
import 'package:smart_recu/state/auth/auth_cubit.dart';
import 'package:smart_recu/state/auth/auth_state.dart';
import 'package:smart_recu/widgets/app_text_field.dart';
import 'package:smart_recu/widgets/auth_header.dart';
import 'package:smart_recu/widgets/primary_button.dart';
import 'package:smart_recu/widgets/responsive_body.dart';

/// Stateful only because it owns the text controllers.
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

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().register(
            _name.text,
            _email.text,
            _password.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listenWhen: (AuthState before, AuthState now) => now.registered,
      listener: (BuildContext context, AuthState state) =>
          Navigator.of(context).pop(),
      child: Scaffold(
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
                  BlocBuilder<AuthCubit, AuthState>(
                    buildWhen: (AuthState a, AuthState b) => a.busy != b.busy,
                    builder: (BuildContext context, AuthState state) {
                      return PrimaryButton(
                        label: 'Create account',
                        loading: state.busy,
                        onPressed: _submit,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
