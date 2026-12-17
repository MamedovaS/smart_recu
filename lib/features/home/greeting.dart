import 'package:material_ui/material_ui.dart';
import 'package:smart_recu/data/models/user.dart';

class Greeting extends StatelessWidget {
  const Greeting({required this.user, super.key});

  final Future<User?> user;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<User?>(
      future: user,
      builder: (BuildContext context, AsyncSnapshot<User?> snapshot) {
        final String? name = snapshot.data?.name;
        if (name == null) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            'Hello, $name',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        );
      },
    );
  }
}
