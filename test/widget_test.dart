import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:curd_opration/main.dart';

void main() {
  testWidgets('CURD App UI Test', (WidgetTester tester) async {
    // Build app
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    // Check UI elements exist
    expect(find.byType(TextField), findsWidgets);
    expect(find.text('Add Employee'), findsOneWidget);

    // Enter text in name field
    await tester.enterText(find.byType(TextField).at(0), 'John');

    // Enter mobile number
    await tester.enterText(find.byType(TextField).at(1), '9876543210');

    // Tap Add button
    await tester.tap(find.text('Add Employee'));
    await tester.pump();

    // Check if list is updated (basic check)
    expect(find.text('John'), findsOneWidget);
  });
}
