import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/data/api/api_client.dart';
import 'package:smart_recu/data/api/session_store.dart';
import 'package:smart_recu/data/models/user.dart';
import 'package:smart_recu/data/repositories/auth_repository.dart';

/// Same contract as `LocalAuthRepository`, but the server owns the accounts.
/// The token and the last known user are also kept on the device.
class ApiAuthRepository implements AuthRepository {
  ApiAuthRepository(this._api, this._session);

  final ApiClient _api;
  final SessionStore _session;

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await _api.post('/auth/register', <String, dynamic>{
      'name': name,
      'email': email,
      'password': password,
    });
  }

  @override
  Future<User> login({required String email, required String password}) async {
    final Map<String, dynamic> data =
        await _api.post('/auth/login', <String, dynamic>{
      'email': email,
      'password': password,
    }) as Map<String, dynamic>;
    final User user = User.fromJson(data['user'] as Map<String, dynamic>);
    await _session.save(data['token'] as String, user);
    return user;
  }

  @override
  Future<User?> currentUser() async {
    if (_session.token == null) {
      return null;
    }
    try {
      final Map<String, dynamic> data =
          await _api.get('/me') as Map<String, dynamic>;
      final User user = User.fromJson(data);
      await _session.saveUser(user);
      return user;
    } on NetworkException {
      return _session.user;
    } on ApiException catch (error) {
      if (error.statusCode != 401) {
        rethrow;
      }
      await _session.clear();
      return null;
    }
  }

  @override
  Future<User> updateName(String name) async {
    final Map<String, dynamic> data = await _api
        .put('/me', <String, dynamic>{'name': name}) as Map<String, dynamic>;
    final User user = User.fromJson(data);
    await _session.saveUser(user);
    return user;
  }

  @override
  Future<void> logout() => _session.clear();

  @override
  Future<void> deleteAccount() async {
    await _api.delete('/me');
    await _session.clear();
  }
}
