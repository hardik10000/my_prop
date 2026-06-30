// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:property_selling/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the splash screen circular indicator exists.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Drain the pending timer (3 seconds navigation) so test completes cleanly
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
