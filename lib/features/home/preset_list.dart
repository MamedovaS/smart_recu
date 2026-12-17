import 'package:material_ui/material_ui.dart';
import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/data/models/preset.dart';
import 'package:smart_recu/features/home/preset_tile.dart';

/// Renders presets loaded from the API with a [FutureBuilder].
class PresetList extends StatelessWidget {
  const PresetList({
    required this.future,
    required this.onSelect,
    required this.onEdit,
    required this.onDelete,
    required this.onRetry,
    super.key,
  });

  final Future<List<Preset>> future;
  final ValueChanged<Preset> onSelect;
  final ValueChanged<Preset> onEdit;
  final ValueChanged<Preset> onDelete;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Preset>>(
      future: future,
      builder: (BuildContext context, AsyncSnapshot<List<Preset>> snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          final Object? error = snapshot.error;
          return ListTile(
            leading: const Icon(Icons.error_outline),
            title: Text(error is AppException ? error.message : 'Load failed'),
            trailing:
                TextButton(onPressed: onRetry, child: const Text('Retry')),
          );
        }
        return Column(
          children: <Widget>[
            for (final Preset preset in snapshot.data ?? const <Preset>[])
              PresetTile(
                name: preset.name,
                speed: preset.speed,
                onTap: () => onSelect(preset),
                onEdit: () => onEdit(preset),
                onDelete: () => onDelete(preset),
              ),
          ],
        );
      },
    );
  }
}
