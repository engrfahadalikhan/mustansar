import 'package:flutter/material.dart';
import 'package:pakistan_telehealth_super_app_flutter/src/app/telehealth_app.dart';

export 'package:shared_utils/shared_utils.dart';
export 'package:ui_kit/ui_kit.dart';
export 'src/app/telehealth_app.dart' show MyApp, TelehealthApp, appInitialRoute;

void main() {
  runApp(const MyApp());
}
