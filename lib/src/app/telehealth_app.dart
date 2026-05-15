import 'package:firebase_services/firebase_services.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_utils/shared_utils.dart';
import 'package:ui_kit/ui_kit.dart';

import '../router/app_router.dart';

class MyApp extends TelehealthApp {
  const MyApp({super.key});
}

class TelehealthApp extends StatelessWidget {
  const TelehealthApp({super.key, this.initialRoute});

  final String? initialRoute;

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: AppSettingsScope(
        child: AnimatedBuilder(
          animation: appSettings,
          builder: (context, _) {
            return MaterialApp(
              title: kAppName,
              debugShowCheckedModeBanner: false,
              theme: themeFor(appSettings.theme),
              builder: (context, child) => Directionality(
                textDirection: appSettings.textDirection,
                child: child ?? const SizedBox.shrink(),
              ),
              initialRoute: initialRoute ?? appInitialRoute(),
              onGenerateRoute: AppRouter.generate,
            );
          },
        ),
      ),
    );
  }
}

Future<void> runTelehealthApp({String? initialRoute}) async {
  WidgetsFlutterBinding.ensureInitialized();
  await const TelehealthFirebaseBootstrapper().initialize();
  runApp(TelehealthApp(initialRoute: initialRoute));
}

String appInitialRoute() {
  if (!kIsWeb) return '/web';
  final path = Uri.base.path;
  if (path.length > 1) return path;
  return '/web';
}
