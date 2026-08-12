// This is a basic Flutter widget test for the Weather App.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Make sure this matches your actual package name in pubspec.yaml
import 'package:weather_app/main.dart';

void main() {
  testWidgets('Weather App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Changed from MyApp() to WeatherApp() to match our main.dart
    await tester.pumpWidget(const WeatherApp());

    // Verify that our app renders successfully by looking for a static UI element.
    // We look for the sort icon we used in the top app bar.
    expect(find.byIcon(Icons.sort), findsOneWidget);

    // Verify that the old counter app elements are NOT on the screen.
    expect(find.text('0'), findsNothing);
    expect(find.byIcon(Icons.add), findsNothing);
  });
}
