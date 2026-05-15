import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:pakistan_telehealth_super_app_flutter/main.dart';

void main() {
  setUp(_resetSettings);

  testWidgets('Pakistan Telehealth opens the public web home', (tester) async {
    _setSurface(tester, const Size(1366, 768));
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Pakistan Telehealth'), findsWidgets);
    expect(find.text('12,000+ PMDC-verified providers'), findsOneWidget);
    expect(find.text('Video Consultation'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Patient home route renders mobile shell', (tester) async {
    await _pumpRoute(tester, '/home', size: const Size(390, 844));

    expect(find.text('Pakistan Telehealth'), findsWidgets);
    expect(find.text('Welcome, Muhammad Ali'), findsOneWidget);
    expect(find.text('Find Doctor'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Language selector switches the app to Urdu', (tester) async {
    await _pumpRoute(tester, '/language', size: const Size(390, 844));

    await tester.tap(find.text('Urdu'));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text(AppText.tr(kAppShortName)), findsWidgets);
    expect(find.text(AppText.tr('Language')), findsWidgets);
    expect(find.text(AppText.tr('Appearance')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Core screens render without pixel overflows', (tester) async {
    const routes = [
      '/web',
      '/home',
      '/language',
      '/doctors',
      '/lab-tests',
      '/doctor/dashboard',
      '/admin/dashboard',
      '/admin/his',
    ];

    for (final route in routes) {
      _resetSettings();
      await _pumpRoute(tester, route, size: const Size(390, 844));
      expect(tester.takeException(), isNull);
    }

    for (final route in ['/web', '/admin/dashboard', '/admin/his']) {
      _resetSettings();
      await _pumpRoute(tester, route, size: const Size(1366, 768));
      expect(tester.takeException(), isNull);
    }
  });
}

void _resetSettings() {
  appSettings.setLanguage(AppLanguage.english);
  appSettings.setTheme(AppThemeVariant.crystal);
}

void _setSurface(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _pumpRoute(
  WidgetTester tester,
  String route, {
  required Size size,
}) async {
  _setSurface(tester, size);
  await tester.pumpWidget(const MyApp());
  await tester.pump(const Duration(milliseconds: 100));
  if (route != '/web') {
    tester.state<NavigatorState>(find.byType(Navigator)).pushNamed(route);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }
}
