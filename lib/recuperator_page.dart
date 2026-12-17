import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Main screen of the recuperator control app.
///
/// Lab 1: an interactive input field that affects the UI.
/// - a number (e.g. `20` or `-10`) is added to the current fan speed;
/// - `Avada Kedavra` switches the recuperator off (speed = 0);
/// - anything else shows a validation error.
class RecuperatorPage extends StatefulWidget {
  const RecuperatorPage({super.key});

  @override
  State<RecuperatorPage> createState() => _RecuperatorPageState();
}

class _RecuperatorPageState extends State<RecuperatorPage> {
  static const int _maxSpeed = 100;
  static const String _resetCommand = 'avada kedavra';

  final TextEditingController _controller = TextEditingController();
  final List<String> _history = <String>[];

  int _speed = 30;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _mode {
    if (_speed == 0) {
      return 'Off';
    }
    if (_speed <= 30) {
      return 'Eco';
    }
    if (_speed <= 70) {
      return 'Normal';
    }
    return 'Boost';
  }

  IconData get _modeIcon {
    switch (_mode) {
      case 'Off':
        return Icons.power_settings_new;
      case 'Eco':
        return Icons.eco;
      case 'Normal':
        return Icons.air;
      default:
        return Icons.wind_power;
    }
  }

  void _applyCommand() {
    final String raw = _controller.text.trim();

    if (raw.isEmpty) {
      setState(() => _error = 'Enter a number or a command');
      return;
    }

    if (raw.toLowerCase() == _resetCommand) {
      setState(() {
        _speed = 0;
        _error = null;
        _addHistory('Avada Kedavra -> recuperator off');
      });
      _controller.clear();
      return;
    }

    final int? delta = int.tryParse(raw);
    if (delta == null) {
      setState(() => _error = 'Not a number. Try 15, -10 or Avada Kedavra');
      return;
    }

    setState(() {
      _speed = math.max(0, math.min(_maxSpeed, _speed + delta));
      _error = null;
      _addHistory('${delta >= 0 ? '+' : ''}$delta -> speed $_speed%');
    });
    _controller.clear();
  }

  void _addHistory(String entry) {
    _history.insert(0, entry);
    if (_history.length > 5) {
      _history.removeLast();
    }
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Recu'),
        backgroundColor: colors.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Card(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: <Widget>[
                  Icon(_modeIcon, size: 48 + _speed * 0.4),
                  const SizedBox(height: 8),
                  Text('$_speed%', style: text.displayMedium),
                  Text('Mode: $_mode', style: text.titleMedium),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: _speed / _maxSpeed,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              labelText: 'Command',
              hintText: 'e.g. 15, -10 or Avada Kedavra',
              errorText: _error,
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (_) => _applyCommand(),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _applyCommand,
            child: const Text('Apply'),
          ),
          const SizedBox(height: 24),
          Text('Recent commands', style: text.titleMedium),
          const SizedBox(height: 8),
          if (_history.isEmpty)
            const Text('No commands yet')
          else
            ..._history.map(
              (String entry) => ListTile(
                dense: true,
                leading: const Icon(Icons.history),
                title: Text(entry),
              ),
            ),
        ],
      ),
    );
  }
}
