import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_recu/data/repositories/local_auth_repository.dart';

import 'helpers.dart';

Finder field(String label) => find.widgetWithText(TextFormField, label);

void main() {
  testWidgets('empty login form shows validation errors', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(buildApp(await freshPrefs()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sign in'));
    await tester.pump();

    expect(find.textContaining('Enter a valid email'), findsOneWidget);
  });

  testWidgets('login is blocked without internet', (
    WidgetTester tester,
  ) async {
    final SharedPreferences prefs = await freshPrefs();
    await LocalAuthRepository(prefs).register(
      name: 'Olena',
      email: 'olena@mail.com',
      password: 'secret1',
    );
    await tester.pumpWidget(buildApp(prefs, online: false));
    await tester.pumpAndSettle();

    await tester.enterText(field('Email'), 'olena@mail.com');
    await tester.enterText(field('Password'), 'secret1');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.textContaining('No internet connection'), findsOneWidget);
    expect(find.text('Hello, Olena'), findsNothing);
  });

  testWidgets('saved session opens home automatically', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    final SharedPreferences prefs = await freshPrefs();
    final LocalAuthRepository repo = LocalAuthRepository(prefs);
    await repo.register(
      name: 'Olena',
      email: 'olena@mail.com',
      password: 'secret1',
    );
    await repo.login(email: 'olena@mail.com', password: 'secret1');

    await tester.pumpWidget(buildApp(prefs));
    await tester.pumpAndSettle();

    expect(find.text('Hello, Olena'), findsOneWidget);
    expect(find.text('Indoor'), findsOneWidget);
  });

  testWidgets('logout asks for confirmation', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    final SharedPreferences prefs = await freshPrefs();
    final LocalAuthRepository repo = LocalAuthRepository(prefs);
    await repo.register(
      name: 'Olena',
      email: 'olena@mail.com',
      password: 'secret1',
    );
    await repo.login(email: 'olena@mail.com', password: 'secret1');
    await tester.pumpWidget(buildApp(prefs));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Log out'));
    await tester.pumpAndSettle();
    expect(find.text('Log out?'), findsOneWidget);

    await tester.tap(find.text('Log out').last);
    await tester.pumpAndSettle();
    expect(find.text('Sign in'), findsOneWidget);
  });
}
