import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/data/connectivity/connectivity_service.dart';
import 'package:smart_recu/data/models/user.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/state/auth/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._auth, this._network) : super(const AuthState());

  static const AuthState _signedOut = AuthState(
    status: AuthStatus.unauthenticated,
  );

  final AuthService _auth;
  final ConnectivityService _network;

  /// Automatic sign in when a session was saved on the device.
  Future<void> restore() async {
    try {
      final User? user = await _auth.currentUser();
      emit(
        user == null
            ? _signedOut
            : AuthState(status: AuthStatus.authenticated, user: user),
      );
    } on AppException {
      emit(_signedOut);
    }
  }

  Future<void> login(String email, String password) {
    return _run(() async {
      await _requireOnline();
      final User user = await _auth.login(email: email, password: password);
      emit(AuthState(status: AuthStatus.authenticated, user: user));
    });
  }

  Future<void> register(String name, String email, String password) {
    return _run(() async {
      await _requireOnline();
      await _auth.register(name: name, email: email, password: password);
      emit(
        state.copyWith(
          busy: false,
          message: 'Account created. Please sign in.',
          registered: true,
        ),
      );
    });
  }

  Future<void> updateName(String name) {
    return _run(() async {
      final User user = await _auth.updateName(name);
      emit(state.copyWith(user: user, busy: false, message: 'Profile saved'));
    });
  }

  Future<void> logout() async {
    await _auth.logout();
    emit(_signedOut);
  }

  Future<void> deleteAccount() {
    return _run(() async {
      await _auth.deleteAccount();
      emit(_signedOut);
    });
  }

  Future<void> _requireOnline() async {
    if (!await _network.isOnline()) {
      throw const NetworkException(
        'No internet connection. Connect to the network and try again.',
      );
    }
  }

  Future<void> _run(Future<void> Function() action) async {
    emit(state.copyWith(busy: true));
    try {
      await action();
    } on AppException catch (error) {
      emit(state.copyWith(busy: false, message: error.message));
    }
  }
}
