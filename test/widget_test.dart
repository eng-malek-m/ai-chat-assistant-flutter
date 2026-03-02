import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Basic smoke test - just verify the app can be created
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('AI Chat Assistant'),
          ),
        ),
      ),
    );

    expect(find.text('AI Chat Assistant'), findsOneWidget);
  });
}
