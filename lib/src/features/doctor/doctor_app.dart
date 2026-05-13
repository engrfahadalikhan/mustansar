import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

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
