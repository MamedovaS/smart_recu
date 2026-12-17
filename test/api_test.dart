import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/data/api/api_client.dart';
import 'package:smart_recu/data/api/session_store.dart';
import 'package:smart_recu/data/models/preset.dart';
import 'package:smart_recu/data/models/user.dart';
import 'package:smart_recu/data/repositories/api_auth_repository.dart';
import 'package:smart_recu/data/repositories/api_preset_repository.dart';

import 'helpers.dart';

ApiClient clientWith(SessionStore session, MockClientHandler handler) {
  return ApiClient(
    baseUrl: 'http://test',
    session: session,
    client: MockClient(handler),
  );
}

Future<http.Response> offline(http.Request request) {
  throw http.ClientException('no connection');
}

void main() {
  test('login stores token and user', () async {
    final SessionStore session = SessionStore(await freshPrefs());
    final ApiClient api = clientWith(session, (http.Request request) async {
      expect(request.url.path, '/auth/login');
      return http.Response(
        jsonEncode(<String, dynamic>{
          'token': 'abc',
          'user': <String, dynamic>{'name': 'Olena', 'email': 'o@mail.com'},
        }),
        200,
      );
    });

    final User user = await ApiAuthRepository(api, session)
        .login(email: 'o@mail.com', password: 'secret1');

    expect(user.name, 'Olena');
    expect(session.token, 'abc');
    expect(session.user?.email, 'o@mail.com');
  });

  test('server error becomes ApiException with its message', () async {
    final SessionStore session = SessionStore(await freshPrefs());
    final ApiClient api = clientWith(
      session,
      (http.Request request) async =>
          http.Response('{"error":"Wrong email or password"}', 401),
    );

    expect(
      ApiAuthRepository(api, session).login(email: 'a@b.com', password: 'x'),
      throwsA(isA<ApiException>()),
    );
  });

  test('offline: cached user and presets are returned', () async {
    final SessionStore session = SessionStore(await freshPrefs());
    await session.save('abc', const User(name: 'Olena', email: 'o@mail.com'));
    await session.cachePresets(const <Preset>[
      Preset(id: '1', name: 'Eco', speed: 25),
    ]);
    final ApiClient api = clientWith(session, offline);

    final User? user = await ApiAuthRepository(api, session).currentUser();
    final List<Preset> presets =
        await ApiPresetRepository(api, session).getAll();

    expect(user?.name, 'Olena');
    expect(presets.single.name, 'Eco');
  });
}
