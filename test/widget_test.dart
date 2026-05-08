import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutritrack/main.dart'; // ganti "nutritrack" sesuai nama di pubspec.yaml

void main() {
  testWidgets('App launches', (WidgetTester tester) async {
    await tester.pumpWidget(const NutriTrackApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}