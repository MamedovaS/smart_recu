import 'package:material_ui/material_ui.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/widgets/app_text_field.dart';
import 'package:smart_recu/widgets/auth_header.dart';
import 'package:smart_recu/widgets/primary_button.dart';
import 'package:smart_recu/widgets/responsive_body.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: ResponsiveBody(
          child: Column(
            children: <Widget>[
              const AuthHeader(
                title: 'Join Smart Recu',
                subtitle: 'Create an account to manage your devices',
              ),
              const SizedBox(height: 24),
              const AppTextField(label: 'Name', icon: Icons.person_outline),
              const AppTextField(
                label: 'Email',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const AppTextField(
                label: 'Password',
                icon: Icons.lock_outline,
                obscureText: true,
              ),
              const AppTextField(
                label: 'Confirm password',
                icon: Icons.lock_reset,
                obscureText: true,
              ),
              PrimaryButton(
                label: 'Create account',
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, Routes.login),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
