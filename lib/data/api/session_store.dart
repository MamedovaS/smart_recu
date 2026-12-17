import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_recu/data/models/preset.dart';
import 'package:smart_recu/data/models/user.dart';

/// Keeps the auth token and a copy of server data on the device,
/// so the app can show them when there is no internet.
class SessionStore {
  SessionStore(this._prefs);

  static const String _tokenKey = 'token';
  static const String _userKey = 'cached_user';
  static const String _presetsKey = 'cached_presets';

  final SharedPreferences _prefs;

  String? get token => _prefs.getString(_tokenKey);

  User? get user {
    final String? raw = _prefs.getString(_userKey);
    return raw == null
        ? null
        : User.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  List<Preset>? get cachedPresets {
    final String? raw = _prefs.getString(_presetsKey);
    if (raw == null) {
      return null;
    }
    return (jsonDecode(raw) as List<dynamic>)
        .map((dynamic e) => Preset.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(String token, User user) async {
    await _prefs.setString(_tokenKey, token);
    await saveUser(user);
  }

  Future<void> saveUser(User user) {
    return _prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  Future<void> cachePresets(List<Preset> presets) {
    final String raw = jsonEncode(
      presets.map((Preset p) => p.toJson()).toList(),
    );
    return _prefs.setString(_presetsKey, raw);
  }

  Future<void> clear() async {
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_userKey);
    await _prefs.remove(_presetsKey);
  }
}
