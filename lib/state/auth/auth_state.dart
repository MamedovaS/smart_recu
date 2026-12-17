import 'package:smart_recu/data/models/user.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthState {
  const AuthState({
    this.status = AuthStatus.unknown,
    this.user,
    this.busy = false,
    this.message,
    this.registered = false,
  });

  final AuthStatus status;
  final User? user;
  final bool busy;

  /// One-shot text for a snack bar, `null` in every other state.
  final String? message;

  /// `true` for the single state that follows a successful registration.
  final bool registered;

  AuthState copyWith({
    User? user,
    bool? busy,
    String? message,
    bool registered = false,
  }) {
    return AuthState(
      status: status,
      user: user ?? this.user,
      busy: busy ?? this.busy,
      message: message,
      registered: registered,
    );
  }
}
