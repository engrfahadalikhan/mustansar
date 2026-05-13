import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

const kAppName = 'Pakistan Telehealth Super App';
const kAppShortName = 'Pakistan Telehealth';
const kAppOwner = 'Dr. Jalil Khan';
const kAppTagline = 'Crystal-clear digital healthcare for Pakistan';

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

class AppSettingsScope extends InheritedNotifier<AppSettings> {
  AppSettingsScope({super.key, required super.child})
    : super(notifier: appSettings);

  static AppSettings? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<AppSettingsScope>()
        ?.notifier;
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppSettingsScope(
      child: AnimatedBuilder(
        animation: appSettings,
        builder: (context, _) {
          return MaterialApp(
            title: kAppName,
            debugShowCheckedModeBanner: false,
            theme: _themeFor(appSettings.theme),
            builder: (context, child) => Directionality(
              textDirection: appSettings.textDirection,
              child: child ?? const SizedBox.shrink(),
            ),
            initialRoute: appInitialRoute(),
            onGenerateRoute: AppRouter.generate,
          );
        },
      ),
    );
  }

  ThemeData _themeFor(AppThemeVariant variant) {
    final (primary, secondary, tertiary, bg) = switch (variant) {
      AppThemeVariant.crystal => (
        AppColors.teal,
        AppColors.sapphire,
        AppColors.iris,
        AppColors.bg,
      ),
      AppThemeVariant.ocean => (
        AppColors.sapphire,
        AppColors.aqua,
        AppColors.teal,
        const Color(0xFFEDF8FF),
      ),
      AppThemeVariant.emerald => (
        AppColors.green,
        AppColors.teal,
        AppColors.sapphire,
        const Color(0xFFF0FFF8),
      ),
    };
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Segoe UI',
      fontFamilyFallback: const ['Inter', 'Roboto', 'Arial'],
      scaffoldBackgroundColor: bg,
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: AppColors.ink,
          fontWeight: FontWeight.w900,
          letterSpacing: .1,
        ),
        headlineMedium: TextStyle(
          color: AppColors.ink,
          fontWeight: FontWeight.w900,
          letterSpacing: .1,
        ),
        titleLarge: TextStyle(
          color: AppColors.ink,
          fontWeight: FontWeight.w900,
          letterSpacing: .1,
        ),
        titleMedium: TextStyle(
          color: AppColors.ink,
          fontWeight: FontWeight.w800,
        ),
        bodyMedium: TextStyle(color: AppColors.muted, height: 1.45),
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
        primary: primary,
        secondary: secondary,
        tertiary: tertiary,
        surface: AppColors.surface,
      ),
      cardTheme: CardThemeData(
        color: AppColors.crystal,
        elevation: 8,
        shadowColor: AppColors.shadow,
        surfaceTintColor: Colors.transparent,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: AppColors.crystalEdge),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w800),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          side: const BorderSide(color: AppColors.borderStrong),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w800),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.navy,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surfaceWarm,
        selectedColor: AppColors.mint,
        side: const BorderSide(color: AppColors.border),
        labelStyle: const TextStyle(
          color: AppColors.ink,
          fontWeight: FontWeight.w700,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.mint,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.tealDark
                : AppColors.muted,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceWarm,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: secondary, width: 1.5),
        ),
      ),
    );
  }
}

String appInitialRoute() {
  if (!kIsWeb) return '/web';
  final path = Uri.base.path;
  if (path.length > 1) return path;
  return '/web';
}

class AppColors {
  static const teal = Color(0xFF00B8A9);
  static const tealDark = Color(0xFF0F766E);
  static const sapphire = Color(0xFF2F80ED);
  static const blue = sapphire;
  static const iris = Color(0xFF7C5CFF);
  static const purple = iris;
  static const green = Color(0xFF16B364);
  static const mint = Color(0xFFE4FFF8);
  static const aqua = Color(0xFF38BDF8);
  static const amber = Color(0xFFF7A928);
  static const coral = Color(0xFFF97316);
  static const red = Color(0xFFDC2626);
  static const pink = Color(0xFFDB2777);
  static const navy = Color(0xFF12233B);
  static const ink = Color(0xFF101D32);
  static const muted = Color(0xFF5F7189);
  static const border = Color(0xFFD7E5F2);
  static const borderStrong = Color(0xFFAFC4DC);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceWarm = Color(0xFFF8FCFF);
  static const soft = Color(0xFFF1FAFF);
  static const bg = Color(0xFFEEF7FF);
  static const heroBg = Color(0xFFEAFBFF);
  static const crystal = Color(0xEFFFFFFF);
  static const crystalEdge = Color(0xB8FFFFFF);
  static const crystalTint = Color(0x66DFF8FF);
  static const shadow = Color(0x2B2F80ED);
}

extension AppLanguageText on BuildContext {
  String tr(String value) {
    final settings = AppSettingsScope.maybeOf(this) ?? appSettings;
    return AppText.tr(value, language: settings.language);
  }

  bool get isUrdu => (AppSettingsScope.maybeOf(this) ?? appSettings).isUrdu;
}

class AppText {
  static String tr(String value, {AppLanguage? language}) {
    if ((language ?? appSettings.language) != AppLanguage.urdu) return value;
    return _urdu[value] ?? value;
  }

  static const Map<String, String> _urdu = {
    kAppName: 'پاکستان ٹیلی ہیلتھ سپر ایپ',
    kAppShortName: 'پاکستان ٹیلی ہیلتھ',
    kAppOwner: 'ڈاکٹر جلیل خان',
    kAppTagline: 'پاکستان کے لیے شفاف ڈیجیٹل صحت',
    'Find Doctors': 'ڈاکٹر تلاش کریں',
    'Hospitals': 'ہسپتال',
    'Labs': 'لیب',
    'Medicines': 'ادویات',
    'Health Hub': 'ہیلتھ ہب',
    'Health Plans': 'ہیلتھ پلانز',
    'Ask Doctor': 'ڈاکٹر سے پوچھیں',
    'Corporate': 'کارپوریٹ',
    'Open App': 'ایپ کھولیں',
    'Doctor App': 'ڈاکٹر ایپ',
    'Join as Doctor': 'ڈاکٹر کے طور پر شامل ہوں',
    'Patients': 'مریض',
    'Enterprise': 'ادارہ',
    'Apps': 'ایپس',
    'Online Reports': 'آن لائن رپورٹس',
    'Admin': 'ایڈمن',
    'Mobile App': 'موبائل ایپ',
    'Founded for Dr. Jalil Khan': 'ڈاکٹر جلیل خان کے لیے تیار کردہ',
    'AI research and clinical intelligence': 'اے آئی تحقیق اور کلینیکل ذہانت',
    'A crystal-clear healthcare super app for Pakistan with verified doctors, diagnostics, medicines, patient records, and AI-assisted care guidance.':
        'پاکستان کے لیے شفاف ہیلتھ کیئر سپر ایپ، جس میں تصدیق شدہ ڈاکٹرز، تشخیص، ادویات، مریض ریکارڈز اور اے آئی معاون رہنمائی شامل ہے۔',
    'Quick actions': 'فوری سہولتیں',
    'Everything from video consults to diagnostics and family plans.':
        'ویڈیو مشاورت، تشخیص اور فیملی پلانز سب ایک جگہ۔',
    'Find by specialty': 'تخصص کے مطابق تلاش',
    'Top specialties consulted across Pakistan.':
        'پاکستان بھر میں زیادہ استعمال ہونے والے تخصصات۔',
    'See all': 'سب دیکھیں',
    'Browse by symptom or condition': 'علامت یا کیفیت کے مطابق تلاش',
    'Get matched to the right specialist or start with AI guidance.':
        'درست ماہر سے ملیں یا اے آئی رہنمائی سے آغاز کریں۔',
    'Popular health packages': 'مقبول ہیلتھ پیکجز',
    'Crystal-clear diagnostic packages with home sample and branch visit options.':
        'ہوم سیمپل اور برانچ وزٹ کے ساتھ شفاف تشخیصی پیکجز۔',
    'Open the complete platform': 'مکمل پلیٹ فارم کھولیں',
    'Switch between patient, doctor, operations, and enterprise modules.':
        'مریض، ڈاکٹر، آپریشنز اور ادارہ جاتی ماڈیولز کے درمیان سوئچ کریں۔',
    'Patient Mobile App': 'مریض موبائل ایپ',
    'Bookings, records, AI, Urdu': 'بکنگ، ریکارڈ، اے آئی، اردو',
    'Doctor Console': 'ڈاکٹر کنسول',
    'Schedule, eRx, chat, earnings': 'شیڈول، ای نسخہ، چیٹ، آمدنی',
    'Operations Admin': 'آپریشنز ایڈمن',
    'Users, orders, payments, catalog': 'صارفین، آرڈرز، ادائیگیاں، کیٹلاگ',
    'Enterprise HIS': 'ادارہ جاتی ایچ آئی ایس',
    'HIS, LIS, RIS, PIS, billing, AI':
        'ایچ آئی ایس، ایل آئی ایس، آر آئی ایس، پی آئی ایس، بلنگ، اے آئی',
    'City': 'شہر',
    'Search': 'تلاش',
    'Doctor, specialty, symptom, hospital, test or medicine':
        'ڈاکٹر، تخصص، علامت، ہسپتال، ٹیسٹ یا دوا',
    'Popular:': 'مقبول:',
    'AI care signal': 'اے آئی کیئر سگنل',
    'Research dashboard by Dr. Jalil Khan': 'ڈاکٹر جلیل خان کا ریسرچ ڈیش بورڈ',
    'Live model': 'لائیو ماڈل',
    'eRx ready': 'ای نسخہ تیار',
    'Report QR verified': 'رپورٹ کیو آر تصدیق شدہ',
    'HL7 stream OK': 'ایچ ایل 7 اسٹریم درست',
    'AI next-best clinical action': 'اے آئی اگلا بہترین کلینیکل عمل',
    '184 diabetic patients are overdue for HbA1c. Recommend a guided reminder and lab booking bundle.':
        '184 ذیابیطس مریضوں کا HbA1c باقی ہے۔ رہنمائی شدہ یاد دہانی اور لیب بکنگ بنڈل تجویز کریں۔',
    'Verified doctors': 'تصدیق شدہ ڈاکٹرز',
    'Lab & imaging tests': 'لیب اور امیجنگ ٹیسٹ',
    'Patients served': 'مریضوں کو سہولت',
    'Average rating': 'اوسط ریٹنگ',
    'Choose Language': 'زبان منتخب کریں',
    'Choose your language': 'اپنی زبان منتخب کریں',
    'Language': 'زبان',
    'English': 'English',
    'Urdu': 'اردو',
    'Continue in English': 'انگریزی میں جاری رکھیں',
    'Urdu interface and AI questionnaire': 'اردو انٹرفیس اور اے آئی سوالنامہ',
    'Appearance': 'ظاہری انداز',
    'Crystal': 'کرسٹل',
    'Ocean': 'اوشن',
    'Emerald': 'ایمرلڈ',
    'Blue clinical workspace': 'نیلا کلینیکل ورک اسپیس',
    'Green care and wellness mode': 'سبز کیئر اور ویلنس موڈ',
    'Apply': 'لاگو کریں',
    'Book Now': 'ابھی بک کریں',
    'Home sample': 'گھر سے سیمپل',
    'Login': 'لاگ ان',
    'Welcome back': 'خوش آمدید',
    'Login with phone OTP to manage appointments, reports, prescriptions, and family members.':
        'اپائنٹمنٹس، رپورٹس، نسخے اور فیملی ممبرز کے لیے فون او ٹی پی سے لاگ ان کریں۔',
    'Send OTP': 'او ٹی پی بھیجیں',
    'Continue as guest': 'مہمان کے طور پر جاری رکھیں',
    'Verify OTP': 'او ٹی پی تصدیق کریں',
    'Enter the 6-digit code sent to your phone.':
        'اپنے فون پر بھیجا گیا 6 ہندسوں کا کوڈ درج کریں۔',
    'Verify & Continue': 'تصدیق کر کے جاری رکھیں',
    'Resend code': 'کوڈ دوبارہ بھیجیں',
    'Profile Setup': 'پروفائل سیٹ اپ',
    'Complete your profile': 'اپنی پروفائل مکمل کریں',
    'Add Dependent': 'زیر کفالت فرد شامل کریں',
    'Add a family member': 'فیملی ممبر شامل کریں',
    'Full name': 'پورا نام',
    'Dependent name': 'زیر کفالت فرد کا نام',
    'CNIC / Passport optional': 'شناختی کارڈ / پاسپورٹ اختیاری',
    'Age': 'عمر',
    'Create Profile': 'پروفائل بنائیں',
    'Save Dependent': 'محفوظ کریں',
    'Home': 'ہوم',
    'Appointments': 'اپائنٹمنٹس',
    'Records': 'ریکارڈز',
    'Wallet': 'والٹ',
    'Welcome, Muhammad Ali': 'خوش آمدید، محمد علی',
    'Pakistan Telehealth is ready for your next care step.':
        'پاکستان ٹیلی ہیلتھ آپ کے اگلے علاجی قدم کے لیے تیار ہے۔',
    'Search doctors, specialties, tests, medicines...':
        'ڈاکٹرز، تخصصات، ٹیسٹ، ادویات تلاش کریں...',
    'Not for Emergencies': 'ایمرجنسی کے لیے نہیں',
    'For medical emergencies, call 1122 immediately':
        'طبی ایمرجنسی میں فوراً 1122 پر کال کریں',
    'Quick Actions': 'فوری سہولتیں',
    'Find Doctor': 'ڈاکٹر تلاش کریں',
    'Verified providers': 'تصدیق شدہ فراہم کنندگان',
    'Upcoming & past': 'آئندہ اور سابقہ',
    'Lab Tests': 'لیب ٹیسٹ',
    'Pharmacy': 'فارمیسی',
    'Reports & eRx': 'رپورٹس اور ای نسخہ',
    'Balance & payments': 'بیلنس اور ادائیگیاں',
    'Emergency': 'ایمرجنسی',
    '1122 shortcut': '1122 شارٹ کٹ',
    'AI Symptom': 'اے آئی علامت',
    'Guided check': 'رہنمائی شدہ چیک',
    'Pakistan Telehealth Insights': 'پاکستان ٹیلی ہیلتھ انسائٹس',
    'Public Web': 'پبلک ویب',
    'Care Console': 'کیئر کنسول',
    'Jalil Intelligence': 'جلیل انٹیلیجنس',
  };
}

class CrystalPanel extends StatelessWidget {
  const CrystalPanel({
    super.key,
    required this.child,
    this.accent = AppColors.teal,
    this.padding = EdgeInsets.zero,
    this.onTap,
  });

  final Widget child;
  final Color accent;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: accent.withAlpha(40),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
          const BoxShadow(
            color: Color(0x33FFFFFF),
            blurRadius: 6,
            offset: Offset(-2, -2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withAlpha(242),
                      Color.alphaBlend(accent.withAlpha(18), Colors.white),
                      const Color(0xEAF7FDFF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.crystalEdge),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -42,
                      top: -50,
                      child: Container(
                        width: 132,
                        height: 132,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: accent.withAlpha(32),
                        ),
                      ),
                    ),
                    Positioned(
                      left: -36,
                      bottom: -48,
                      child: Container(
                        width: 124,
                        height: 124,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.crystalTint,
                        ),
                      ),
                    ),
                    Padding(padding: padding, child: child),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AppRouter {
  static Route<dynamic> generate(RouteSettings settings) {
    final path = settings.name ?? '/web';
    return MaterialPageRoute(
      settings: settings,
      builder: (_) => _screenFor(path),
    );
  }

  static Widget _screenFor(String path) {
    switch (path) {
      case '/':
      case '/web':
        return const WebHomeScreen();
      case '/web/doctors':
        return const WebDoctorsScreen();
      case '/web/hospitals':
        return const WebDirectoryScreen(type: DirectoryType.hospitals);
      case '/web/labs':
        return const WebDirectoryScreen(type: DirectoryType.labs);
      case '/web/medicines':
        return const WebDirectoryScreen(type: DirectoryType.medicines);
      case '/web/health-hub':
        return const WebContentScreen(content: WebContent.healthHub);
      case '/web/health-plans':
        return const WebContentScreen(content: WebContent.healthPlans);
      case '/web/ask-doctor':
        return const WebContentScreen(content: WebContent.askDoctor);
      case '/web/online-reports':
        return const WebContentScreen(content: WebContent.onlineReports);
      case '/web/branches':
        return const WebContentScreen(content: WebContent.branches);
      case '/web/corporate':
        return const WebContentScreen(content: WebContent.corporate);
      case '/web/join-doctor':
        return const WebContentScreen(content: WebContent.joinDoctor);
      case '/language':
        return const PatientShell(
          title: 'Choose Language',
          child: LanguageScreen(),
        );
      case '/login':
        return const PatientShell(title: 'Login', child: LoginScreen());
      case '/otp':
        return const PatientShell(title: 'Verify OTP', child: OtpScreen());
      case '/profile-setup':
        return const PatientShell(
          title: 'Profile Setup',
          child: PatientFormScreen(kind: PatientFormKind.profileSetup),
        );
      case '/add-dependent':
        return const PatientShell(
          title: 'Add Dependent',
          child: PatientFormScreen(kind: PatientFormKind.dependent),
        );
      case '/home':
        return const PatientShell(
          title: kAppShortName,
          child: PatientHomeScreen(),
        );
      case '/doctors':
        return const PatientShell(
          title: 'Find Doctors',
          child: PatientDoctorSearchScreen(),
        );
      case '/appointments':
        return const PatientShell(
          title: 'Appointments',
          child: PatientFeatureScreen(feature: PatientFeature.appointments),
        );
      case '/pharmacy':
        return const PatientShell(
          title: 'Pharmacy',
          child: PatientFeatureScreen(feature: PatientFeature.pharmacy),
        );
      case '/pharmacy/cart':
        return const PatientShell(
          title: 'Cart',
          child: PatientFeatureScreen(feature: PatientFeature.pharmacyCart),
        );
      case '/lab-tests':
        return const PatientShell(
          title: 'Lab Tests',
          child: PatientFeatureScreen(feature: PatientFeature.labTests),
        );
      case '/records':
        return const PatientShell(
          title: 'Records',
          child: PatientFeatureScreen(feature: PatientFeature.records),
        );
      case '/wallet':
        return const PatientShell(
          title: 'Wallet',
          child: PatientFeatureScreen(feature: PatientFeature.wallet),
        );
      case '/payment':
        return const PatientShell(
          title: 'Payment',
          child: PatientFeatureScreen(feature: PatientFeature.payment),
        );
      case '/reviews':
        return const PatientShell(
          title: 'Reviews',
          child: PatientFeatureScreen(feature: PatientFeature.reviews),
        );
      case '/notifications':
        return const PatientShell(
          title: 'Notifications',
          child: PatientFeatureScreen(feature: PatientFeature.notifications),
        );
      case '/notification-preferences':
        return const PatientShell(
          title: 'Notification Settings',
          child: PatientFeatureScreen(feature: PatientFeature.preferences),
        );
      case '/emergency':
        return const PatientShell(
          title: 'Emergency',
          child: PatientFeatureScreen(feature: PatientFeature.emergency),
        );
      case '/ai-symptom-checker':
        return const PatientShell(
          title: 'AI Symptom Checker',
          child: AiSymptomScreen(),
        );
      case '/ai-questionnaire-urdu':
        return const PatientShell(
          title: 'Urdu Questionnaire',
          child: UrduQuestionnaireScreen(),
        );
      case '/profile':
        return const PatientShell(
          title: 'Profile',
          child: PatientFeatureScreen(feature: PatientFeature.profile),
        );
      case '/doctor/login':
        return const DoctorShell(
          title: 'Doctor Login',
          child: DoctorFeatureScreen(feature: DoctorFeature.login),
        );
      case '/doctor/onboarding':
        return const DoctorShell(
          title: 'Doctor Onboarding',
          child: DoctorFeatureScreen(feature: DoctorFeature.onboarding),
        );
      case '/doctor/dashboard':
        return const DoctorShell(
          title: 'Doctor Dashboard',
          child: DoctorDashboardScreen(),
        );
      case '/doctor/schedule':
        return const DoctorShell(
          title: 'Schedule',
          child: DoctorFeatureScreen(feature: DoctorFeature.schedule),
        );
      case '/doctor/appointments':
        return const DoctorShell(
          title: 'Appointments',
          child: DoctorFeatureScreen(feature: DoctorFeature.appointments),
        );
      case '/doctor/chat':
        return const DoctorShell(
          title: 'Patient Chat',
          child: DoctorFeatureScreen(feature: DoctorFeature.chat),
        );
      case '/doctor/earnings':
        return const DoctorShell(
          title: 'Earnings',
          child: DoctorFeatureScreen(feature: DoctorFeature.earnings),
        );
      case '/doctor/reviews':
        return const DoctorShell(
          title: 'Reviews',
          child: DoctorFeatureScreen(feature: DoctorFeature.reviews),
        );
      case '/doctor/settings':
        return const DoctorShell(
          title: 'Settings',
          child: DoctorFeatureScreen(feature: DoctorFeature.settings),
        );
      case '/admin/login':
        return const AdminShell(
          title: 'Admin Login',
          child: AdminFeatureScreen(feature: AdminFeature.login),
        );
      case '/admin/dashboard':
        return const AdminShell(
          title: 'Super Admin Dashboard',
          child: AdminDashboardScreen(),
        );
      case '/admin/users':
        return const AdminShell(
          title: 'Users',
          child: AdminFeatureScreen(feature: AdminFeature.users),
        );
      case '/admin/doctors':
        return const AdminShell(
          title: 'Doctors',
          child: AdminFeatureScreen(feature: AdminFeature.doctors),
        );
      case '/admin/appointments':
        return const AdminShell(
          title: 'Appointments',
          child: AdminFeatureScreen(feature: AdminFeature.appointments),
        );
      case '/admin/orders':
        return const AdminShell(
          title: 'Orders',
          child: AdminFeatureScreen(feature: AdminFeature.orders),
        );
      case '/admin/payments':
        return const AdminShell(
          title: 'Payments',
          child: AdminFeatureScreen(feature: AdminFeature.payments),
        );
      case '/admin/notifications':
        return const AdminShell(
          title: 'Notifications',
          child: AdminFeatureScreen(feature: AdminFeature.notifications),
        );
      case '/admin/ai-config':
        return const AdminShell(
          title: 'AI Configuration',
          child: AdminFeatureScreen(feature: AdminFeature.aiConfig),
        );
      case '/admin/reports':
        return const AdminShell(
          title: 'Reports',
          child: AdminFeatureScreen(feature: AdminFeature.reports),
        );
      case '/admin/catalog':
        return const AdminShell(
          title: 'Catalog',
          child: AdminFeatureScreen(feature: AdminFeature.catalog),
        );
      case '/admin/his':
        return const AdminShell(
          title: 'Hospital - HIS Dashboard',
          child: EnterpriseModuleScreen(module: EnterpriseModule.his),
        );
      case '/admin/lis':
        return const AdminShell(
          title: 'Laboratory Information System',
          child: EnterpriseModuleScreen(module: EnterpriseModule.lis),
        );
      case '/admin/ris':
        return const AdminShell(
          title: 'Radiology - RIS / PACS',
          child: EnterpriseModuleScreen(module: EnterpriseModule.ris),
        );
      case '/admin/pis':
        return const AdminShell(
          title: 'Pharmacy Information System',
          child: EnterpriseModuleScreen(module: EnterpriseModule.pis),
        );
      case '/admin/billing':
        return const AdminShell(
          title: 'Billing & Finance',
          child: EnterpriseModuleScreen(module: EnterpriseModule.billing),
        );
      case '/admin/insights':
        return const AdminShell(
          title: 'Pakistan Telehealth Insights',
          child: EnterpriseModuleScreen(module: EnterpriseModule.insights),
        );
      default:
        if (path.startsWith('/doctor/patient/')) {
          return const DoctorShell(
            title: 'Patient Record',
            child: DoctorFeatureScreen(feature: DoctorFeature.patientRecord),
          );
        }
        if (path.startsWith('/doctor/')) {
          return const PatientShell(
            title: 'Doctor Profile',
            child: DoctorProfileScreen(),
          );
        }
        if (path.startsWith('/book/')) {
          return const PatientShell(
            title: 'Book Appointment',
            child: BookingScreen(),
          );
        }
        if (path.startsWith('/appointment/')) {
          return const PatientShell(
            title: 'Confirmation',
            child: AppointmentConfirmationScreen(),
          );
        }
        if (path.startsWith('/queue/')) {
          return const PatientShell(
            title: 'Queue Status',
            child: QueueTrackingScreen(),
          );
        }
        if (path.startsWith('/teleconsult/')) {
          return const PatientShell(
            title: 'Teleconsult',
            child: TeleconsultScreen(),
          );
        }
        if (path.startsWith('/pharmacy/tracking/')) {
          return const PatientShell(
            title: 'Order Tracking',
            child: PatientFeatureScreen(
              feature: PatientFeature.pharmacyTracking,
            ),
          );
        }
        if (path.startsWith('/lab-booking/')) {
          return const PatientShell(
            title: 'Lab Booking',
            child: PatientFeatureScreen(feature: PatientFeature.labBooking),
          );
        }
        if (path.startsWith('/lab-tracking/')) {
          return const PatientShell(
            title: 'Lab Tracking',
            child: PatientFeatureScreen(feature: PatientFeature.labTracking),
          );
        }
        return const WebContentScreen(content: WebContent.notFound);
    }
  }
}

class ActionItem {
  const ActionItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.route,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String? route;
}

class Doctor {
  const Doctor({
    required this.name,
    required this.specialty,
    required this.city,
    required this.hospital,
    required this.experience,
    required this.fee,
    required this.onlineFee,
    required this.rating,
    required this.satisfaction,
    required this.available,
  });

  final String name;
  final String specialty;
  final String city;
  final String hospital;
  final int experience;
  final int fee;
  final int onlineFee;
  final double rating;
  final int satisfaction;
  final bool available;
}

const cities = [
  'Lahore',
  'Karachi',
  'Islamabad',
  'Multan',
  'Peshawar',
  'Faisalabad',
  'Rawalpindi',
];

const quickActions = [
  ActionItem(
    title: 'Video Consultation',
    subtitle: 'Talk to a doctor in minutes',
    icon: Icons.videocam_rounded,
    color: AppColors.teal,
    route: '/web/doctors',
  ),
  ActionItem(
    title: 'In-clinic Visit',
    subtitle: 'Book at a nearby clinic',
    icon: Icons.apartment_rounded,
    color: AppColors.blue,
    route: '/web/doctors',
  ),
  ActionItem(
    title: 'Lab Tests',
    subtitle: '5,000+ verified tests',
    icon: Icons.science_rounded,
    color: AppColors.purple,
    route: '/web/labs',
  ),
  ActionItem(
    title: 'Radiology',
    subtitle: 'MRI, CT, X-Ray, USG',
    icon: Icons.biotech_rounded,
    color: AppColors.blue,
    route: '/web/labs',
  ),
  ActionItem(
    title: 'Medicine Delivery',
    subtitle: 'Authentic medicines',
    icon: Icons.medication_rounded,
    color: AppColors.green,
    route: '/web/medicines',
  ),
  ActionItem(
    title: 'Home Sample',
    subtitle: 'Phlebotomist at door',
    icon: Icons.location_on_rounded,
    color: AppColors.amber,
    route: '/web/labs',
  ),
  ActionItem(
    title: 'Hospitals',
    subtitle: 'Top hospitals nearby',
    icon: Icons.local_hospital_rounded,
    color: AppColors.pink,
    route: '/web/hospitals',
  ),
  ActionItem(
    title: 'Health Plans',
    subtitle: 'For the whole family',
    icon: Icons.verified_user_rounded,
    color: AppColors.teal,
    route: '/web/health-plans',
  ),
  ActionItem(
    title: 'Ask Doctor',
    subtitle: 'Free medical Q&A',
    icon: Icons.forum_rounded,
    color: AppColors.purple,
    route: '/web/ask-doctor',
  ),
];

const specialties = [
  ActionItem(
    title: 'Dermatologist',
    subtitle: 'Skin, hair, nails',
    icon: Icons.auto_awesome_rounded,
    color: AppColors.teal,
    route: '/web/doctors',
  ),
  ActionItem(
    title: 'Gynecologist',
    subtitle: 'Women health',
    icon: Icons.pregnant_woman_rounded,
    color: AppColors.pink,
    route: '/web/doctors',
  ),
  ActionItem(
    title: 'Pediatrician',
    subtitle: 'Child care',
    icon: Icons.child_care_rounded,
    color: AppColors.green,
    route: '/web/doctors',
  ),
  ActionItem(
    title: 'Psychiatrist',
    subtitle: 'Mental health',
    icon: Icons.psychology_rounded,
    color: AppColors.purple,
    route: '/web/doctors',
  ),
  ActionItem(
    title: 'Psychologist',
    subtitle: 'Therapy',
    icon: Icons.self_improvement_rounded,
    color: AppColors.blue,
    route: '/web/doctors',
  ),
  ActionItem(
    title: 'Urologist',
    subtitle: 'Kidney & urinary',
    icon: Icons.water_drop_rounded,
    color: AppColors.teal,
    route: '/web/doctors',
  ),
  ActionItem(
    title: 'General Physician',
    subtitle: 'Everyday care',
    icon: Icons.medical_services_rounded,
    color: AppColors.green,
    route: '/web/doctors',
  ),
  ActionItem(
    title: 'Gastroenterologist',
    subtitle: 'Stomach & liver',
    icon: Icons.health_and_safety_rounded,
    color: AppColors.amber,
    route: '/web/doctors',
  ),
  ActionItem(
    title: 'Nutritionist',
    subtitle: 'Diet plans',
    icon: Icons.eco_rounded,
    color: AppColors.green,
    route: '/web/doctors',
  ),
  ActionItem(
    title: 'Cardiologist',
    subtitle: 'Heart care',
    icon: Icons.favorite_rounded,
    color: AppColors.red,
    route: '/web/doctors',
  ),
];

const symptoms = [
  ActionItem(
    title: 'Fever',
    subtitle: 'Temperature',
    icon: Icons.thermostat_rounded,
    color: AppColors.red,
    route: '/ai-symptom-checker',
  ),
  ActionItem(
    title: 'Pregnancy',
    subtitle: 'Women health',
    icon: Icons.pregnant_woman_rounded,
    color: AppColors.pink,
    route: '/ai-symptom-checker',
  ),
  ActionItem(
    title: 'Anxiety',
    subtitle: 'Mental health',
    icon: Icons.psychology_rounded,
    color: AppColors.purple,
    route: '/ai-symptom-checker',
  ),
  ActionItem(
    title: 'Hairfall',
    subtitle: 'Skin care',
    icon: Icons.water_drop_rounded,
    color: AppColors.teal,
    route: '/ai-symptom-checker',
  ),
  ActionItem(
    title: 'High BP',
    subtitle: 'Blood pressure',
    icon: Icons.monitor_heart_rounded,
    color: AppColors.red,
    route: '/ai-symptom-checker',
  ),
  ActionItem(
    title: 'Migraine',
    subtitle: 'Headache',
    icon: Icons.sick_rounded,
    color: AppColors.blue,
    route: '/ai-symptom-checker',
  ),
  ActionItem(
    title: 'Dengue',
    subtitle: 'Fever & platelets',
    icon: Icons.bug_report_rounded,
    color: AppColors.amber,
    route: '/ai-symptom-checker',
  ),
  ActionItem(
    title: 'Typhoid',
    subtitle: 'Infection',
    icon: Icons.coronavirus_rounded,
    color: AppColors.red,
    route: '/ai-symptom-checker',
  ),
  ActionItem(
    title: 'Gastritis',
    subtitle: 'Stomach pain',
    icon: Icons.local_dining_rounded,
    color: AppColors.amber,
    route: '/ai-symptom-checker',
  ),
  ActionItem(
    title: 'Diabetes',
    subtitle: 'Sugar care',
    icon: Icons.bloodtype_rounded,
    color: AppColors.blue,
    route: '/ai-symptom-checker',
  ),
];

const doctors = [
  Doctor(
    name: 'Dr. Ayesha Khan',
    specialty: 'Dermatologist',
    city: 'Lahore',
    hospital: 'SkinCare Clinic, Gulberg',
    experience: 12,
    fee: 2200,
    onlineFee: 1500,
    rating: 4.9,
    satisfaction: 98,
    available: true,
  ),
  Doctor(
    name: 'Dr. Bilal Ahmed',
    specialty: 'Cardiologist',
    city: 'Karachi',
    hospital: 'Liaquat National Hospital',
    experience: 18,
    fee: 3000,
    onlineFee: 2000,
    rating: 4.8,
    satisfaction: 96,
    available: true,
  ),
  Doctor(
    name: 'Dr. Sara Iqbal',
    specialty: 'Pediatrician',
    city: 'Islamabad',
    hospital: 'Shifa City Hospital',
    experience: 9,
    fee: 1800,
    onlineFee: 1000,
    rating: 4.9,
    satisfaction: 99,
    available: true,
  ),
  Doctor(
    name: 'Dr. Usman Raza',
    specialty: 'Psychiatrist',
    city: 'Multan',
    hospital: 'MindCare Center',
    experience: 14,
    fee: 2500,
    onlineFee: 1800,
    rating: 4.7,
    satisfaction: 94,
    available: false,
  ),
];

const healthPackages = [
  ActionItem(
    title: 'Comprehensive Wellness',
    subtitle: '42 tests - PKR 8,499',
    icon: Icons.fact_check_rounded,
    color: AppColors.teal,
    route: '/web/labs',
  ),
  ActionItem(
    title: 'Diabetes Care Profile',
    subtitle: '12 tests - PKR 3,200',
    icon: Icons.bloodtype_rounded,
    color: AppColors.blue,
    route: '/web/labs',
  ),
  ActionItem(
    title: 'Pre-Marital Screening',
    subtitle: '18 tests - PKR 5,999',
    icon: Icons.favorite_rounded,
    color: AppColors.pink,
    route: '/web/labs',
  ),
];

void go(BuildContext context, String route) {
  Navigator.of(context).pushNamed(route);
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.compact = false, this.light = false});

  final bool compact;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.teal, AppColors.sapphire, AppColors.iris],
            ),
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 16,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: const Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.health_and_safety_rounded,
                color: Colors.white,
                size: 25,
              ),
              Positioned(
                right: 6,
                top: 6,
                child: Icon(
                  Icons.auto_awesome_rounded,
                  color: Color(0xFFFDE68A),
                  size: 11,
                ),
              ),
            ],
          ),
        ),
        if (!compact) ...[
          const SizedBox(width: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 180),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr(kAppShortName),
                  style: TextStyle(
                    color: light ? Colors.white : AppColors.ink,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    height: 1.05,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  context.tr(kAppOwner),
                  style: TextStyle(
                    color: light ? Colors.white70 : AppColors.tealDark,
                    fontWeight: FontWeight.w800,
                    fontSize: 10,
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.icon,
    this.route,
    this.secondary = false,
    this.onTap,
  });

  final String label;
  final IconData? icon;
  final String? route;
  final bool secondary;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[Icon(icon, size: 18), const SizedBox(width: 8)],
        Flexible(
          child: Text(context.tr(label), overflow: TextOverflow.ellipsis),
        ),
      ],
    );
    final handler = onTap ?? (route == null ? null : () => go(context, route!));
    if (secondary) {
      return OutlinedButton(onPressed: handler, child: child);
    }
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.teal,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: handler,
      child: child,
    );
  }
}

class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.minItemWidth = 250,
    this.aspectRatio = 1.65,
    this.spacing = 16,
  });

  final List<Widget> children;
  final double minItemWidth;
  final double aspectRatio;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final count = math.max(1, (width / minItemWidth).floor());
        return GridView.count(
          crossAxisCount: count,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: spacing,
          mainAxisSpacing: spacing,
          childAspectRatio: aspectRatio,
          children: children,
        );
      },
    );
  }
}

class PageSection extends StatelessWidget {
  const PageSection({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    required this.child,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1220),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.tr(title),
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 5),
                        Text(
                          context.tr(subtitle!),
                          style: const TextStyle(color: AppColors.muted),
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  const FeatureCard({super.key, required this.item, this.dense = false});

  final ActionItem item;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    return CrystalPanel(
      accent: item.color,
      onTap: item.route == null ? null : () => go(context, item.route!),
      padding: EdgeInsets.all(dense ? 14 : 20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tight =
              constraints.maxHeight < 165 || constraints.maxWidth < 175;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconBubble(
                icon: item.icon,
                color: item.color,
                size: tight ? 34 : (dense ? 38 : 46),
              ),
              SizedBox(height: tight ? 8 : 14),
              Text(
                context.tr(item.title),
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: tight ? 13 : (dense ? 14 : 17),
                  color: AppColors.ink,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (!tight) ...[
                const SizedBox(height: 7),
                Text(
                  context.tr(item.subtitle),
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class IconBubble extends StatelessWidget {
  const IconBubble({
    super.key,
    required this.icon,
    required this.color,
    this.size = 46,
  });

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final highlight = Color.alphaBlend(Colors.white.withAlpha(82), color);
    final shade = Color.alphaBlend(Colors.black.withAlpha(36), color);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white.withAlpha(248), highlight, color, shade],
          stops: const [0, .18, .62, 1],
        ),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withAlpha(210)),
        boxShadow: [
          BoxShadow(
            color: color.withAlpha(68),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
          const BoxShadow(
            color: Color(0x80FFFFFF),
            blurRadius: 4,
            offset: Offset(-1, -1),
          ),
        ],
      ),
      child: Icon(icon, color: Colors.white, size: size * .52),
    );
  }
}

class Pill extends StatelessWidget {
  const Pill(this.label, {super.key, this.color = AppColors.teal, this.icon});

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: Color.alphaBlend(color.withAlpha(24), Colors.white),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withAlpha(70)),
        boxShadow: [
          BoxShadow(
            color: color.withAlpha(18),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, color: color, size: 14),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              context.tr(label),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.change,
    this.color = AppColors.teal,
  });

  final String label;
  final String value;
  final IconData icon;
  final String? change;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CrystalPanel(
      accent: color,
      padding: const EdgeInsets.all(20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tight =
              constraints.maxHeight < 175 || constraints.maxWidth < 220;
          final veryTight = constraints.maxHeight < 130;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconBubble(
                icon: icon,
                color: color,
                size: veryTight ? 30 : (tight ? 36 : 42),
              ),
              SizedBox(height: veryTight ? 6 : (tight ? 10 : 14)),
              Text(
                value,
                style: TextStyle(
                  fontSize: veryTight ? 20 : (tight ? 22 : 25),
                  fontWeight: FontWeight.w900,
                  color: AppColors.ink,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: veryTight ? 3 : (tight ? 5 : 8)),
              Text(
                context.tr(label),
                style: TextStyle(
                  color: AppColors.muted,
                  fontWeight: FontWeight.w700,
                  fontSize: veryTight ? 12 : 14,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (change != null && !veryTight) ...[
                SizedBox(height: tight ? 6 : 14),
                Text(
                  context.tr(change!),
                  style: const TextStyle(
                    color: AppColors.green,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class WebShell extends StatelessWidget {
  const WebShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const WebNavBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(children: [child, const WebFooter()]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WebNavBar extends StatelessWidget {
  const WebNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = [
      ('Find Doctors', '/web/doctors'),
      ('Hospitals', '/web/hospitals'),
      ('Labs', '/web/labs'),
      ('Medicines', '/web/medicines'),
      ('Health Hub', '/web/health-hub'),
      ('Health Plans', '/web/health-plans'),
      ('Ask Doctor', '/web/ask-doctor'),
      ('Corporate', '/web/corporate'),
    ];
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 920;
              if (compact) {
                return Row(
                  children: [
                    const BrandMark(),
                    const Spacer(),
                    IconButton(
                      tooltip: 'Menu',
                      icon: const Icon(Icons.menu_rounded),
                      onPressed: () => showModalBottomSheet<void>(
                        context: context,
                        builder: (_) => SafeArea(
                          child: ListView(
                            shrinkWrap: true,
                            children: [
                              for (final item in nav)
                                ListTile(
                                  title: Text(context.tr(item.$1)),
                                  onTap: () => go(context, item.$2),
                                ),
                              ListTile(
                                title: Text(context.tr('Open App')),
                                onTap: () => go(context, '/home'),
                              ),
                              ListTile(
                                title: Text(context.tr('Doctor App')),
                                onTap: () => go(context, '/doctor/dashboard'),
                              ),
                              ListTile(
                                title: Text(context.tr('Join as Doctor')),
                                onTap: () => go(context, '/web/join-doctor'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              return Row(
                children: [
                  InkWell(
                    onTap: () => go(context, '/web'),
                    child: const BrandMark(),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        for (final item in nav)
                          TextButton(
                            onPressed: () => go(context, item.$2),
                            child: Text(context.tr(item.$1)),
                          ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => go(context, '/language'),
                    icon: const Icon(Icons.language_rounded, size: 18),
                    label: Text(context.isUrdu ? 'اردو' : 'EN'),
                  ),
                  TextButton(
                    onPressed: () => go(context, '/home'),
                    child: Text(context.tr('Open App')),
                  ),
                  TextButton(
                    onPressed: () => go(context, '/doctor/dashboard'),
                    child: Text(context.tr('Doctor App')),
                  ),
                  const SizedBox(width: 8),
                  AppButton(label: 'Join as Doctor', route: '/web/join-doctor'),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class WebFooter extends StatelessWidget {
  const WebFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.navy,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 34),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 20,
            children: [
              const SizedBox(width: 260, child: BrandMark(light: true)),
              _footerColumn(context, 'Patients', [
                ('Doctors', '/web/doctors'),
                ('Labs', '/web/labs'),
                ('Online Reports', '/web/online-reports'),
                ('Medicines', '/web/medicines'),
              ]),
              _footerColumn(context, 'Enterprise', [
                ('HIS', '/admin/his'),
                ('LIS', '/admin/lis'),
                ('RIS', '/admin/ris'),
                ('PIS', '/admin/pis'),
              ]),
              _footerColumn(context, 'Apps', [
                ('Mobile App', '/home'),
                ('Doctor App', '/doctor/dashboard'),
                ('Admin', '/admin/dashboard'),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _footerColumn(
    BuildContext context,
    String title,
    List<(String, String)> links,
  ) {
    return SizedBox(
      width: 180,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr(title),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          for (final link in links)
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.white70,
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
              ),
              onPressed: () => go(context, link.$2),
              child: Text(context.tr(link.$1)),
            ),
        ],
      ),
    );
  }
}

class WebHomeScreen extends StatelessWidget {
  const WebHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WebShell(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFEAFBFF),
                  Color(0xFFF7FDFF),
                  Color(0xFFEFFFF8),
                ],
              ),
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1220),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 72,
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final wide = constraints.maxWidth > 900;
                      final textSide = Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Pill(
                            'Founded for Dr. Jalil Khan',
                            color: AppColors.iris,
                            icon: Icons.verified_user_rounded,
                          ),
                          const SizedBox(height: 10),
                          const Pill(
                            'AI research and clinical intelligence',
                            color: AppColors.sapphire,
                            icon: Icons.auto_awesome_rounded,
                          ),
                          const SizedBox(height: 28),
                          Text(
                            context.tr(kAppName),
                            style: TextStyle(
                              fontSize: wide ? 48 : 34,
                              height: 1.14,
                              fontWeight: FontWeight.w900,
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            context.tr(
                              'A crystal-clear healthcare super app for Pakistan with verified doctors, diagnostics, medicines, patient records, and AI-assisted care guidance.',
                            ),
                            style: const TextStyle(
                              fontSize: 17,
                              color: AppColors.muted,
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 28),
                          const HeroSearchCard(),
                        ],
                      );
                      if (!wide) {
                        return textSide;
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(flex: 6, child: textSide),
                          const SizedBox(width: 36),
                          const Expanded(flex: 4, child: HeroPreviewPanel()),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          PageSection(
            title: 'Quick actions',
            subtitle:
                'Everything from video consults to diagnostics and family plans.',
            child: ResponsiveGrid(
              minItemWidth: 280,
              aspectRatio: 1.9,
              children: [
                for (final item in quickActions) FeatureCard(item: item),
              ],
            ),
          ),
          PageSection(
            title: 'Find by specialty',
            subtitle: 'Top specialties consulted across Pakistan.',
            trailing: AppButton(
              label: 'See all',
              icon: Icons.chevron_right_rounded,
              secondary: true,
              route: '/web/doctors',
            ),
            child: ResponsiveGrid(
              minItemWidth: 185,
              aspectRatio: 1.05,
              children: [
                for (final item in specialties)
                  FeatureCard(item: item, dense: true),
              ],
            ),
          ),
          PageSection(
            title: 'Browse by symptom or condition',
            subtitle:
                'Get matched to the right specialist or start with AI guidance.',
            child: ResponsiveGrid(
              minItemWidth: 210,
              aspectRatio: 2.4,
              children: [for (final item in symptoms) SymptomTile(item: item)],
            ),
          ),
          const TrustStrip(),
          PageSection(
            title: 'Popular health packages',
            subtitle:
                'Crystal-clear diagnostic packages with home sample and branch visit options.',
            child: ResponsiveGrid(
              minItemWidth: 310,
              aspectRatio: 1.35,
              children: [
                for (final item in healthPackages) PackageCard(item: item),
              ],
            ),
          ),
          PageSection(
            title: 'Open the complete platform',
            subtitle:
                'Switch between patient, doctor, operations, and enterprise modules.',
            child: ResponsiveGrid(
              minItemWidth: 260,
              aspectRatio: 1.75,
              children: const [
                FeatureCard(
                  item: ActionItem(
                    title: 'Patient Mobile App',
                    subtitle: 'Bookings, records, AI, Urdu',
                    icon: Icons.phone_iphone_rounded,
                    color: AppColors.teal,
                    route: '/home',
                  ),
                ),
                FeatureCard(
                  item: ActionItem(
                    title: 'Doctor Console',
                    subtitle: 'Schedule, eRx, chat, earnings',
                    icon: Icons.medical_services_rounded,
                    color: AppColors.blue,
                    route: '/doctor/dashboard',
                  ),
                ),
                FeatureCard(
                  item: ActionItem(
                    title: 'Operations Admin',
                    subtitle: 'Users, orders, payments, catalog',
                    icon: Icons.admin_panel_settings_rounded,
                    color: AppColors.purple,
                    route: '/admin/dashboard',
                  ),
                ),
                FeatureCard(
                  item: ActionItem(
                    title: 'Enterprise HIS',
                    subtitle: 'HIS, LIS, RIS, PIS, billing, AI',
                    icon: Icons.domain_rounded,
                    color: AppColors.navy,
                    route: '/admin/his',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HeroSearchCard extends StatelessWidget {
  const HeroSearchCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CrystalPanel(
      accent: AppColors.aqua,
      padding: const EdgeInsets.all(10),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stacked = constraints.maxWidth < 640;
          final cityField = SizedBox(
            width: stacked ? double.infinity : 190,
            child: DropdownButtonFormField<String>(
              isExpanded: true,
              initialValue: 'Lahore',
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.location_on_outlined),
                hintText: context.tr('City'),
              ),
              items: [
                for (final city in cities)
                  DropdownMenuItem(value: city, child: Text(city)),
              ],
              onChanged: (_) {},
            ),
          );
          final searchField = TextFormField(
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search_rounded),
              hintText: context.tr(
                'Doctor, specialty, symptom, hospital, test or medicine',
              ),
            ),
          );
          final button = SizedBox(
            width: stacked ? double.infinity : 110,
            child: AppButton(label: 'Search', route: '/web/doctors'),
          );
          final fields = stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    cityField,
                    const SizedBox(height: 8),
                    searchField,
                    const SizedBox(height: 8),
                    button,
                  ],
                )
              : Row(
                  children: [
                    cityField,
                    const SizedBox(width: 8),
                    Expanded(child: searchField),
                    const SizedBox(width: 8),
                    button,
                  ],
                );
          return Column(
            children: [
              fields,
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Text(
                      context.tr('Popular:'),
                      style: TextStyle(
                        color: AppColors.muted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    for (final city in cities.take(5))
                      ActionChip(
                        label: Text(city),
                        onPressed: () => go(context, '/web/doctors'),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class HeroPreviewPanel extends StatelessWidget {
  const HeroPreviewPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return CrystalPanel(
      accent: AppColors.iris,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const IconBubble(
                icon: Icons.psychology_alt_rounded,
                color: AppColors.iris,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr('AI care signal'),
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                    Text(
                      context.tr('Research dashboard by Dr. Jalil Khan'),
                      style: const TextStyle(color: AppColors.muted),
                    ),
                  ],
                ),
              ),
              const Pill('Live model', color: AppColors.green),
            ],
          ),
          const SizedBox(height: 20),
          const LinearProgressIndicator(
            value: .72,
            color: AppColors.sapphire,
            backgroundColor: AppColors.border,
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              Pill('eRx ready', icon: Icons.receipt_long_rounded),
              Pill(
                'Report QR verified',
                color: AppColors.blue,
                icon: Icons.qr_code_rounded,
              ),
              Pill(
                'HL7 stream OK',
                color: AppColors.green,
                icon: Icons.sync_rounded,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.soft.withAlpha(224),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white.withAlpha(190)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr('AI next-best clinical action'),
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 7),
                Text(
                  context.tr(
                    '184 diabetic patients are overdue for HbA1c. Recommend a guided reminder and lab booking bundle.',
                  ),
                  style: const TextStyle(color: AppColors.muted, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SymptomTile extends StatelessWidget {
  const SymptomTile({super.key, required this.item});

  final ActionItem item;

  @override
  Widget build(BuildContext context) {
    return CrystalPanel(
      accent: item.color,
      onTap: () => go(context, item.route ?? '/ai-symptom-checker'),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          IconBubble(icon: item.icon, color: item.color, size: 38),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              context.tr(item.title),
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                color: AppColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TrustStrip extends StatelessWidget {
  const TrustStrip({super.key});

  @override
  Widget build(BuildContext context) {
    const stats = [
      ('12K+', 'Verified doctors'),
      ('5K+', 'Lab & imaging tests'),
      ('3M+', 'Patients served'),
      ('4.8', 'Average rating'),
    ];
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [AppColors.tealDark, AppColors.navy, AppColors.iris],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 34),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: ResponsiveGrid(
            minItemWidth: 220,
            aspectRatio: 2.6,
            spacing: 12,
            children: [
              for (final stat in stats)
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      stat.$1,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      context.tr(stat.$2),
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class PackageCard extends StatelessWidget {
  const PackageCard({super.key, required this.item});

  final ActionItem item;

  @override
  Widget build(BuildContext context) {
    return CrystalPanel(
      accent: item.color,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconBubble(icon: item.icon, color: item.color),
              const Spacer(),
              const Pill('Home sample', color: AppColors.amber),
            ],
          ),
          const Spacer(),
          Text(
            context.tr(item.title),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 7),
          Text(
            context.tr(item.subtitle),
            style: const TextStyle(
              color: AppColors.muted,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 14),
          AppButton(label: 'Book Now', route: item.route),
        ],
      ),
    );
  }
}

class WebDoctorsScreen extends StatelessWidget {
  const WebDoctorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WebShell(
      child: PageSection(
        title: 'Find verified doctors',
        subtitle:
            'Filter by city, specialty, gender, fee, availability, language, and consultation mode.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FilterBar(
              filters: [
                'City',
                'Specialty',
                'Gender',
                'Fee range',
                'Online now',
                'Top reviewed',
                'Verified',
                'Nearby',
                'Language',
                'Video',
                'In-clinic',
              ],
            ),
            const SizedBox(height: 18),
            ResponsiveGrid(
              minItemWidth: 360,
              aspectRatio: 1.05,
              children: [
                for (final doctor in doctors) DoctorCard(doctor: doctor),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DoctorCard extends StatelessWidget {
  const DoctorCard({super.key, required this.doctor, this.compact = false});

  final Doctor doctor;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tight =
              compact ||
              constraints.maxHeight < 270 ||
              constraints.maxWidth < 340;
          return Padding(
            padding: EdgeInsets.all(tight ? 14 : 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: tight ? 24 : 30,
                      backgroundColor: AppColors.teal.withAlpha(32),
                      child: Text(
                        doctor.name.split(' ').last.characters.first,
                        style: const TextStyle(
                          color: AppColors.teal,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            doctor.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              color: AppColors.ink,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            '${doctor.specialty} - ${doctor.experience} yrs exp',
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontSize: 13,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      doctor.available
                          ? Icons.wifi_rounded
                          : Icons.schedule_rounded,
                      color: doctor.available
                          ? AppColors.green
                          : AppColors.amber,
                    ),
                  ],
                ),
                SizedBox(height: tight ? 10 : 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Pill(
                      tight ? '${doctor.rating}' : '${doctor.rating} rating',
                      color: AppColors.amber,
                      icon: Icons.star_rounded,
                    ),
                    if (!tight)
                      Pill(
                        '${doctor.satisfaction}% satisfied',
                        color: AppColors.green,
                        icon: Icons.thumb_up_rounded,
                      ),
                    Pill(
                      tight ? 'PMDC' : 'PMDC verified',
                      color: AppColors.blue,
                      icon: Icons.verified_rounded,
                    ),
                  ],
                ),
                if (!tight) ...[
                  const SizedBox(height: 14),
                  Text(
                    doctor.hospital,
                    style: const TextStyle(color: AppColors.muted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                SizedBox(height: tight ? 10 : 14),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        tight
                            ? 'Clinic PKR ${doctor.fee} | Video PKR ${doctor.onlineFee}'
                            : 'Clinic PKR ${doctor.fee}\nVideo PKR ${doctor.onlineFee}',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                        maxLines: tight ? 1 : 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    AppButton(
                      label: 'Book',
                      icon: Icons.calendar_month_rounded,
                      route: '/book/1',
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class FilterBar extends StatelessWidget {
  const FilterBar({super.key, required this.filters});

  final List<String> filters;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final filter in filters)
          FilterChip(
            label: Text(filter),
            avatar: const Icon(Icons.tune_rounded, size: 16),
            selected: filter == 'Verified' || filter == 'Online now',
            onSelected: (_) {},
          ),
      ],
    );
  }
}

enum DirectoryType { hospitals, labs, medicines }

class WebDirectoryScreen extends StatelessWidget {
  const WebDirectoryScreen({super.key, required this.type});

  final DirectoryType type;

  @override
  Widget build(BuildContext context) {
    final data = switch (type) {
      DirectoryType.hospitals => (
        'Hospitals across Pakistan',
        'Search hospitals, departments, services, emergency, doctors, location, and helpline.',
        [
          const ActionItem(
            title: 'Aman Medical Center',
            subtitle: 'Lahore - 320 beds - Emergency',
            icon: Icons.local_hospital_rounded,
            color: AppColors.red,
            route: '/web/doctors',
          ),
          const ActionItem(
            title: 'Shifa City Hospital',
            subtitle: 'Islamabad - 240 beds - Specialists',
            icon: Icons.apartment_rounded,
            color: AppColors.blue,
            route: '/web/doctors',
          ),
          const ActionItem(
            title: 'Hayat Memorial Hospital',
            subtitle: 'Faisalabad - Oncology & Radiology',
            icon: Icons.health_and_safety_rounded,
            color: AppColors.green,
            route: '/web/doctors',
          ),
        ],
      ),
      DirectoryType.labs => (
        'Diagnostic & Radiology',
        'IDC-style lab, radiology, online reports, branch locator, packages, and home sample workflows.',
        [
          const ActionItem(
            title: 'Find a Test',
            subtitle: 'CBC, LFT, HbA1c, thyroid, vitamin D',
            icon: Icons.search_rounded,
            color: AppColors.teal,
            route: '/lab-tests',
          ),
          const ActionItem(
            title: 'Online Reports',
            subtitle: 'PDF viewer, QR verification, share with doctor',
            icon: Icons.picture_as_pdf_rounded,
            color: AppColors.blue,
            route: '/web/online-reports',
          ),
          const ActionItem(
            title: 'Radiology',
            subtitle: 'MRI, CT, X-Ray, ultrasound, DICOM/PACS ready',
            icon: Icons.biotech_rounded,
            color: AppColors.purple,
            route: '/admin/ris',
          ),
          const ActionItem(
            title: 'Home Sample Collection',
            subtitle: 'Address, phlebotomist tracking, report timeline',
            icon: Icons.home_rounded,
            color: AppColors.amber,
            route: '/lab-booking/1',
          ),
        ],
      ),
      DirectoryType.medicines => (
        'Medicine delivery',
        'Authentic medicines, prescription upload, uses, dosage, side effects, cart, and tracking.',
        [
          const ActionItem(
            title: 'Panadol 500mg',
            subtitle: 'Pain and fever - PKR 60',
            icon: Icons.medication_rounded,
            color: AppColors.green,
            route: '/pharmacy/cart',
          ),
          const ActionItem(
            title: 'Augmentin 625mg',
            subtitle: 'Prescription required - PKR 420',
            icon: Icons.medical_information_rounded,
            color: AppColors.blue,
            route: '/pharmacy/cart',
          ),
          const ActionItem(
            title: 'Prescription Upload',
            subtitle: 'Upload image and let pharmacy verify',
            icon: Icons.upload_file_rounded,
            color: AppColors.purple,
            route: '/pharmacy',
          ),
        ],
      ),
    };
    return WebShell(
      child: PageSection(
        title: data.$1,
        subtitle: data.$2,
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search_rounded),
                hintText: 'Search ${data.$1.toLowerCase()}',
              ),
            ),
            const SizedBox(height: 18),
            ResponsiveGrid(
              minItemWidth: 310,
              aspectRatio: 1.65,
              children: [for (final item in data.$3) FeatureCard(item: item)],
            ),
          ],
        ),
      ),
    );
  }
}

enum WebContent {
  healthHub,
  healthPlans,
  askDoctor,
  onlineReports,
  branches,
  corporate,
  joinDoctor,
  notFound,
}

class WebContentScreen extends StatelessWidget {
  const WebContentScreen({super.key, required this.content});

  final WebContent content;

  @override
  Widget build(BuildContext context) {
    final model = _contentModel(content);
    return WebShell(
      child: PageSection(
        title: model.title,
        subtitle: model.subtitle,
        child: Column(
          children: [
            ResponsiveGrid(
              minItemWidth: 300,
              aspectRatio: 1.65,
              children: [
                for (final item in model.items) FeatureCard(item: item),
              ],
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.workflowTitle,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        for (final step in model.steps)
                          Pill(
                            step,
                            color: AppColors.blue,
                            icon: Icons.check_circle_rounded,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _ContentModel _contentModel(WebContent content) {
    switch (content) {
      case WebContent.healthHub:
        return const _ContentModel(
          title: 'Health Hub',
          subtitle: 'Educational content by category with specialist CTAs.',
          workflowTitle: 'Content categories',
          steps: [
            'Healthy Lifestyle',
            'Women Health',
            'Skin Care',
            'Mental Health',
            'Diabetes',
            'Heart Health',
          ],
          items: [
            ActionItem(
              title: 'Women Health',
              subtitle: 'Pregnancy, PCOS, gyne care',
              icon: Icons.pregnant_woman_rounded,
              color: AppColors.pink,
            ),
            ActionItem(
              title: 'Skin Care',
              subtitle: 'Acne, hairfall, allergies',
              icon: Icons.auto_awesome_rounded,
              color: AppColors.teal,
            ),
            ActionItem(
              title: 'Mental Health',
              subtitle: 'Stress, anxiety, therapy',
              icon: Icons.psychology_rounded,
              color: AppColors.purple,
            ),
          ],
        );
      case WebContent.healthPlans:
        return const _ContentModel(
          title: 'Family health plans',
          subtitle:
              'Unlimited GP, Pediatrician, Gynecologist, Nutritionist and Psychologist consults with lab and medicine discounts.',
          workflowTitle: 'Plan benefits',
          steps: [
            'Family members',
            'Unlimited GP',
            'Discounted labs',
            'Medicine discount',
            'Wallet billing',
            'Follow-up reminders',
          ],
          items: [
            ActionItem(
              title: 'Basic Family',
              subtitle: '4 members - PKR 1,499/month',
              icon: Icons.family_restroom_rounded,
              color: AppColors.teal,
            ),
            ActionItem(
              title: 'Plus Care',
              subtitle: '6 members - PKR 2,999/month',
              icon: Icons.health_and_safety_rounded,
              color: AppColors.blue,
            ),
            ActionItem(
              title: 'Corporate Plan',
              subtitle: 'Employees and dependents',
              icon: Icons.business_center_rounded,
              color: AppColors.purple,
              route: '/web/corporate',
            ),
          ],
        );
      case WebContent.askDoctor:
        return const _ContentModel(
          title: 'Ask Doctor',
          subtitle:
              'Anonymous medical Q&A with doctor answers and upgrade path to video consult.',
          workflowTitle: 'Question flow',
          steps: [
            'Choose category',
            'Post anonymously',
            'Doctor answers',
            'Recommended specialist',
            'Book video consult',
          ],
          items: [
            ActionItem(
              title: 'Post Question',
              subtitle: 'Describe symptoms, attach report optional',
              icon: Icons.edit_note_rounded,
              color: AppColors.teal,
            ),
            ActionItem(
              title: 'Doctor Answers',
              subtitle: 'Verified doctor replies',
              icon: Icons.forum_rounded,
              color: AppColors.blue,
            ),
            ActionItem(
              title: 'Upgrade to Consult',
              subtitle: 'Book if case needs private care',
              icon: Icons.videocam_rounded,
              color: AppColors.green,
              route: '/web/doctors',
            ),
          ],
        );
      case WebContent.onlineReports:
        return const _ContentModel(
          title: 'Online reports',
          subtitle:
              'Secure report login, PDF viewer, QR verification, abnormal flags and sharing.',
          workflowTitle: 'Report tools',
          steps: [
            'OTP login',
            'Report list',
            'PDF viewer',
            'QR verify',
            'Abnormal flag',
            'Share with doctor',
            'Download',
          ],
          items: [
            ActionItem(
              title: 'CBC Report',
              subtitle: 'Ready - QR verified',
              icon: Icons.picture_as_pdf_rounded,
              color: AppColors.green,
            ),
            ActionItem(
              title: 'MRI Brain',
              subtitle: 'Radiologist approved',
              icon: Icons.biotech_rounded,
              color: AppColors.purple,
            ),
            ActionItem(
              title: 'Critical Alert',
              subtitle: 'Notify patient and doctor',
              icon: Icons.warning_rounded,
              color: AppColors.red,
            ),
          ],
        );
      case WebContent.branches:
        return const _ContentModel(
          title: 'Find a location',
          subtitle:
              'Branch cards with timings, 24/7 badge, services, map view, call and WhatsApp actions.',
          workflowTitle: 'Branch filters',
          steps: [
            'City',
            'Area',
            '24/7',
            'Lab',
            'Radiology',
            'Home sample',
            'Map view',
          ],
          items: [
            ActionItem(
              title: 'Lahore - Gulberg III',
              subtitle: '24/7 - Lab, Radiology, Home Sample',
              icon: Icons.location_on_rounded,
              color: AppColors.teal,
            ),
            ActionItem(
              title: 'Karachi - Clifton',
              subtitle: 'MRI, CT, Lab, X-Ray',
              icon: Icons.map_rounded,
              color: AppColors.blue,
            ),
            ActionItem(
              title: 'Islamabad - F-11',
              subtitle: '24/7 diagnostic center',
              icon: Icons.local_hospital_rounded,
              color: AppColors.green,
            ),
          ],
        );
      case WebContent.corporate:
        return const _ContentModel(
          title: 'Corporate health screening',
          subtitle:
              'Pre-employment, annual screening, custom packages, employee dashboard and finance billing.',
          workflowTitle: 'Corporate workflow',
          steps: [
            'Bulk upload',
            'Employee scheduling',
            'Package usage',
            'Reports dashboard',
            'Invoice summary',
          ],
          items: [
            ActionItem(
              title: 'Pre-employment',
              subtitle: 'Lab, radiology, fitness certificate',
              icon: Icons.badge_rounded,
              color: AppColors.teal,
            ),
            ActionItem(
              title: 'Annual Screening',
              subtitle: 'Department-wise campaigns',
              icon: Icons.fact_check_rounded,
              color: AppColors.blue,
            ),
            ActionItem(
              title: 'Company Dashboard',
              subtitle: 'Utilization, reports, invoices',
              icon: Icons.dashboard_customize_rounded,
              color: AppColors.purple,
              route: '/admin/insights',
            ),
          ],
        );
      case WebContent.joinDoctor:
        return const _ContentModel(
          title: 'Join as Doctor',
          subtitle:
              'Doctor onboarding with verification, availability, teleconsult setup, profile and payout preferences.',
          workflowTitle: 'Onboarding checklist',
          steps: [
            'PMDC verify',
            'Profile',
            'Clinic locations',
            'Video schedule',
            'Bank/wallet payout',
            'Go live',
          ],
          items: [
            ActionItem(
              title: 'Verified Profile',
              subtitle: 'Build trust with PMDC badge',
              icon: Icons.verified_user_rounded,
              color: AppColors.teal,
            ),
            ActionItem(
              title: 'Manage Schedule',
              subtitle: 'Clinic and online slots',
              icon: Icons.calendar_month_rounded,
              color: AppColors.blue,
              route: '/doctor/schedule',
            ),
            ActionItem(
              title: 'Weekly Payouts',
              subtitle: 'Transparent earnings',
              icon: Icons.account_balance_wallet_rounded,
              color: AppColors.green,
              route: '/doctor/earnings',
            ),
          ],
        );
      case WebContent.notFound:
        return const _ContentModel(
          title: 'Page not found',
          subtitle: 'The requested route is not available.',
          workflowTitle: 'Available apps',
          steps: ['Web', 'Patient', 'Doctor', 'Admin'],
          items: [
            ActionItem(
              title: 'Open Web',
              subtitle: 'Public website',
              icon: Icons.public_rounded,
              color: AppColors.teal,
              route: '/web',
            ),
            ActionItem(
              title: 'Mobile App',
              subtitle: 'Mobile experience',
              icon: Icons.phone_iphone_rounded,
              color: AppColors.blue,
              route: '/home',
            ),
            ActionItem(
              title: 'Admin',
              subtitle: 'Desktop dashboard',
              icon: Icons.dashboard_rounded,
              color: AppColors.purple,
              route: '/admin/dashboard',
            ),
          ],
        );
    }
  }
}

class _ContentModel {
  const _ContentModel({
    required this.title,
    required this.subtitle,
    required this.workflowTitle,
    required this.steps,
    required this.items,
  });

  final String title;
  final String subtitle;
  final String workflowTitle;
  final List<String> steps;
  final List<ActionItem> items;
}

class PatientShell extends StatelessWidget {
  const PatientShell({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final viewportWidth = MediaQuery.sizeOf(context).width;
            final shellWidth = math.min(
              viewportWidth <= 520 ? viewportWidth : 390,
              constraints.maxWidth,
            );
            return Center(
              child: SizedBox(
                width: shellWidth.toDouble(),
                height: constraints.maxHeight,
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 24,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 64,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: const BoxDecoration(
                          color: AppColors.surface,
                          border: Border(
                            bottom: BorderSide(color: AppColors.border),
                          ),
                        ),
                        child: Row(
                          children: [
                            if (Navigator.of(context).canPop() &&
                                title != kAppShortName)
                              IconButton(
                                onPressed: () =>
                                    Navigator.of(context).maybePop(),
                                icon: const Icon(Icons.arrow_back_rounded),
                              ),
                            Expanded(
                              child: Text(
                                context.tr(title),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                            IconButton(
                              tooltip: context.tr('Language'),
                              onPressed: () => go(context, '/language'),
                              icon: const Icon(Icons.language_rounded),
                            ),
                            IconButton(
                              onPressed: () => go(context, '/notifications'),
                              icon: const Icon(
                                Icons.notifications_none_rounded,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: child,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: MediaQuery.sizeOf(context).width <= 520
          ? NavigationBar(
              selectedIndex: _patientIndex(title),
              onDestinationSelected: (index) => go(
                context,
                ['/home', '/appointments', '/records', '/wallet'][index],
              ),
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.home_outlined),
                  selectedIcon: const Icon(Icons.home_rounded),
                  label: context.tr('Home'),
                ),
                NavigationDestination(
                  icon: const Icon(Icons.calendar_today_outlined),
                  selectedIcon: const Icon(Icons.calendar_month_rounded),
                  label: context.tr('Appointments'),
                ),
                NavigationDestination(
                  icon: const Icon(Icons.description_outlined),
                  selectedIcon: const Icon(Icons.description_rounded),
                  label: context.tr('Records'),
                ),
                NavigationDestination(
                  icon: const Icon(Icons.account_balance_wallet_outlined),
                  selectedIcon: const Icon(
                    Icons.account_balance_wallet_rounded,
                  ),
                  label: context.tr('Wallet'),
                ),
              ],
            )
          : null,
    );
  }

  int _patientIndex(String title) {
    if (title.contains('Appointment')) return 1;
    if (title.contains('Record')) return 2;
    if (title.contains('Wallet')) return 3;
    return 0;
  }
}

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appSettings,
      builder: (context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 28),
            const Center(child: BrandMark()),
            const SizedBox(height: 28),
            Text(
              context.tr('Choose your language'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 22),
            Text(
              context.tr('Language'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            _SettingsChoice(
              title: 'English',
              subtitle: 'Continue in English',
              icon: Icons.translate_rounded,
              selected: appSettings.language == AppLanguage.english,
              onTap: () => appSettings.setLanguage(AppLanguage.english),
            ),
            _SettingsChoice(
              title: 'Urdu',
              subtitle: 'Urdu interface and AI questionnaire',
              icon: Icons.language_rounded,
              selected: appSettings.language == AppLanguage.urdu,
              onTap: () => appSettings.setLanguage(AppLanguage.urdu),
            ),
            const SizedBox(height: 14),
            Text(
              context.tr('Appearance'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            _SettingsChoice(
              title: 'Crystal',
              subtitle: 'Crystal-clear digital healthcare for Pakistan',
              icon: Icons.diamond_rounded,
              color: AppColors.iris,
              selected: appSettings.theme == AppThemeVariant.crystal,
              onTap: () => appSettings.setTheme(AppThemeVariant.crystal),
            ),
            _SettingsChoice(
              title: 'Ocean',
              subtitle: 'Blue clinical workspace',
              icon: Icons.water_drop_rounded,
              color: AppColors.sapphire,
              selected: appSettings.theme == AppThemeVariant.ocean,
              onTap: () => appSettings.setTheme(AppThemeVariant.ocean),
            ),
            _SettingsChoice(
              title: 'Emerald',
              subtitle: 'Green care and wellness mode',
              icon: Icons.eco_rounded,
              color: AppColors.green,
              selected: appSettings.theme == AppThemeVariant.emerald,
              onTap: () => appSettings.setTheme(AppThemeVariant.emerald),
            ),
            const SizedBox(height: 14),
            AppButton(label: 'Apply', route: '/home'),
          ],
        );
      },
    );
  }
}

class _SettingsChoice extends StatelessWidget {
  const _SettingsChoice({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.color = AppColors.teal,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: CrystalPanel(
        accent: selected ? color : AppColors.borderStrong,
        onTap: onTap,
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            IconBubble(icon: icon, color: color, size: 42),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr(title),
                    style: const TextStyle(fontWeight: FontWeight.w900),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.tr(subtitle),
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: selected ? color : AppColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 18),
        const BrandMark(),
        const SizedBox(height: 28),
        Text(
          context.tr('Welcome back'),
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 8),
        Text(
          context.tr(
            'Login with phone OTP to manage appointments, reports, prescriptions, and family members.',
          ),
          style: const TextStyle(color: AppColors.muted, height: 1.45),
        ),
        const SizedBox(height: 20),
        TextFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.phone_rounded),
            hintText: '+92 300 1234567',
          ),
        ),
        const SizedBox(height: 14),
        AppButton(label: 'Send OTP', route: '/otp'),
        const SizedBox(height: 12),
        AppButton(label: 'Continue as guest', secondary: true, route: '/home'),
      ],
    );
  }
}

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.tr('Enter the 6-digit code sent to your phone.'),
          style: const TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            for (var i = 0; i < 6; i++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: TextFormField(
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    decoration: const InputDecoration(counterText: ''),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 20),
        AppButton(label: 'Verify & Continue', route: '/profile-setup'),
        TextButton(onPressed: () {}, child: Text(context.tr('Resend code'))),
      ],
    );
  }
}

enum PatientFormKind { profileSetup, dependent }

class PatientFormScreen extends StatelessWidget {
  const PatientFormScreen({super.key, required this.kind});

  final PatientFormKind kind;

  @override
  Widget build(BuildContext context) {
    final dependent = kind == PatientFormKind.dependent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.tr(
            dependent ? 'Add a family member' : 'Complete your profile',
          ),
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.person_rounded),
            hintText: context.tr(dependent ? 'Dependent name' : 'Full name'),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.badge_rounded),
            hintText: context.tr('CNIC / Passport optional'),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.cake_rounded),
            hintText: context.tr('Age'),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.location_on_rounded),
            hintText: context.tr('City'),
          ),
        ),
        const SizedBox(height: 18),
        AppButton(
          label: dependent ? 'Save Dependent' : 'Create Profile',
          route: dependent ? '/profile' : '/home',
        ),
      ],
    );
  }
}

class PatientHomeScreen extends StatelessWidget {
  const PatientHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const mobileActions = [
      ActionItem(
        title: 'Find Doctor',
        subtitle: 'Verified providers',
        icon: Icons.medical_services_rounded,
        color: AppColors.teal,
        route: '/doctors',
      ),
      ActionItem(
        title: 'Appointments',
        subtitle: 'Upcoming & past',
        icon: Icons.calendar_month_rounded,
        color: AppColors.blue,
        route: '/appointments',
      ),
      ActionItem(
        title: 'Lab Tests',
        subtitle: 'Home sample',
        icon: Icons.science_rounded,
        color: AppColors.purple,
        route: '/lab-tests',
      ),
      ActionItem(
        title: 'Pharmacy',
        subtitle: 'Medicines',
        icon: Icons.medication_rounded,
        color: AppColors.pink,
        route: '/pharmacy',
      ),
      ActionItem(
        title: 'Records',
        subtitle: 'Reports & eRx',
        icon: Icons.description_rounded,
        color: AppColors.amber,
        route: '/records',
      ),
      ActionItem(
        title: 'Wallet',
        subtitle: 'Balance & payments',
        icon: Icons.account_balance_wallet_rounded,
        color: AppColors.teal,
        route: '/wallet',
      ),
      ActionItem(
        title: 'Emergency',
        subtitle: '1122 shortcut',
        icon: Icons.emergency_rounded,
        color: AppColors.red,
        route: '/emergency',
      ),
      ActionItem(
        title: 'AI Symptom',
        subtitle: 'Guided check',
        icon: Icons.psychology_rounded,
        color: AppColors.blue,
        route: '/ai-symptom-checker',
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.teal, AppColors.sapphire, AppColors.iris],
            ),
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('Welcome, Muhammad Ali'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                context.tr(
                  'Pakistan Telehealth is ready for your next care step.',
                ),
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search_rounded),
            hintText: context.tr(
              'Search doctors, specialties, tests, medicines...',
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          color: const Color(0xFFFFFBEB),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: Color(0xFFFDE68A)),
          ),
          child: ListTile(
            leading: const Icon(
              Icons.error_outline_rounded,
              color: AppColors.amber,
            ),
            title: Text(
              context.tr('Not for Emergencies'),
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
            subtitle: Text(
              context.tr('For medical emergencies, call 1122 immediately'),
            ),
            onTap: () => go(context, '/emergency'),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          context.tr('Quick Actions'),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          runSpacing: 18,
          children: [
            for (final item in mobileActions)
              SizedBox(
                width: 180,
                height: 108,
                child: MobileActionTile(item: item),
              ),
          ],
        ),
        const SizedBox(height: 18),
        const AppointmentSummaryCard(),
        const SizedBox(height: 18),
        const PromoCarousel(),
      ],
    );
  }
}

class MobileActionTile extends StatelessWidget {
  const MobileActionTile({super.key, required this.item});

  final ActionItem item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: item.route == null ? null : () => go(context, item.route!),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconBubble(icon: item.icon, color: item.color, size: 54),
          const SizedBox(height: 8),
          Text(
            context.tr(item.title),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class AppointmentSummaryCard extends StatelessWidget {
  const AppointmentSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Upcoming Appointment',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
                const Pill('Today 5:30 PM', color: AppColors.green),
              ],
            ),
            const SizedBox(height: 12),
            DoctorCard(doctor: doctors.first, compact: true),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Join Consult',
                    icon: Icons.videocam_rounded,
                    route: '/teleconsult/1',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: AppButton(
                    label: 'Track Queue',
                    secondary: true,
                    route: '/queue/1',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PromoCarousel extends StatelessWidget {
  const PromoCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Offers',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            PromoCard(
              title: 'Free Home Sample Collection',
              code: 'LABFREE',
              color: AppColors.purple,
            ),
            PromoCard(
              title: '20% OFF on Medicines',
              code: 'MEDS20',
              color: AppColors.blue,
            ),
          ],
        ),
      ],
    );
  }
}

class PromoCard extends StatelessWidget {
  const PromoCard({
    super.key,
    required this.title,
    required this.code,
    required this.color,
  });

  final String title;
  final String code;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Text(code, style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

class PatientDoctorSearchScreen extends StatelessWidget {
  const PatientDoctorSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search_rounded),
            hintText: 'Dermatologist, doctor name, symptom',
          ),
        ),
        const SizedBox(height: 12),
        const FilterBar(
          filters: ['City', 'Specialty', 'Female', 'Fee', 'Online', 'Verified'],
        ),
        const SizedBox(height: 16),
        for (final doctor in doctors) ...[
          SizedBox(height: 230, child: DoctorCard(doctor: doctor)),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final doctor = doctors.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: 230, child: DoctorCard(doctor: doctor)),
        const SizedBox(height: 16),
        const DetailBlock(
          title: 'About',
          lines: [
            'MBBS, FCPS Dermatology',
            'Treats acne, eczema, allergies, hairfall, pigmentation',
            'Languages: English, Urdu',
          ],
        ),
        const DetailBlock(
          title: 'Clinic Timings',
          lines: [
            'Gulberg Clinic: Mon to Sat, 5 PM - 9 PM',
            'Video consult: Daily 11 AM - 2 PM',
          ],
        ),
        AppButton(
          label: 'Book Appointment',
          icon: Icons.calendar_month_rounded,
          route: '/book/1',
        ),
      ],
    );
  }
}

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Choose consultation type',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
        ),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: ChoiceCard(
                label: 'Video',
                icon: Icons.videocam_rounded,
                selected: true,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: ChoiceCard(label: 'Clinic', icon: Icons.apartment_rounded),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Available slots',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['10:00 AM', '11:30 AM', '02:00 PM', '05:30 PM', '08:00 PM']
              .map(
                (s) => ChoiceChip(
                  label: Text(s),
                  selected: s == '05:30 PM',
                  onSelected: (_) {},
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.notes_rounded),
            hintText: 'Symptoms note',
          ),
          maxLines: 3,
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.upload_file_rounded),
          label: const Text('Upload reports'),
        ),
        const SizedBox(height: 16),
        AppButton(label: 'Continue to Payment', route: '/payment'),
        const SizedBox(height: 8),
        AppButton(
          label: 'Confirm Demo Appointment',
          secondary: true,
          route: '/appointment/1',
        ),
      ],
    );
  }
}

class ChoiceCard extends StatelessWidget {
  const ChoiceCard({
    super.key,
    required this.label,
    required this.icon,
    this.selected = false,
  });

  final String label;
  final IconData icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: selected ? AppColors.teal.withAlpha(20) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: selected ? AppColors.teal : AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Icon(icon, color: selected ? AppColors.teal : AppColors.muted),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w900)),
          ],
        ),
      ),
    );
  }
}

class AppointmentConfirmationScreen extends StatelessWidget {
  const AppointmentConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(Icons.check_circle_rounded, color: AppColors.green, size: 72),
        SizedBox(height: 16),
        Text(
          'Appointment confirmed',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
        ),
        SizedBox(height: 16),
        DetailBlock(
          title: 'Details',
          lines: [
            'Dr. Ayesha Khan',
            'Video consultation - Today 5:30 PM',
            'Payment: Wallet - PKR 1,500',
          ],
        ),
        DetailBlock(
          title: 'Queue Information',
          lines: [
            'Token: V-18',
            'Estimated wait: 12 minutes',
            'Queue updates are real-time',
          ],
        ),
      ],
    );
  }
}

class QueueTrackingScreen extends StatelessWidget {
  const QueueTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Current Position in Queue',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 8),
        const Text(
          '#3',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 64,
            fontWeight: FontWeight.w900,
            color: AppColors.teal,
          ),
        ),
        const SizedBox(height: 12),
        const LinearProgressIndicator(
          value: .72,
          color: AppColors.teal,
          backgroundColor: AppColors.border,
        ),
        const SizedBox(height: 16),
        const DetailBlock(
          title: 'Queue Management Policy',
          lines: [
            'Queue positions are updated in real-time',
            'You will receive notification before your turn',
            'Late arrival may move the appointment down',
          ],
        ),
        AppButton(
          label: 'Join Video Room',
          icon: Icons.videocam_rounded,
          route: '/teleconsult/1',
        ),
      ],
    );
  }
}

class TeleconsultScreen extends StatelessWidget {
  const TeleconsultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 250,
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Icon(
              Icons.videocam_rounded,
              size: 82,
              color: Colors.white54,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FloatingActionButton.small(
              heroTag: 'mic',
              onPressed: () {},
              child: const Icon(Icons.mic_rounded),
            ),
            const SizedBox(width: 10),
            FloatingActionButton.small(
              heroTag: 'cam',
              onPressed: () {},
              child: const Icon(Icons.videocam_rounded),
            ),
            const SizedBox(width: 10),
            FloatingActionButton.small(
              heroTag: 'chat',
              onPressed: () {},
              child: const Icon(Icons.chat_rounded),
            ),
            const SizedBox(width: 10),
            FloatingActionButton.small(
              heroTag: 'end',
              backgroundColor: AppColors.red,
              onPressed: () {},
              child: const Icon(Icons.call_end_rounded, color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const DetailBlock(
          title: 'Visit Summary (AI-assisted draft)',
          lines: [
            'Symptoms: chest pain radiating to left arm',
            'Advice: urgent ECG and cardiac enzymes',
            'Prescription will appear after doctor approval',
          ],
        ),
      ],
    );
  }
}

class DetailBlock extends StatelessWidget {
  const DetailBlock({super.key, required this.title, required this.lines});

  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 10),
              for (final line in lines)
                Padding(
                  padding: const EdgeInsets.only(bottom: 7),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.green,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          line,
                          style: const TextStyle(color: AppColors.muted),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

enum PatientFeature {
  appointments,
  pharmacy,
  pharmacyCart,
  pharmacyTracking,
  labTests,
  labBooking,
  labTracking,
  records,
  wallet,
  payment,
  reviews,
  notifications,
  preferences,
  emergency,
  profile,
}

class PatientFeatureScreen extends StatelessWidget {
  const PatientFeatureScreen({super.key, required this.feature});

  final PatientFeature feature;

  @override
  Widget build(BuildContext context) {
    final model = _model(feature);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: model.color.withAlpha(24),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              IconBubble(icon: model.icon, color: model.color),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr(model.title),
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      model.subtitle,
                      style: const TextStyle(color: AppColors.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (final block in model.blocks)
          DetailBlock(title: block.$1, lines: block.$2),
        if (model.primaryRoute != null)
          AppButton(label: model.primaryLabel, route: model.primaryRoute),
      ],
    );
  }

  _FeatureModel _model(PatientFeature feature) {
    switch (feature) {
      case PatientFeature.appointments:
        return const _FeatureModel(
          title: 'Appointments',
          subtitle: 'Upcoming, past, cancelled, rescheduled and refund states.',
          icon: Icons.calendar_month_rounded,
          color: AppColors.blue,
          primaryLabel: 'Book Doctor',
          primaryRoute: '/doctors',
          blocks: [
            (
              'Upcoming',
              [
                'Video consult today at 5:30 PM',
                'Clinic visit tomorrow at 11:00 AM',
              ],
            ),
            (
              'States',
              [
                'Confirmed',
                'Reschedule requested',
                'Cancelled',
                'Refund processing',
              ],
            ),
          ],
        );
      case PatientFeature.pharmacy:
        return const _FeatureModel(
          title: 'Pharmacy',
          subtitle:
              'Search medicines, prescription upload, dosage, side effects, and cart.',
          icon: Icons.medication_rounded,
          color: AppColors.green,
          primaryLabel: 'Open Cart',
          primaryRoute: '/pharmacy/cart',
          blocks: [
            (
              'Popular Medicines',
              [
                'Panadol 500mg - PKR 60',
                'Augmentin 625mg - prescription required',
                'Vitamin D3 - PKR 850',
              ],
            ),
            (
              'Upload Prescription',
              [
                'Image upload',
                'Pharmacist verification',
                'Medicine substitution suggestion',
              ],
            ),
          ],
        );
      case PatientFeature.pharmacyCart:
        return const _FeatureModel(
          title: 'Medicine Cart',
          subtitle:
              'Delivery address, coupon, wallet/card payment, and confirmation.',
          icon: Icons.shopping_cart_rounded,
          color: AppColors.pink,
          primaryLabel: 'Track Order',
          primaryRoute: '/pharmacy/tracking/1',
          blocks: [
            (
              'Cart Items',
              ['Panadol x2', 'Vitamin D3 x1', 'Delivery: Lahore Gulberg'],
            ),
            ('Checkout', ['Wallet', 'Card', 'JazzCash', 'Easypaisa']),
          ],
        );
      case PatientFeature.pharmacyTracking:
        return const _FeatureModel(
          title: 'Order Tracking',
          subtitle:
              'Pharmacy processing, shipped, out for delivery, delivered.',
          icon: Icons.local_shipping_rounded,
          color: AppColors.green,
          blocks: [
            (
              'Timeline',
              [
                'Prescription verified',
                'Pharmacy processing',
                'Rider assigned',
                'Delivered',
              ],
            ),
          ],
        );
      case PatientFeature.labTests:
        return const _FeatureModel(
          title: 'Lab Tests',
          subtitle:
              'Book tests, packages, home sample, branch visit and report tracking.',
          icon: Icons.science_rounded,
          color: AppColors.purple,
          primaryLabel: 'Book CBC',
          primaryRoute: '/lab-booking/1',
          blocks: [
            (
              'Popular Tests',
              ['CBC - PKR 800', 'LFT - PKR 1,500', 'HbA1c - PKR 1,200'],
            ),
            (
              'Home Sample',
              [
                'Address selection',
                'Phlebotomist tracking',
                'Report ready notification',
              ],
            ),
          ],
        );
      case PatientFeature.labBooking:
        return const _FeatureModel(
          title: 'Lab Booking',
          subtitle:
              'Choose test, address/branch, slot, payment and confirmation.',
          icon: Icons.home_rounded,
          color: AppColors.amber,
          primaryLabel: 'Track Sample',
          primaryRoute: '/lab-tracking/1',
          blocks: [
            (
              'Booking Details',
              ['CBC and HbA1c', 'Home sample - Today 8 PM', 'Payment success'],
            ),
            (
              'Preparation',
              ['Fast for 8 hours if required', 'Keep CNIC available'],
            ),
          ],
        );
      case PatientFeature.labTracking:
        return const _FeatureModel(
          title: 'Lab Tracking',
          subtitle:
              'Sample collection, lab received, verification and report delivery.',
          icon: Icons.timeline_rounded,
          color: AppColors.blue,
          blocks: [
            (
              'Timeline',
              [
                'Phlebotomist assigned',
                'Sample collected',
                'Lab received',
                'Report verified',
                'Ready to view',
              ],
            ),
          ],
        );
      case PatientFeature.records:
        return const _FeatureModel(
          title: 'Medical Records',
          subtitle:
              'Prescriptions, lab reports, radiology, allergies, history and files.',
          icon: Icons.folder_copy_rounded,
          color: AppColors.teal,
          blocks: [
            (
              'Health Timeline',
              [
                'Prescription - Dr. Ayesha',
                'CBC report QR verified',
                'MRI report shared with doctor',
              ],
            ),
            ('Files', ['Upload reports', 'Share with doctor', 'Download PDF']),
          ],
        );
      case PatientFeature.wallet:
        return const _FeatureModel(
          title: 'Wallet',
          subtitle:
              'Balance, top-up, refunds, doctor consults, lab and medicine payments.',
          icon: Icons.account_balance_wallet_rounded,
          color: AppColors.green,
          blocks: [
            ('Balance', ['PKR 4,850 available', 'Refund pending PKR 1,200']),
            (
              'Transactions',
              ['Video consultation', 'Lab package', 'Medicine delivery'],
            ),
          ],
        );
      case PatientFeature.payment:
        return const _FeatureModel(
          title: 'Payment',
          subtitle:
              'Wallet, card, JazzCash, Easypaisa, success and failure states.',
          icon: Icons.credit_card_rounded,
          color: AppColors.blue,
          primaryLabel: 'Pay & Confirm',
          primaryRoute: '/appointment/1',
          blocks: [
            (
              'Methods',
              ['App Wallet', 'Debit/Credit Card', 'JazzCash', 'Easypaisa'],
            ),
            (
              'Security',
              [
                'PCI-style secure checkout',
                'OTP confirmation',
                'Refund support',
              ],
            ),
          ],
        );
      case PatientFeature.reviews:
        return const _FeatureModel(
          title: 'Reviews',
          subtitle: 'Rate doctor, lab, medicine delivery and support.',
          icon: Icons.star_rounded,
          color: AppColors.amber,
          blocks: [
            (
              'Doctor Review',
              ['5 stars for Dr. Ayesha', 'Satisfaction and wait time'],
            ),
            ('Service Review', ['Lab report speed', 'Medicine delivery rider']),
          ],
        );
      case PatientFeature.notifications:
        return const _FeatureModel(
          title: 'Notifications',
          subtitle:
              'Appointment, queue, lab report, prescription, medicine and payment alerts.',
          icon: Icons.notifications_rounded,
          color: AppColors.purple,
          blocks: [
            (
              'Today',
              [
                'Report ready',
                'Doctor joined video room',
                'Medicine out for delivery',
              ],
            ),
            ('Critical', ['Abnormal report requires follow-up']),
          ],
        );
      case PatientFeature.preferences:
        return const _FeatureModel(
          title: 'Notification Preferences',
          subtitle:
              'Toggle reminders, reports, pharmacy, queue and promotions.',
          icon: Icons.tune_rounded,
          color: AppColors.teal,
          blocks: [
            (
              'Enabled',
              [
                'Appointments',
                'Queue updates',
                'Reports ready',
                'Pharmacy orders',
              ],
            ),
            ('Optional', ['Promotions', 'Health tips']),
          ],
        );
      case PatientFeature.emergency:
        return const _FeatureModel(
          title: 'Emergency',
          subtitle:
              '1122 shortcut, nearby hospitals, emergency contacts and symptoms.',
          icon: Icons.emergency_rounded,
          color: AppColors.red,
          blocks: [
            (
              'Emergency Call',
              [
                'Call 1122 immediately for severe symptoms',
                'Share location with emergency contact',
              ],
            ),
            (
              'Nearby Hospitals',
              [
                'Aga Khan University Hospital - 2.3 km',
                'Liaquat National Hospital - 3.5 km',
              ],
            ),
          ],
        );
      case PatientFeature.profile:
        return const _FeatureModel(
          title: 'Profile',
          subtitle:
              'Personal info, family members, insurance, addresses and consent.',
          icon: Icons.person_rounded,
          color: AppColors.teal,
          primaryLabel: 'Add Family Member',
          primaryRoute: '/add-dependent',
          blocks: [
            (
              'Muhammad Ali',
              ['CNIC verified', 'Lahore, Pakistan', '3 family members'],
            ),
            (
              'Privacy',
              ['Consent management', 'Data export', 'Account security'],
            ),
          ],
        );
    }
  }
}

class _FeatureModel {
  const _FeatureModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.blocks,
    this.primaryLabel = 'Continue',
    this.primaryRoute,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<(String, List<String>)> blocks;
  final String primaryLabel;
  final String? primaryRoute;
}

class AiSymptomScreen extends StatelessWidget {
  const AiSymptomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DetailBlock(
          title: 'AI-powered assessment',
          lines: [
            'Guidance only, not a diagnosis',
            'For severe symptoms call 1122 immediately',
            'Supports English and Urdu questionnaire',
          ],
        ),
        AppButton(
          label: 'Urdu Questionnaire',
          icon: Icons.language_rounded,
          route: '/ai-questionnaire-urdu',
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: symptoms
              .map(
                (s) => FilterChip(
                  label: Text(s.title),
                  selected: ['Fever', 'Migraine', 'High BP'].contains(s.title),
                  onSelected: (_) {},
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        const DetailBlock(
          title: 'AI Analysis',
          lines: [
            'Urgency: medium',
            'Recommended: General Physician or Cardiologist',
            'Suggested actions: book video consult and upload recent reports',
          ],
        ),
      ],
    );
  }
}

class UrduQuestionnaireScreen extends StatelessWidget {
  const UrduQuestionnaireScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailBlock(
          title: 'علامات منتخب کریں',
          lines: ['بخار', 'سر درد', 'سانس لینے میں مشکل', 'سینے میں درد'],
        ),
        DetailBlock(
          title: 'AI Analysis',
          lines: [
            'یہ صرف رہنمائی ہے، تشخیص نہیں',
            'شدید علامات میں فوراً 1122 پر کال کریں',
            'ڈاکٹر سے ویڈیو مشورہ بک کریں',
          ],
        ),
      ],
    );
  }
}

class DoctorShell extends StatelessWidget {
  const DoctorShell({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      title: title,
      subtitle: 'AI-assisted care workspace for clinicians',
      navTitle: 'Care Console',
      navItems: const [
        NavItem('Dashboard', Icons.dashboard_rounded, '/doctor/dashboard'),
        NavItem('Schedule', Icons.calendar_month_rounded, '/doctor/schedule'),
        NavItem(
          'Appointments',
          Icons.fact_check_rounded,
          '/doctor/appointments',
        ),
        NavItem('Chat', Icons.chat_rounded, '/doctor/chat'),
        NavItem(
          'Earnings',
          Icons.account_balance_wallet_rounded,
          '/doctor/earnings',
        ),
        NavItem('Reviews', Icons.star_rounded, '/doctor/reviews'),
        NavItem('Settings', Icons.settings_rounded, '/doctor/settings'),
      ],
      child: child,
    );
  }
}

class DoctorDashboardScreen extends StatelessWidget {
  const DoctorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const ResponsiveGrid(
          minItemWidth: 220,
          aspectRatio: 1.55,
          children: [
            StatCard(
              label: 'Appointments today',
              value: '18',
              icon: Icons.calendar_month_rounded,
              change: '+4 vs yesterday',
            ),
            StatCard(
              label: 'Video consults',
              value: '9',
              icon: Icons.videocam_rounded,
              change: '3 waiting',
              color: AppColors.blue,
            ),
            StatCard(
              label: 'eRx pending',
              value: '4',
              icon: Icons.receipt_long_rounded,
              change: 'Needs approval',
              color: AppColors.amber,
            ),
            StatCard(
              label: 'Wallet earnings',
              value: 'PKR 82K',
              icon: Icons.account_balance_wallet_rounded,
              change: '+12%',
              color: AppColors.green,
            ),
          ],
        ),
        const SizedBox(height: 18),
        ResponsiveGrid(
          minItemWidth: 340,
          aspectRatio: 1.7,
          children: [
            const DetailCard(
              title: 'Today Schedule',
              lines: [
                '09:00 AM - Clinic OPD',
                '02:00 PM - Video consults',
                '05:00 PM - Follow-ups',
              ],
            ),
            const DetailCard(
              title: 'Patient Queue',
              lines: [
                'Token V-18 - Muhammad Ali',
                'Token C-07 - Sara Noor',
                'Token V-19 - Hassan Ahmed',
              ],
            ),
            DetailCard(
              title: 'Quick Actions',
              lines: const [
                'Write SOAP notes',
                'Create eRx',
                'Order lab/radiology',
                'Open patient record',
              ],
              action: () => go(context, '/doctor/patient/1'),
            ),
          ],
        ),
      ],
    );
  }
}

enum DoctorFeature {
  login,
  onboarding,
  schedule,
  appointments,
  chat,
  earnings,
  reviews,
  settings,
  patientRecord,
}

class DoctorFeatureScreen extends StatelessWidget {
  const DoctorFeatureScreen({super.key, required this.feature});

  final DoctorFeature feature;

  @override
  Widget build(BuildContext context) {
    final model = _model(feature);
    return ModulePage(model: model);
  }

  ModuleModel _model(DoctorFeature feature) {
    switch (feature) {
      case DoctorFeature.login:
        return const ModuleModel(
          title: 'Doctor Login',
          subtitle: 'Secure login for verified doctors.',
          icon: Icons.lock_rounded,
          color: AppColors.teal,
          blocks: [
            ('Login', ['Phone/email', 'OTP', 'Device security']),
          ],
        );
      case DoctorFeature.onboarding:
        return const ModuleModel(
          title: 'Doctor Onboarding',
          subtitle:
              'PMDC verification, profile, clinic, bank/wallet and availability.',
          icon: Icons.verified_user_rounded,
          color: AppColors.blue,
          blocks: [
            (
              'Checklist',
              [
                'PMDC number',
                'Education',
                'Experience',
                'Clinic locations',
                'Video slots',
                'Payout details',
              ],
            ),
          ],
        );
      case DoctorFeature.schedule:
        return const ModuleModel(
          title: 'Schedule',
          subtitle: 'Manage in-clinic and online slots.',
          icon: Icons.calendar_month_rounded,
          color: AppColors.blue,
          blocks: [
            (
              'Weekly Availability',
              [
                'Mon-Sat 09:00 AM - 01:00 PM clinic',
                'Daily 05:00 PM - 09:00 PM online',
              ],
            ),
            ('Controls', ['Add slot', 'Block date', 'Reschedule patients']),
          ],
        );
      case DoctorFeature.appointments:
        return const ModuleModel(
          title: 'Appointments',
          subtitle: 'Consults, queue, prescriptions and follow-ups.',
          icon: Icons.fact_check_rounded,
          color: AppColors.teal,
          blocks: [
            (
              'Today',
              [
                'Muhammad Ali - Video',
                'Sara Noor - Clinic',
                'Fatima Khan - Follow-up',
              ],
            ),
            ('States', ['Pending', 'Confirmed', 'Completed', 'No-show']),
          ],
        );
      case DoctorFeature.chat:
        return const ModuleModel(
          title: 'Patient Chat',
          subtitle: 'Secure chat with attachments and call actions.',
          icon: Icons.chat_rounded,
          color: AppColors.purple,
          blocks: [
            (
              'Conversations',
              [
                'Muhammad Ali - report uploaded',
                'Sara Noor - follow-up question',
              ],
            ),
            ('Tools', ['Attach file', 'Start video', 'Send prescription']),
          ],
        );
      case DoctorFeature.earnings:
        return const ModuleModel(
          title: 'Earnings',
          subtitle: 'Consult revenue, deductions, payout wallet and downloads.',
          icon: Icons.account_balance_wallet_rounded,
          color: AppColors.green,
          blocks: [
            (
              'Summary',
              ['This month PKR 248,000', 'Pending payout PKR 82,500'],
            ),
            ('Transactions', ['Video consult', 'Clinic consult', 'Follow-up']),
          ],
        );
      case DoctorFeature.reviews:
        return const ModuleModel(
          title: 'Reviews',
          subtitle: 'Patient feedback and satisfaction trends.',
          icon: Icons.star_rounded,
          color: AppColors.amber,
          blocks: [
            ('Ratings', ['4.9 average', '98% satisfaction', '521 reviews']),
            ('Recent', ['Very helpful consultation', 'Short wait time']),
          ],
        );
      case DoctorFeature.settings:
        return const ModuleModel(
          title: 'Settings',
          subtitle: 'Profile, availability, fees, notifications and payout.',
          icon: Icons.settings_rounded,
          color: AppColors.teal,
          blocks: [
            ('Profile', ['Bio', 'Services', 'Conditions treated']),
            (
              'Preferences',
              [
                'Notifications',
                'Teleconsult fee',
                'Clinic fee',
                'Mobile wallets',
              ],
            ),
          ],
        );
      case DoctorFeature.patientRecord:
        return const ModuleModel(
          title: 'Patient Record Viewer',
          subtitle:
              'Vitals, SOAP notes, EHR timeline, eRx, orders and file history.',
          icon: Icons.folder_shared_rounded,
          color: AppColors.blue,
          blocks: [
            (
              'Muhammad Ali',
              ['Age 42', 'Allergies: Penicillin', 'Vitals: BP 145/90'],
            ),
            (
              'Clinical Workspace',
              [
                'SOAP notes',
                'ICD-10 diagnosis',
                'CPOE orders',
                'ePrescription',
                'Follow-up plan',
              ],
            ),
          ],
        );
    }
  }
}

class AdminShell extends StatelessWidget {
  const AdminShell({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      title: title,
      subtitle: 'Research, AI analytics and enterprise operations',
      navTitle: 'Jalil Intelligence',
      navItems: const [
        NavItem(
          'Super Admin',
          Icons.dashboard_customize_rounded,
          '/admin/dashboard',
        ),
        NavItem('Health Insights', Icons.insights_rounded, '/admin/insights'),
        NavItem('HIS Dashboard', Icons.domain_rounded, '/admin/his'),
        NavItem('OPD Workspace', Icons.medical_services_rounded, '/admin/his'),
        NavItem('IPD / ADT', Icons.bed_rounded, '/admin/his'),
        NavItem('Emergency Triage', Icons.emergency_rounded, '/admin/his'),
        NavItem('Lab (LIS)', Icons.science_rounded, '/admin/lis'),
        NavItem('Radiology (RIS)', Icons.biotech_rounded, '/admin/ris'),
        NavItem('Pharmacy (PIS)', Icons.medication_rounded, '/admin/pis'),
        NavItem('Billing', Icons.receipt_long_rounded, '/admin/billing'),
        NavItem('Users', Icons.people_alt_rounded, '/admin/users'),
        NavItem('Catalog', Icons.inventory_2_rounded, '/admin/catalog'),
      ],
      child: child,
    );
  }
}

class DashboardShell extends StatelessWidget {
  const DashboardShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.navTitle,
    required this.navItems,
    required this.child,
  });

  final String title;
  final String subtitle;
  final String navTitle;
  final List<NavItem> navItems;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final desktop = width >= 900;
    final sidebar = _Sidebar(navTitle: navTitle, navItems: navItems);
    final content = Column(
      children: [
        Container(
          height: 68,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            children: [
              if (!desktop)
                Builder(
                  builder: (context) => IconButton(
                    onPressed: () => Scaffold.of(context).openDrawer(),
                    icon: const Icon(Icons.menu_rounded),
                  ),
                ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (!desktop)
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              const CircleAvatar(
                backgroundColor: AppColors.mint,
                child: Text(
                  'JK',
                  style: TextStyle(
                    color: AppColors.tealDark,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: child,
          ),
        ),
      ],
    );
    return Scaffold(
      drawer: desktop ? null : Drawer(child: SafeArea(child: sidebar)),
      body: SafeArea(
        child: Row(
          children: [
            if (desktop) SizedBox(width: 292, child: sidebar),
            Expanded(child: content),
          ],
        ),
      ),
    );
  }
}

class NavItem {
  const NavItem(this.label, this.icon, this.route);

  final String label;
  final IconData icon;
  final String route;
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({required this.navTitle, required this.navItems});

  final String navTitle;
  final List<NavItem> navItems;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.navy, Color(0xFF17313A), AppColors.tealDark],
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                const BrandMark(light: true),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    navTitle,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                for (final item in navItems)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: ListTile(
                      leading: Icon(
                        item.icon,
                        color: Colors.white.withAlpha(214),
                      ),
                      title: Text(
                        item.label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      onTap: () => go(context, item.route),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: AppButton(
              label: 'Public Web',
              icon: Icons.public_rounded,
              route: '/web',
              secondary: true,
            ),
          ),
        ],
      ),
    );
  }
}

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const ResponsiveGrid(
          minItemWidth: 220,
          aspectRatio: 1.55,
          children: [
            StatCard(
              label: 'Appointments today',
              value: '2,418',
              icon: Icons.calendar_month_rounded,
              change: '+18%',
            ),
            StatCard(
              label: 'Revenue',
              value: 'PKR 9.8M',
              icon: Icons.payments_rounded,
              change: '+11%',
              color: AppColors.green,
            ),
            StatCard(
              label: 'Active doctors',
              value: '12,048',
              icon: Icons.medical_services_rounded,
              change: '+92 new',
              color: AppColors.blue,
            ),
            StatCard(
              label: 'Pending reports',
              value: '184',
              icon: Icons.picture_as_pdf_rounded,
              change: '42 critical',
              color: AppColors.red,
            ),
          ],
        ),
        const SizedBox(height: 18),
        ResponsiveGrid(
          minItemWidth: 320,
          aspectRatio: 1.55,
          children: [
            DetailCard(
              title: 'Operations',
              lines: const [
                'Video consults 392',
                'Clinic visits 1,041',
                'Lab orders 812',
                'Medicine orders 429',
              ],
              action: () => go(context, '/admin/orders'),
            ),
            DetailCard(
              title: 'Controls',
              lines: const [
                'Role-based access',
                'Audit logs',
                'Catalog management',
                'Notification campaigns',
              ],
              action: () => go(context, '/admin/users'),
            ),
            DetailCard(
              title: 'Enterprise Modules',
              lines: const [
                'HIS unified patient view',
                'LIS sample tracking',
                'RIS DICOM/PACS',
                'PIS inventory',
              ],
              action: () => go(context, '/admin/his'),
            ),
          ],
        ),
      ],
    );
  }
}

enum AdminFeature {
  login,
  users,
  doctors,
  appointments,
  orders,
  payments,
  notifications,
  aiConfig,
  reports,
  catalog,
}

class AdminFeatureScreen extends StatelessWidget {
  const AdminFeatureScreen({super.key, required this.feature});

  final AdminFeature feature;

  @override
  Widget build(BuildContext context) {
    return ModulePage(model: _model(feature));
  }

  ModuleModel _model(AdminFeature feature) {
    switch (feature) {
      case AdminFeature.login:
        return const ModuleModel(
          title: 'Admin Login',
          subtitle: 'Secure access for operations and super admin.',
          icon: Icons.lock_rounded,
          color: AppColors.navy,
          blocks: [
            ('Security', ['OTP/MFA', 'Role verification', 'Audit trail']),
          ],
        );
      case AdminFeature.users:
        return const ModuleModel(
          title: 'User Management',
          subtitle:
              'Patients, doctors, staff, corporate users and role access.',
          icon: Icons.people_alt_rounded,
          color: AppColors.blue,
          blocks: [
            (
              'Users',
              [
                'Patients',
                'Doctors',
                'Receptionists',
                'Nurses',
                'Lab technicians',
                'Radiologists',
                'Pharmacists',
              ],
            ),
            (
              'Permissions',
              ['Role-based access', 'Department scope', 'Audit logs'],
            ),
          ],
        );
      case AdminFeature.doctors:
        return const ModuleModel(
          title: 'Doctor Management',
          subtitle:
              'Verification, profile approval, schedule, fees and status.',
          icon: Icons.medical_services_rounded,
          color: AppColors.teal,
          blocks: [
            (
              'Doctor Queue',
              ['PMDC verification', 'Documents pending', 'Profile approved'],
            ),
            (
              'Controls',
              ['Block/unblock', 'Set commission', 'Featured doctor'],
            ),
          ],
        );
      case AdminFeature.appointments:
        return const ModuleModel(
          title: 'Appointment Management',
          subtitle:
              'Online booking, walk-ins, reschedule, cancel and no-show handling.',
          icon: Icons.fact_check_rounded,
          color: AppColors.blue,
          blocks: [
            ('Queue', ['Online bookings', 'Walk-ins', 'Waiting room display']),
            ('Actions', ['Fast confirm', 'Reschedule', 'Cancel', 'Refund']),
          ],
        );
      case AdminFeature.orders:
        return const ModuleModel(
          title: 'Orders',
          subtitle: 'Lab, pharmacy, radiology and package order operations.',
          icon: Icons.shopping_bag_rounded,
          color: AppColors.green,
          blocks: [
            (
              'Order Types',
              [
                'Lab tests',
                'Medicine delivery',
                'Radiology booking',
                'Home sample',
              ],
            ),
            (
              'States',
              ['Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled'],
            ),
          ],
        );
      case AdminFeature.payments:
        return const ModuleModel(
          title: 'Payments',
          subtitle:
              'Invoices, receipts, refunds, wallet, online payments and settlements.',
          icon: Icons.payments_rounded,
          color: AppColors.green,
          blocks: [
            (
              'Methods',
              ['Wallet', 'Card', 'JazzCash', 'Easypaisa', 'Corporate billing'],
            ),
            ('Finance', ['Doctor share', 'Refunds', 'Revenue reports']),
          ],
        );
      case AdminFeature.notifications:
        return const ModuleModel(
          title: 'Notifications',
          subtitle:
              'Campaigns, reminders, critical alerts and report-ready messages.',
          icon: Icons.notifications_rounded,
          color: AppColors.purple,
          blocks: [
            ('Channels', ['SMS', 'Push', 'Email', 'WhatsApp-style alert']),
            (
              'Triggers',
              ['Appointment', 'Queue', 'Report ready', 'Prescription ready'],
            ),
          ],
        );
      case AdminFeature.aiConfig:
        return const ModuleModel(
          title: 'AI Configuration',
          subtitle:
              'Prompt, guardrails, symptom checker and next-best-action settings.',
          icon: Icons.psychology_rounded,
          color: AppColors.purple,
          blocks: [
            (
              'AI Tools',
              [
                'Symptom checker',
                'Urdu questionnaire',
                'No-show prediction',
                'Care gap detection',
              ],
            ),
            (
              'Safety',
              [
                'Emergency disclaimer',
                'Doctor escalation',
                'Audit of recommendations',
              ],
            ),
          ],
        );
      case AdminFeature.reports:
        return const ModuleModel(
          title: 'Reports',
          subtitle: 'Operational, finance, clinical and corporate reports.',
          icon: Icons.bar_chart_rounded,
          color: AppColors.blue,
          blocks: [
            (
              'Reports',
              [
                'Revenue',
                'Patient volume',
                'Doctor utilization',
                'Lab turnaround time',
                'Pharmacy stock risk',
              ],
            ),
          ],
        );
      case AdminFeature.catalog:
        return const ModuleModel(
          title: 'Catalog',
          subtitle: 'Specialties, services, lab tests, packages and medicines.',
          icon: Icons.inventory_2_rounded,
          color: AppColors.amber,
          blocks: [
            (
              'Catalogs',
              [
                'Doctors specialties',
                'Lab tests',
                'Radiology modalities',
                'Medicines',
                'Health packages',
              ],
            ),
            ('Controls', ['Pricing', 'Discounts', 'Availability']),
          ],
        );
    }
  }
}

enum EnterpriseModule { his, lis, ris, pis, billing, insights }

class EnterpriseModuleScreen extends StatelessWidget {
  const EnterpriseModuleScreen({super.key, required this.module});

  final EnterpriseModule module;

  @override
  Widget build(BuildContext context) {
    final model = _model(module);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ResponsiveGrid(
          minItemWidth: 220,
          aspectRatio: 1.55,
          children: [
            for (final stat in model.stats)
              StatCard(
                label: stat.$1,
                value: stat.$2,
                icon: stat.$3,
                change: stat.$4,
                color: stat.$5,
              ),
          ],
        ),
        const SizedBox(height: 18),
        ModulePage(model: model.module),
      ],
    );
  }

  EnterpriseModel _model(EnterpriseModule module) {
    switch (module) {
      case EnterpriseModule.his:
        return const EnterpriseModel(
          stats: [
            (
              'Active patients today',
              '1,284',
              Icons.people_alt_rounded,
              '+8%',
              AppColors.teal,
            ),
            ('Bed occupancy', '82%', Icons.bed_rounded, '+3%', AppColors.blue),
            (
              'OPD consults',
              '342',
              Icons.medical_services_rounded,
              '+12%',
              AppColors.purple,
            ),
            (
              'Pending bills',
              'PKR 4.8M',
              Icons.receipt_long_rounded,
              '-2%',
              AppColors.amber,
            ),
          ],
          module: ModuleModel(
            title: 'Hospital Information System',
            subtitle:
                'Unified patient view, OPD/IPD/ADT, emergency triage, CPOE, eRx, audit and department KPIs.',
            icon: Icons.domain_rounded,
            color: AppColors.navy,
            blocks: [
              (
                'Department snapshot',
                [
                  'Cardiology queue 14 - occupancy 88%',
                  'Pediatrics queue 22 - occupancy 76%',
                  'Emergency queue 8 - occupancy 95%',
                ],
              ),
              (
                'Clinical modules',
                [
                  'Patient registration with MRN',
                  'OPD workspace with SOAP notes',
                  'IPD admission/discharge/transfer',
                  'Emergency triage',
                  'Audit and compliance',
                ],
              ),
            ],
          ),
        );
      case EnterpriseModule.lis:
        return const EnterpriseModel(
          stats: [
            (
              'Orders today',
              '812',
              Icons.science_rounded,
              '+16%',
              AppColors.purple,
            ),
            (
              'Samples collected',
              '642',
              Icons.qr_code_rounded,
              '+8%',
              AppColors.teal,
            ),
            (
              'Avg TAT',
              '4.2 hrs',
              Icons.timer_rounded,
              '-14%',
              AppColors.green,
            ),
            (
              'Critical results',
              '9',
              Icons.warning_rounded,
              'Needs action',
              AppColors.red,
            ),
          ],
          module: ModuleModel(
            title: 'Laboratory Information System',
            subtitle:
                'Test order, sample collection, barcode, result entry, verification and online report publishing.',
            icon: Icons.science_rounded,
            color: AppColors.purple,
            blocks: [
              (
                'Workflow',
                [
                  'Order received',
                  'Barcode label generated',
                  'Sample collected',
                  'Analyzer integration HL7 stream',
                  'Pathologist verification',
                  'Report ready notification',
                ],
              ),
              (
                'Report tools',
                [
                  'PDF with QR',
                  'Abnormal flags',
                  'Share with doctor',
                  'Download history',
                ],
              ),
            ],
          ),
        );
      case EnterpriseModule.ris:
        return const EnterpriseModel(
          stats: [
            (
              'Studies today',
              '126',
              Icons.biotech_rounded,
              '+9%',
              AppColors.blue,
            ),
            (
              'STAT queue',
              '7',
              Icons.priority_high_rounded,
              '2 critical',
              AppColors.red,
            ),
            (
              'Reading',
              '34',
              Icons.visibility_rounded,
              'In progress',
              AppColors.purple,
            ),
            (
              'Reported',
              '82',
              Icons.check_circle_rounded,
              '+12%',
              AppColors.green,
            ),
          ],
          module: ModuleModel(
            title: 'Radiology Information System',
            subtitle:
                'Diagnostic booking, modality worklist, DICOM/PACS placeholder, templates and radiologist approval.',
            icon: Icons.biotech_rounded,
            color: AppColors.blue,
            blocks: [
              (
                'RIS Worklist',
                [
                  'MRI Brain Plain - Reading',
                  'CT Chest with Contrast - Acquired',
                  'USG Abdomen - Reported',
                ],
              ),
              (
                'DICOM/PACS',
                [
                  'Side-by-side studies',
                  'Critical alert',
                  'Report templates',
                  'Radiologist sign-off',
                ],
              ),
            ],
          ),
        );
      case EnterpriseModule.pis:
        return const EnterpriseModel(
          stats: [
            (
              'eRx queue',
              '238',
              Icons.receipt_long_rounded,
              '+11%',
              AppColors.green,
            ),
            (
              'Low stock',
              '17',
              Icons.inventory_2_rounded,
              'Reorder',
              AppColors.amber,
            ),
            (
              'Expiry risk',
              '8',
              Icons.warning_rounded,
              'This week',
              AppColors.red,
            ),
            (
              'Delivered',
              '429',
              Icons.local_shipping_rounded,
              '+15%',
              AppColors.blue,
            ),
          ],
          module: ModuleModel(
            title: 'Pharmacy Information System',
            subtitle:
                'eRx queue, dispensing, inventory, stock alerts, expiry tracking and delivery orders.',
            icon: Icons.medication_rounded,
            color: AppColors.green,
            blocks: [
              (
                'Pharmacy queue',
                [
                  'Prescription verification',
                  'Medicine substitution',
                  'Dispensing',
                  'Rider assignment',
                ],
              ),
              (
                'Inventory',
                [
                  'Stock threshold',
                  'Expiry tracking',
                  'Supplier reorder',
                  'Batch history',
                ],
              ),
            ],
          ),
        );
      case EnterpriseModule.billing:
        return const EnterpriseModel(
          stats: [
            (
              'Revenue',
              'PKR 9.8M',
              Icons.payments_rounded,
              '+11%',
              AppColors.green,
            ),
            (
              'Outstanding',
              'PKR 4.8M',
              Icons.account_balance_wallet_rounded,
              '-2%',
              AppColors.amber,
            ),
            (
              'Refunds',
              'PKR 412K',
              Icons.refresh_rounded,
              'Processing',
              AppColors.blue,
            ),
            (
              'Corporate',
              'PKR 2.1M',
              Icons.business_rounded,
              '+7%',
              AppColors.purple,
            ),
          ],
          module: ModuleModel(
            title: 'Billing & Finance',
            subtitle:
                'Invoices, payment receipts, refunds, wallet, doctor share, insurance/company billing and revenue reports.',
            icon: Icons.receipt_long_rounded,
            color: AppColors.green,
            blocks: [
              (
                'Invoices',
                [
                  'OPD invoice',
                  'Lab package invoice',
                  'Pharmacy order receipt',
                ],
              ),
              (
                'Finance controls',
                [
                  'Refund processing',
                  'Doctor share',
                  'Corporate billing',
                  'Revenue forecast',
                ],
              ),
            ],
          ),
        );
      case EnterpriseModule.insights:
        return const EnterpriseModel(
          stats: [
            (
              'Virtual care adoption',
              '38%',
              Icons.videocam_rounded,
              '+6% MoM',
              AppColors.teal,
            ),
            (
              'Patient engagement',
              '46%',
              Icons.favorite_rounded,
              '+3% MoM',
              AppColors.pink,
            ),
            (
              'Doctor utilization',
              '74%',
              Icons.medical_services_rounded,
              '+2%',
              AppColors.blue,
            ),
            (
              'Avg lab TAT',
              '4.2 hrs',
              Icons.timer_rounded,
              '-14%',
              AppColors.green,
            ),
          ],
          module: ModuleModel(
            title: 'Health Insights',
            subtitle:
                'IDC-style analytics for population health, AI next-best action, no-show risk and care gaps.',
            icon: Icons.insights_rounded,
            color: AppColors.purple,
            blocks: [
              (
                'AI next-best actions',
                [
                  'Predicted no-show: 12 appointments today',
                  '184 diabetic patients overdue for HbA1c',
                  'Lab TAT improved 14% in Karachi',
                ],
              ),
              (
                'Analytics',
                [
                  'Population health',
                  'Chronic disease tracking',
                  'Revenue forecasting',
                  'Patient engagement',
                  'Virtual care adoption',
                ],
              ),
            ],
          ),
        );
    }
  }
}

class EnterpriseModel {
  const EnterpriseModel({required this.stats, required this.module});

  final List<(String, String, IconData, String?, Color)> stats;
  final ModuleModel module;
}

class ModulePage extends StatelessWidget {
  const ModulePage({super.key, required this.model});

  final ModuleModel model;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: model.color.withAlpha(22),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: model.color.withAlpha(42)),
          ),
          child: Row(
            children: [
              IconBubble(icon: model.icon, color: model.color),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.title,
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      context.tr(model.subtitle),
                      style: const TextStyle(
                        color: AppColors.muted,
                        height: 1.45,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        ResponsiveGrid(
          minItemWidth: 340,
          aspectRatio: 1.25,
          children: [
            for (final block in model.blocks)
              DetailCard(title: block.$1, lines: block.$2),
          ],
        ),
        const SizedBox(height: 18),
        const WorkflowStatesCard(),
      ],
    );
  }
}

class ModuleModel {
  const ModuleModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.blocks,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<(String, List<String>)> blocks;
}

class DetailCard extends StatelessWidget {
  const DetailCard({
    super.key,
    required this.title,
    required this.lines,
    this.action,
  });

  final String title;
  final List<String> lines;
  final VoidCallback? action;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: action,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final tight =
                constraints.maxHeight < 260 || constraints.maxWidth < 380;
            final visibleLines = tight ? lines.take(3) : lines;
            return Padding(
              padding: EdgeInsets.all(tight ? 14 : 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr(title),
                    style: TextStyle(
                      fontSize: tight ? 16 : 18,
                      fontWeight: FontWeight.w900,
                    ),
                    maxLines: tight ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: tight ? 8 : 12),
                  for (final line in visibleLines)
                    Padding(
                      padding: EdgeInsets.only(bottom: tight ? 6 : 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.green,
                            size: tight ? 16 : 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              context.tr(line),
                              style: TextStyle(
                                color: AppColors.muted,
                                fontSize: tight ? 13 : 14,
                              ),
                              maxLines: tight ? 1 : 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (action != null) ...[
                    const Spacer(),
                    const Align(
                      alignment: Alignment.bottomRight,
                      child: Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.teal,
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class WorkflowStatesCard extends StatelessWidget {
  const WorkflowStatesCard({super.key});

  @override
  Widget build(BuildContext context) {
    const states = [
      'Loading',
      'Empty',
      'Error',
      'Offline',
      'Payment success',
      'Payment failed',
      'Confirmed',
      'Cancelled',
      'Refund processing',
      'Report pending',
      'Report ready',
      'Critical alert',
      'Prescription ready',
      'Out of stock',
      'Permission denied',
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Included UI states',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final state in states)
                  Pill(
                    state,
                    color: state.contains('Error') || state.contains('Critical')
                        ? AppColors.red
                        : AppColors.teal,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
