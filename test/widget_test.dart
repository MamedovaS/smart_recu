import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_recu/main.dart';

void main() {
  testWidgets('number is added to the fan speed', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartRecuApp());
    expect(find.text('30%'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '20');
    await tester.tap(find.text('Apply'));
    await tester.pump();

    expect(find.text('50%'), findsOneWidget);
  });

  testWidgets('Avada Kedavra switches the recuperator off', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SmartRecuApp());

    await tester.enterText(find.byType(TextField), 'Avada Kedavra');
    await tester.tap(find.text('Apply'));
    await tester.pump();

    expect(find.text('0%'), findsOneWidget);
    expect(find.text('Mode: Off'), findsOneWidget);
  });

  testWidgets('invalid input shows an error', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartRecuApp());

    await tester.enterText(find.byType(TextField), 'abc');
    await tester.tap(find.text('Apply'));
    await tester.pump();

    expect(find.textContaining('Not a number'), findsOneWidget);
  });
}
