import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shared_utils/shared_utils.dart';
import 'package:ui_kit/ui_kit.dart';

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
                        height: 56,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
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
                                  fontSize: 17,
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
                          padding: const EdgeInsets.all(12),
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
          padding: const EdgeInsets.all(16),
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
                offset: Offset(0, 8),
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
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                context.tr(
                  'Pakistan Telehealth is ready for your next care step.',
                ),
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          decoration: InputDecoration(
            isDense: true,
            prefixIcon: const Icon(Icons.search_rounded),
            hintText: context.tr(
              'Search doctors, specialties, tests, medicines...',
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          color: const Color(0xFFFFFBEB),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: Color(0xFFFDE68A)),
          ),
          child: ListTile(
            dense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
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
        const SizedBox(height: 14),
        Text(
          context.tr('Quick Actions'),
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth < 350 ? 3 : 4;
            return GridView.count(
              crossAxisCount: columns,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: .9,
              children: [
                for (final item in mobileActions) MobileActionTile(item: item),
              ],
            );
          },
        ),
        const SizedBox(height: 14),
        const AppointmentSummaryCard(),
        const SizedBox(height: 14),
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
    return CrystalPanel(
      onTap: item.route == null ? null : () => go(context, item.route!),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ServiceAssetIcon(
            title: item.title,
            fallbackIcon: item.icon,
            color: item.color,
            size: 32,
            soft: true,
          ),
          const SizedBox(height: 4),
          Text(
            context.tr(item.title),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w900,
              height: 1.08,
            ),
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
        padding: const EdgeInsets.all(12),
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
            const SizedBox(height: 10),
            DoctorCard(doctor: doctors.first, compact: true),
            const SizedBox(height: 10),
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
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = constraints.maxWidth < 340
                ? constraints.maxWidth
                : (constraints.maxWidth - 10) / 2;
            return Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                PromoCard(
                  width: cardWidth,
                  title: 'Free Home Sample Collection',
                  code: 'LABFREE',
                  color: AppColors.purple,
                ),
                PromoCard(
                  width: cardWidth,
                  title: '20% OFF on Medicines',
                  code: 'MEDS20',
                  color: AppColors.blue,
                ),
              ],
            );
          },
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
    this.width = 172,
  });

  final String title;
  final String code;
  final Color color;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(12),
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
              fontSize: 13,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(code, style: const TextStyle(color: Colors.white70)),
        ],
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
            'Supports a guided symptom questionnaire',
          ],
        ),
        AppButton(
          label: 'Guided Questionnaire',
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
