import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:pakistan_telehealth_super_app_flutter/main.dart';

void main() {
  testWidgets('MediVerse app opens the public web home', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('MediVerse'), findsWidgets);
    expect(
      find.text("Pakistan's trusted digital front door to healthcare"),
      findsOneWidget,
    );
    expect(find.text('Video Consultation'), findsOneWidget);
  });

  testWidgets('Patient home route renders mobile shell', (tester) async {
    await tester.pumpWidget(
      MaterialApp(initialRoute: '/home', onGenerateRoute: AppRouter.generate),
    );
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Patient App'), findsOneWidget);
    expect(find.text('Welcome, Muhammad Ali'), findsOneWidget);
    expect(find.text('Find Doctor'), findsOneWidget);
  });
}
