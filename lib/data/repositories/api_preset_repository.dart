import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/data/api/api_client.dart';
import 'package:smart_recu/data/api/session_store.dart';
import 'package:smart_recu/data/models/preset.dart';
import 'package:smart_recu/data/repositories/preset_repository.dart';

/// Presets live on the server. Every successful load is copied to the device
/// and returned when the server cannot be reached.
class ApiPresetRepository implements PresetRepository {
  ApiPresetRepository(this._api, this._session);

  final ApiClient _api;
  final SessionStore _session;

  @override
  Future<List<Preset>> getAll() async {
    try {
      final List<dynamic> data = await _api.get('/presets') as List<dynamic>;
      final List<Preset> presets = data
          .map((dynamic e) => Preset.fromJson(e as Map<String, dynamic>))
          .toList();
      await _session.cachePresets(presets);
      return presets;
    } on NetworkException {
      final List<Preset>? cached = _session.cachedPresets;
      if (cached == null) {
        rethrow;
      }
      return cached;
    }
  }

  @override
  Future<void> add(Preset preset) async {
    await _api.post('/presets', preset.toJson());
  }

  @override
  Future<void> update(Preset preset) async {
    await _api.put('/presets/${preset.id}', preset.toJson());
  }

  @override
  Future<void> delete(String id) async {
    await _api.delete('/presets/$id');
  }
}
