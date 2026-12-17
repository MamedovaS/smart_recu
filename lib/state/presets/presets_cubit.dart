import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/data/models/preset.dart';
import 'package:smart_recu/domain/preset_service.dart';
import 'package:smart_recu/state/presets/presets_state.dart';

class PresetsCubit extends Cubit<PresetsState> {
  PresetsCubit(this._service) : super(const PresetsState());

  final PresetService _service;

  Future<void> load() async {
    emit(state.copyWith(status: PresetsStatus.loading));
    try {
      final List<Preset> presets = await _service.all();
      emit(state.copyWith(status: PresetsStatus.ready, presets: presets));
    } on AppException catch (error) {
      emit(state.copyWith(
          status: PresetsStatus.failure, message: error.message));
    }
  }

  void select(int speed) => emit(state.copyWith(speed: speed));

  Future<void> add(String name, int speed) =>
      _change(() => _service.add(name, speed));

  Future<void> update(Preset preset) => _change(() => _service.update(preset));

  Future<void> delete(String id) => _change(() => _service.delete(id));

  Future<void> _change(Future<void> Function() action) async {
    try {
      await action();
    } on AppException catch (error) {
      emit(state.copyWith(message: error.message));
      return;
    }
    await load();
  }
}
