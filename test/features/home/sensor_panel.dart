import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smart_recu/data/connectivity/connectivity_service.dart';
import 'package:smart_recu/data/models/sensor_reading.dart';
import 'package:smart_recu/data/sensors/sensor_service.dart';
import 'package:smart_recu/widgets/offline_banner.dart';
import 'package:smart_recu/widgets/stat_grid.dart';
import 'package:smart_recu/widgets/stat_tile.dart';

/// Live sensor values from MQTT plus the state of the internet connection.
class SensorPanel extends StatefulWidget {
  const SensorPanel({super.key});

  @override
  State<SensorPanel> createState() => _SensorPanelState();
}

class _SensorPanelState extends State<SensorPanel> {
  late final SensorService _sensors = context.read<SensorService>();
  late final ConnectivityService _network = context.read<ConnectivityService>();
  Map<String, double> _values = const <String, double>{};
  bool _online = true;
  bool _connected = false;
  StreamSubscription<SensorReading>? _readings;
  StreamSubscription<bool>? _changes;

  @override
  void initState() {
    super.initState();
    _readings = _sensors.readings.listen(_onReading);
    _changes = _network.onlineChanges.listen(_onNetwork);
    _start();
  }

  @override
  void dispose() {
    _readings?.cancel();
    _changes?.cancel();
    super.dispose();
  }

  Future<void> _start() async {
    final bool online = await _network.isOnline();
    if (!mounted) {
      return;
    }
    setState(() => _online = online);
    if (online) {
      await _connect();
    }
  }

  Future<void> _connect() async {
    final bool ok = await _sensors.connect();
    if (mounted) {
      setState(() => _connected = ok);
    }
  }

  void _onReading(SensorReading reading) {
    if (mounted) {
      setState(() {
        _values = <String, double>{..._values, reading.metric: reading.value};
      });
    }
  }

  void _onNetwork(bool online) {
    if (!mounted) {
      return;
    }
    setState(() {
      _online = online;
      _connected = _connected && online;
    });
    if (online) {
      _connect();
      return;
    }
    _sensors.disconnect();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Internet connection lost')),
    );
  }

  String _format(String metric, String unit) {
    final double? value = _values[metric];
    return value == null ? '--' : '${value.toStringAsFixed(1)} $unit';
  }

  String get _status {
    if (!_online) {
      return 'Offline - showing the last known values';
    }
    return _connected
        ? 'Live data from sensors (MQTT)'
        : 'Connecting to sensors...';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (!_online) const OfflineBanner(),
        Row(
          children: <Widget>[
            Icon(_connected ? Icons.sensors : Icons.sensors_off, size: 18),
            const SizedBox(width: 6),
            Flexible(child: Text(_status)),
          ],
        ),
        const SizedBox(height: 8),
        StatGrid(
          tiles: <StatTile>[
            StatTile(
              icon: Icons.thermostat,
              label: 'Indoor',
              value: _format('indoor_temp', '°C'),
            ),
            StatTile(
              icon: Icons.cloud,
              label: 'Outdoor',
              value: _format('outdoor_temp', '°C'),
            ),
            StatTile(
              icon: Icons.water_drop,
              label: 'Humidity',
              value: _format('humidity', '%'),
            ),
            StatTile(
              icon: Icons.co2,
              label: 'CO2',
              value: _format('co2', 'ppm'),
            ),
          ],
        ),
      ],
    );
  }
}
