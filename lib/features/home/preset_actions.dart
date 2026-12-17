import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/data/models/preset.dart';
import 'package:smart_recu/features/home/preset_dialog.dart';
import 'package:smart_recu/state/presets/presets_cubit.dart';
import 'package:smart_recu/widgets/confirm_dialog.dart';

/// Opens the dialog and forwards the result to the cubit.
Future<void> editPreset(BuildContext context, [Preset? preset]) async {
  final PresetsCubit cubit = context.read<PresetsCubit>();
  final Preset? result = await showPresetDialog(context, preset);
  if (result == null) {
    return;
  }
  if (preset == null) {
    await cubit.add(result.name, result.speed);
  } else {
    await cubit.update(result);
  }
}

Future<void> deletePreset(BuildContext context, Preset preset) async {
  final PresetsCubit cubit = context.read<PresetsCubit>();
  final bool ok = await confirmDialog(
    context,
    title: 'Delete preset?',
    message: 'Preset "${preset.name}" will be removed.',
    confirmLabel: 'Delete',
  );
  if (ok) {
    await cubit.delete(preset.id);
  }
}
