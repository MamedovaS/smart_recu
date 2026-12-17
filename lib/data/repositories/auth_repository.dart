import 'package:smart_recu/data/models/user.dart';

/// Contract for everything related to accounts. Lab 3 implements it with
/// local storage, later labs can swap in an API implementation.
abstract interface class AuthRepository {
  Future<void> register({
    required String name,
    required String email,
    required String password,
  });

  Future<User> login({required String email, required String password});

  Future<User?> currentUser();

  Future<User> updateName(String name);

  Future<void> logout();

  Future<void> deleteAccount();
}
