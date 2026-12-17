import 'package:material_ui/material_ui.dart';

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      child: const ListTile(
        leading: Icon(Icons.wifi_off),
        title: Text('No internet connection'),
        subtitle: Text('Live data is paused, saved data is shown'),
      ),
    );
  }
}
