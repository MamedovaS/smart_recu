import 'package:material_ui/material_ui.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/widgets/info_row.dart';
import 'package:smart_recu/widgets/primary_button.dart';
import 'package:smart_recu/widgets/responsive_body.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ResponsiveBody(
        child: Column(
          children: <Widget>[
            const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48)),
            const SizedBox(height: 16),
            Text('Student', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            const InfoRow(
              icon: Icons.email_outlined,
              label: 'Email',
              value: 'student@lpnu.ua',
            ),
            const InfoRow(
              icon: Icons.home_outlined,
              label: 'Device',
              value: 'Recuperator, living room',
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Log out',
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.login,
                (Route<dynamic> route) => false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
