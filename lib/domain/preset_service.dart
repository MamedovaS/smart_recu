import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/data/models/preset.dart';
import 'package:smart_recu/data/repositories/preset_repository.dart';

class PresetService {
  const PresetService(this._repository);

  final PresetRepository _repository;

  Future<List<Preset>> all() => _repository.getAll();

  Future<void> add(String name, int speed) async {
    await _repository.add(
      Preset(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: _cleanName(name),
        speed: _cleanSpeed(speed),
      ),
    );
  }

  Future<void> update(Preset preset) async {
    await _repository.update(
      preset.copyWith(
        name: _cleanName(preset.name),
        speed: _cleanSpeed(preset.speed),
      ),
    );
  }

  Future<void> delete(String id) => _repository.delete(id);

  String _cleanName(String name) {
    final String clean = name.trim();
    if (clean.isEmpty) {
      throw const ValidationException('Preset name cannot be empty');
    }
    return clean;
  }

  int _cleanSpeed(int speed) => speed.clamp(0, 100).toInt();
}
