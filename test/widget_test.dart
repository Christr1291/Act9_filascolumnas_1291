// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:myapp/main.dart';

void main() {
  testWidgets('ComputrabajoHomePage should display category cards', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ComputrabajoApp());

    // Verify that the AppBar title is correct.
    expect(find.text('Computrabajo'), findsOneWidget);

    // Verify that the category cards are displayed.
    // Let's check for the first and last categories.
    expect(find.text('Laptops'), findsOneWidget);
    expect(find.text('Ofertas'), findsOneWidget);

    // Verify that the text color for a light background is black.
    final yellowCardText = tester.widget<Text>(find.text('Teclados'));
    expect(yellowCardText.style?.color, equals(Colors.black));
  });
}
