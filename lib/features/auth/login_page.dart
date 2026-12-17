import 'package:material_ui/material_ui.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/widgets/app_text_field.dart';
import 'package:smart_recu/widgets/auth_header.dart';
import 'package:smart_recu/widgets/primary_button.dart';
import 'package:smart_recu/widgets/responsive_body.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ResponsiveBody(
          child: Column(
            children: <Widget>[
              const SizedBox(height: 24),
              const AuthHeader(
                title: 'Smart Recu',
                subtitle: 'Control your recuperator from anywhere',
              ),
              const SizedBox(height: 32),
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
              PrimaryButton(
                label: 'Sign in',
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, Routes.home),
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, Routes.register),
                child: const Text('No account? Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
