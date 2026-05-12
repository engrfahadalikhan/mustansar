import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:pakistan_telehealth_super_app_flutter/main.dart';

void main() {
  testWidgets('Pakistan Telehealth opens the public web home', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Pakistan Telehealth'), findsWidgets);
    expect(find.text('Pakistan Telehealth Super App'), findsOneWidget);
    expect(find.text('Video Consultation'), findsOneWidget);
  });

  testWidgets('Patient home route renders mobile shell', (tester) async {
    await tester.pumpWidget(
      MaterialApp(initialRoute: '/home', onGenerateRoute: AppRouter.generate),
    );
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Pakistan Telehealth'), findsOneWidget);
    expect(find.text('Welcome, Muhammad Ali'), findsOneWidget);
    expect(find.text('Find Doctor'), findsOneWidget);
  });
}
