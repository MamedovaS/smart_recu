import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_recu/app/app.dart';

void main() {
  testWidgets('login opens register page', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartRecuApp());

    await tester.tap(find.text('No account? Register'));
    await tester.pumpAndSettle();

    expect(find.text('Create account'), findsOneWidget);
  });

  for (final Size size in const <Size>[Size(750, 1334), Size(2048, 1536)]) {
    testWidgets('home page fits ${size.width}x${size.height}', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const SmartRecuApp());
      await tester.tap(find.text('Sign in'));
      await tester.pumpAndSettle();

      expect(find.text('Mode: Eco'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
