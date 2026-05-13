import 'package:flutter/widgets.dart';

import 'app_constants.dart';
import 'app_settings.dart';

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
