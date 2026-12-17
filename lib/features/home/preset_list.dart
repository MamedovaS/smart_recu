import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/data/models/preset.dart';
import 'package:smart_recu/features/home/preset_actions.dart';
import 'package:smart_recu/features/home/preset_tile.dart';
import 'package:smart_recu/state/presets/presets_cubit.dart';
import 'package:smart_recu/state/presets/presets_state.dart';

class PresetList extends StatelessWidget {
  const PresetList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PresetsCubit, PresetsState>(
      buildWhen: (PresetsState a, PresetsState b) =>
          a.status != b.status || a.presets != b.presets,
      builder: (BuildContext context, PresetsState state) {
        if (state.status == PresetsStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == PresetsStatus.failure) {
          return ListTile(
            leading: const Icon(Icons.error_outline),
            title: const Text('Could not load presets'),
            trailing: TextButton(
              onPressed: () => context.read<PresetsCubit>().load(),
              child: const Text('Retry'),
            ),
          );
        }
        return Column(
          children: <Widget>[
            for (final Preset preset in state.presets)
              PresetTile(
                name: preset.name,
                speed: preset.speed,
                onTap: () => context.read<PresetsCubit>().select(preset.speed),
                onEdit: () => editPreset(context, preset),
                onDelete: () => deletePreset(context, preset),
              ),
          ],
        );
      },
    );
  }
}
