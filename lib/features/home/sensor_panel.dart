import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/state/sensors/sensor_cubit.dart';
import 'package:smart_recu/state/sensors/sensor_state.dart';
import 'package:smart_recu/widgets/offline_banner.dart';
import 'package:smart_recu/widgets/stat_grid.dart';
import 'package:smart_recu/widgets/stat_tile.dart';

class SensorPanel extends StatelessWidget {
  const SensorPanel({super.key});

  String _status(SensorState state) {
    if (!state.online) {
      return 'Offline - showing the last known values';
    }
    return state.connected
        ? 'Live data from sensors (MQTT)'
        : 'Connecting to sensors...';
  }

  String _format(SensorState state, String metric, String unit) {
    final double? value = state.values[metric];
    return value == null ? '--' : '${value.toStringAsFixed(1)} $unit';
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SensorCubit, SensorState>(
      listenWhen: (SensorState a, SensorState b) => a.online && !b.online,
      listener: (BuildContext context, SensorState state) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Internet connection lost')),
        );
      },
      builder: (BuildContext context, SensorState state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            if (!state.online) const OfflineBanner(),
            Row(
              children: <Widget>[
                Icon(state.connected ? Icons.sensors : Icons.sensors_off),
                const SizedBox(width: 6),
                Flexible(child: Text(_status(state))),
              ],
            ),
            const SizedBox(height: 8),
            StatGrid(
              tiles: <StatTile>[
                StatTile(
                  icon: Icons.thermostat,
                  label: 'Indoor',
                  value: _format(state, 'indoor_temp', '°C'),
                ),
                StatTile(
                  icon: Icons.cloud,
                  label: 'Outdoor',
                  value: _format(state, 'outdoor_temp', '°C'),
                ),
                StatTile(
                  icon: Icons.water_drop,
                  label: 'Humidity',
                  value: _format(state, 'humidity', '%'),
                ),
                StatTile(
                  icon: Icons.co2,
                  label: 'CO2',
                  value: _format(state, 'co2', 'ppm'),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
