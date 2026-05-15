import 'package:appointments_module/appointments_module.dart';
import 'package:auth_module/auth_module.dart';
import 'package:flutter/material.dart';
import 'package:shared_utils/shared_utils.dart';

import '../features/admin/admin_panel.dart';
import '../features/doctor/doctor_app.dart';
import '../features/patient/patient_app.dart';
import '../features/web/web_portal.dart';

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
          title: 'Guided Questionnaire',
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
