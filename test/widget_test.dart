import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_recu/app/app.dart';
import 'package:smart_recu/data/repositories/local_auth_repository.dart';
import 'package:smart_recu/data/repositories/local_preset_repository.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/domain/preset_service.dart';

Future<SmartRecuApp> buildApp() async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  return SmartRecuApp(
    providers: <SingleChildWidget>[
      Provider<AuthService>.value(
        value: AuthService(LocalAuthRepository(prefs)),
      ),
      Provider<PresetService>.value(
        value: PresetService(LocalPresetRepository(prefs)),
      ),
    ],
  );
}

Finder field(String label) => find.widgetWithText(TextFormField, label);

void main() {
  testWidgets('empty login form shows validation errors', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(await buildApp());

    await tester.tap(find.text('Sign in'));
    await tester.pump();

    expect(find.textContaining('Enter a valid email'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);
  });

  testWidgets('register, sign in and see presets', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(await buildApp());

    await tester.tap(find.text('No account? Register'));
    await tester.pumpAndSettle();
    await tester.enterText(field('Name'), 'Olena');
    await tester.enterText(field('Email'), 'olena@mail.com');
    await tester.enterText(field('Password'), 'secret1');
    await tester.enterText(field('Confirm password'), 'secret1');
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    await tester.enterText(field('Email'), 'olena@mail.com');
    await tester.enterText(field('Password'), 'secret1');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Hello, Olena'), findsOneWidget);
    expect(find.text('Eco'), findsOneWidget);
  });
}
