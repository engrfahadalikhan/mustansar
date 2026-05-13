import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppLanguage { english, urdu }

enum AppThemeVariant { crystal, ocean, emerald }

class AppSettings extends ChangeNotifier {
  AppLanguage language = AppLanguage.english;
  AppThemeVariant theme = AppThemeVariant.crystal;

  bool get isUrdu => language == AppLanguage.urdu;
  TextDirection get textDirection =>
      isUrdu ? TextDirection.rtl : TextDirection.ltr;

  void setLanguage(AppLanguage value) {
    if (language == value) return;
    language = value;
    notifyListeners();
  }

  void setTheme(AppThemeVariant value) {
    if (theme == value) return;
    theme = value;
    notifyListeners();
  }
}

final appSettings = AppSettings();

final appSettingsProvider = ChangeNotifierProvider<AppSettings>(
  (ref) => appSettings,
);

class AppSettingsScope extends InheritedNotifier<AppSettings> {
  AppSettingsScope({super.key, required super.child})
    : super(notifier: appSettings);

  static AppSettings? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<AppSettingsScope>()
        ?.notifier;
  }
}
