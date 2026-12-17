import 'package:smart_recu/data/models/preset.dart';

abstract interface class PresetRepository {
  Future<List<Preset>> getAll();

  Future<void> add(Preset preset);

  Future<void> update(Preset preset);

  Future<void> delete(String id);
}
