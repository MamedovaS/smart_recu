import 'package:material_ui/material_ui.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/features/home/preset_tile.dart';
import 'package:smart_recu/widgets/responsive_body.dart';
import 'package:smart_recu/widgets/speed_card.dart';
import 'package:smart_recu/widgets/stat_grid.dart';
import 'package:smart_recu/widgets/stat_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Recu'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Profile',
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.pushNamed(context, Routes.profile),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SpeedCard(speed: 30),
            const SizedBox(height: 16),
            const StatGrid(
              tiles: <StatTile>[
                StatTile(
                  icon: Icons.thermostat,
                  label: 'Indoor',
                  value: '22 °C',
                ),
                StatTile(icon: Icons.cloud, label: 'Outdoor', value: '5 °C'),
                StatTile(
                    icon: Icons.filter_alt, label: 'Filter', value: '82 %'),
                StatTile(icon: Icons.bolt, label: 'Power', value: '45 W'),
              ],
            ),
            const SizedBox(height: 24),
            Text('Presets', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            const PresetTile(name: 'Eco', speed: 25),
            const PresetTile(name: 'Normal', speed: 50),
            const PresetTile(name: 'Boost', speed: 80),
          ],
        ),
      ),
    );
  }
}
