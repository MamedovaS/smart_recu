import 'package:material_ui/material_ui.dart';
import 'package:smart_recu/core/speed_mode.dart';

class SpeedCard extends StatelessWidget {
  const SpeedCard({required this.speed, super.key});

  final int speed;

  IconData get _icon {
    if (speed == 0) {
      return Icons.power_settings_new;
    }
    if (speed <= 30) {
      return Icons.eco;
    }
    return speed <= 70 ? Icons.air : Icons.wind_power;
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: <Widget>[
            Icon(_icon, size: 48 + speed * 0.4),
            const SizedBox(height: 8),
            Text('$speed%', style: theme.textTheme.displayMedium),
            Text('Mode: ${speedMode(speed)}'),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: speed / 100,
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
            ),
          ],
        ),
      ),
    );
  }
}
