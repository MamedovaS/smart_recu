import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/data/models/user.dart';
import 'package:smart_recu/data/repositories/auth_repository.dart';

typedef _Records = Map<String, Map<String, dynamic>>;

class LocalAuthRepository implements AuthRepository {
  LocalAuthRepository(this._prefs);

  static const String _usersKey = 'users';
  static const String _sessionKey = 'session_email';

  final SharedPreferences _prefs;

  _Records _readUsers() {
    final String? raw = _prefs.getString(_usersKey);
    if (raw == null) {
      return <String, Map<String, dynamic>>{};
    }
    final Map<String, dynamic> decoded =
        jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map(
      (String key, dynamic value) => MapEntry<String, Map<String, dynamic>>(
        key,
        value as Map<String, dynamic>,
      ),
    );
  }

  Future<void> _writeUsers(_Records users) =>
      _prefs.setString(_usersKey, jsonEncode(users));

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final _Records users = _readUsers();
    final String key = email.toLowerCase();
    if (users.containsKey(key)) {
      throw const AuthException('An account with this email already exists');
    }
    users[key] = <String, dynamic>{
      'name': name,
      'email': key,
      'password': password,
    };
    await _writeUsers(users);
  }

  @override
  Future<User> login({required String email, required String password}) async {
    final Map<String, dynamic>? record = _readUsers()[email.toLowerCase()];
    if (record == null || record['password'] != password) {
      throw const AuthException('Wrong email or password');
    }
    await _prefs.setString(_sessionKey, record['email'] as String);
    return User.fromJson(record);
  }

  @override
  Future<User?> currentUser() async {
    final String? email = _prefs.getString(_sessionKey);
    if (email == null) {
      return null;
    }
    final Map<String, dynamic>? record = _readUsers()[email];
    return record == null ? null : User.fromJson(record);
  }

  @override
  Future<User> updateName(String name) async {
    final String? email = _prefs.getString(_sessionKey);
    final _Records users = _readUsers();
    final Map<String, dynamic>? record = email == null ? null : users[email];
    if (record == null) {
      throw const AuthException('You are not signed in');
    }
    record['name'] = name;
    await _writeUsers(users);
    return User.fromJson(record);
  }

  @override
  Future<void> logout() async {
    await _prefs.remove(_sessionKey);
  }

  @override
  Future<void> deleteAccount() async {
    final String? email = _prefs.getString(_sessionKey);
    final _Records users = _readUsers()..remove(email);
    await _writeUsers(users);
    await _prefs.remove(_sessionKey);
  }
}
