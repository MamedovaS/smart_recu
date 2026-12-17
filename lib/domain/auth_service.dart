import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/core/validators.dart';
import 'package:smart_recu/data/models/user.dart';
import 'package:smart_recu/data/repositories/auth_repository.dart';

/// Business rules for accounts: validates input before it reaches storage.
class AuthService {
  const AuthService(this._repository);

  final AuthRepository _repository;

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _check(
      Validators.name(name) ??
          Validators.email(email) ??
          Validators.password(password),
    );
    await _repository.register(
      name: name.trim(),
      email: email.trim(),
      password: password,
    );
  }

  Future<User> login({required String email, required String password}) async {
    _check(
      Validators.email(email) ??
          Validators.notEmpty(password, 'Enter your password'),
    );
    return _repository.login(email: email.trim(), password: password);
  }

  Future<User?> currentUser() => _repository.currentUser();

  Future<User> updateName(String name) async {
    _check(Validators.name(name));
    return _repository.updateName(name.trim());
  }

  Future<void> logout() => _repository.logout();

  Future<void> deleteAccount() => _repository.deleteAccount();

  void _check(String? error) {
    if (error != null) {
      throw ValidationException(error);
    }
  }
}
