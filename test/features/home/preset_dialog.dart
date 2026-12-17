import 'package:material_ui/material_ui.dart';
import 'package:smart_recu/data/models/preset.dart';

/// Opens the create / edit dialog. Returns `null` when it was cancelled.
Future<Preset?> showPresetDialog(BuildContext context, Preset? initial) {
  return showDialog<Preset>(
    context: context,
    builder: (BuildContext context) => _PresetDialog(initial: initial),
  );
}

class _PresetDialog extends StatefulWidget {
  const _PresetDialog({this.initial});

  final Preset? initial;

  @override
  State<_PresetDialog> createState() => _PresetDialogState();
}

class _PresetDialogState extends State<_PresetDialog> {
  late final TextEditingController _name =
      TextEditingController(text: widget.initial?.name ?? '');
  late double _speed = (widget.initial?.speed ?? 50).toDouble();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() {
    Navigator.pop(
      context,
      Preset(
        id: widget.initial?.id ?? '',
        name: _name.text.trim(),
        speed: _speed.round(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initial == null ? 'New preset' : 'Edit preset'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          TextField(
            controller: _name,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Name'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          Text('Speed ${_speed.round()}%'),
          Slider(
            value: _speed,
            max: 100,
            divisions: 20,
            onChanged: (double value) => setState(() => _speed = value),
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _name.text.trim().isEmpty ? null : _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
