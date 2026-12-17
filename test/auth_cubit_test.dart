import 'package:flutter_test/flutter_test.dart';
import 'package:smart_recu/data/repositories/local_auth_repository.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/state/auth/auth_cubit.dart';
import 'package:smart_recu/state/auth/auth_state.dart';

import 'helpers.dart';

Future<AuthCubit> cubitWithUser({bool online = true}) async {
  final LocalAuthRepository repo = LocalAuthRepository(await freshPrefs());
  await repo.register(
    name: 'Olena',
    email: 'olena@mail.com',
    password: 'secret1',
  );
  return AuthCubit(AuthService(repo), FakeConnectivity(online: online));
}

void main() {
  test('login success authenticates the user', () async {
    final AuthCubit cubit = await cubitWithUser();
    final Future<void> check = expectLater(
      cubit.stream,
      emitsInOrder(<Matcher>[
        isA<AuthState>().having((AuthState s) => s.busy, 'busy', true),
        isA<AuthState>().having(
          (AuthState s) => s.status,
          'status',
          AuthStatus.authenticated,
        ),
      ]),
    );

    await cubit.login('olena@mail.com', 'secret1');
    await check;
    expect(cubit.state.user?.name, 'Olena');
    await cubit.close();
  });

  test('wrong password emits a message', () async {
    final AuthCubit cubit = await cubitWithUser();

    await cubit.login('olena@mail.com', 'wrong1');

    expect(cubit.state.message, 'Wrong email or password');
    expect(cubit.state.status, isNot(AuthStatus.authenticated));
    await cubit.close();
  });

  test('login without internet is rejected', () async {
    final AuthCubit cubit = await cubitWithUser(online: false);

    await cubit.login('olena@mail.com', 'secret1');

    expect(cubit.state.message, contains('No internet connection'));
    await cubit.close();
  });
}
