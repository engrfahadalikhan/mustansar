import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:jalil_ai_health/main.dart';

void main() {
  testWidgets('Jalil AI Health opens the public web home', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Jalil AI'), findsWidgets);
    expect(
      find.text('Jalil AI Health'),
      findsOneWidget,
    );
    expect(find.text('Video Consultation'), findsOneWidget);
  });

  testWidgets('Patient home route renders mobile shell', (tester) async {
    await tester.pumpWidget(
      MaterialApp(initialRoute: '/home', onGenerateRoute: AppRouter.generate),
    );
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Jalil AI'), findsOneWidget);
    expect(find.text('Welcome, Muhammad Ali'), findsOneWidget);
    expect(find.text('Find Doctor'), findsOneWidget);
  });
}
