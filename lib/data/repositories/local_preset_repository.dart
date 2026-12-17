import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_recu/data/models/preset.dart';
import 'package:smart_recu/data/repositories/preset_repository.dart';

class LocalPresetRepository implements PresetRepository {
  LocalPresetRepository(this._prefs);

  static const String _key = 'presets';
  static const List<Preset> _defaults = <Preset>[
    Preset(id: 'eco', name: 'Eco', speed: 25),
    Preset(id: 'normal', name: 'Normal', speed: 50),
    Preset(id: 'boost', name: 'Boost', speed: 80),
  ];

  final SharedPreferences _prefs;

  @override
  Future<List<Preset>> getAll() async {
    final String? raw = _prefs.getString(_key);
    if (raw == null) {
      final List<Preset> defaults = List<Preset>.of(_defaults);
      await _save(defaults);
      return defaults;
    }
    return (jsonDecode(raw) as List<dynamic>)
        .map((dynamic e) => Preset.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _save(List<Preset> presets) {
    final String raw = jsonEncode(
      presets.map((Preset p) => p.toJson()).toList(),
    );
    return _prefs.setString(_key, raw);
  }

  @override
  Future<void> add(Preset preset) async {
    await _save(<Preset>[...await getAll(), preset]);
  }

  @override
  Future<void> update(Preset preset) async {
    final List<Preset> all = await getAll();
    await _save(
      all.map((Preset p) => p.id == preset.id ? preset : p).toList(),
    );
  }

  @override
  Future<void> delete(String id) async {
    final List<Preset> all = await getAll();
    await _save(all.where((Preset p) => p.id != id).toList());
  }
}
