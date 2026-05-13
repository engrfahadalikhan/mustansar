import 'package:flutter/material.dart';
import 'package:shared_utils/shared_utils.dart';
import 'package:ui_kit/ui_kit.dart';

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
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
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
                                title: Text(context.tr('Open Patient App')),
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
                      spacing: 10,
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
                    label: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('EN'),
                        Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () => go(context, '/home'),
                    child: Text(context.tr('Open Patient App')),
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
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 28,
            children: [
              SizedBox(
                width: 285,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BrandMark(light: true),
                    const SizedBox(height: 22),
                    Text(
                      context.tr(
                        "Pakistan's trusted digital front door to verified healthcare.",
                      ),
                      style: const TextStyle(
                        color: Colors.white70,
                        height: 1.6,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              _footerColumn(context, 'Patients', [
                ('Find a Doctor', '/web/doctors'),
                ('Book a Test', '/web/labs'),
                ('Online Reports', '/web/online-reports'),
                ('Medicines', '/web/medicines'),
              ]),
              _footerColumn(context, 'Business', [
                ('Corporate Screening', '/web/corporate'),
                ('Join as Provider', '/web/join-doctor'),
                ('Enterprise HIS', '/admin/his'),
                ('Analytics', '/admin/insights'),
              ]),
              _footerColumn(context, 'Company', [
                ('About', '/web/health-hub'),
                ('Privacy & Consent', '/web/corporate'),
                ('Health Plans', '/web/health-plans'),
                ('Ask Doctor', '/web/ask-doctor'),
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
            color: AppColors.heroBg,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1400),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 38,
                    vertical: 120,
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final wide = constraints.maxWidth > 760;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Pill(
                            '12,000+ PMDC-verified providers',
                            color: AppColors.teal,
                            icon: Icons.verified_user_rounded,
                          ),
                          const SizedBox(height: 32),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 980),
                            child: RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  color: AppColors.ink,
                                  fontSize: wide ? 58 : 38,
                                  height: 1.28,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0,
                                ),
                                children: const [
                                  TextSpan(text: "Pakistan's trusted "),
                                  TextSpan(
                                    text: 'digital front door',
                                    style: TextStyle(color: AppColors.teal),
                                  ),
                                  TextSpan(text: ' to healthcare'),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 920),
                            child: Text(
                              context.tr(
                                'Find verified doctors, book lab and radiology tests, order authentic medicines, and access your reports - all in one place.',
                              ),
                              style: const TextStyle(
                                fontSize: 22,
                                color: AppColors.muted,
                                height: 1.55,
                              ),
                            ),
                          ),
                          const SizedBox(height: 40),
                          const HeroSearchCard(),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1440),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(32, 64, 32, 26),
                child: ResponsiveGrid(
                  minItemWidth: 360,
                  aspectRatio: 1.68,
                  spacing: 20,
                  children: [
                    for (final item in quickActions) FeatureCard(item: item),
                  ],
                ),
              ),
            ),
          ),
          PageSection(
            title: 'Find by specialty',
            subtitle: 'Top specialties consulted on MediVerse',
            trailing: AppButton(
              label: 'See all',
              icon: Icons.chevron_right_rounded,
              secondary: true,
              route: '/web/doctors',
            ),
            child: ResponsiveGrid(
              minItemWidth: 240,
              aspectRatio: 1.35,
              spacing: 16,
              children: [
                for (final item in specialties) MiniFeatureTile(item: item),
              ],
            ),
          ),
          PageSection(
            title: 'Browse by symptom or condition',
            subtitle: 'Get matched to the right specialist',
            child: ResponsiveGrid(
              minItemWidth: 250,
              aspectRatio: 3.05,
              spacing: 16,
              children: [
                for (final item in symptoms) SoftActionTile(item: item),
              ],
            ),
          ),
          const TrustStrip(),
          PageSection(
            title: 'Popular health packages',
            trailing: AppButton(
              label: 'View all',
              icon: Icons.chevron_right_rounded,
              secondary: true,
              route: '/web/labs',
            ),
            child: ResponsiveGrid(
              minItemWidth: 360,
              aspectRatio: .68,
              spacing: 20,
              children: [
                for (final offer in healthPackageOffers)
                  PackageCard(offer: offer),
              ],
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1440),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(32, 22, 32, 44),
                child: ResponsiveGrid(
                  minItemWidth: 270,
                  aspectRatio: 1.28,
                  spacing: 16,
                  children: const [
                    PlatformCard(
                      title: 'Patient Mobile App',
                      subtitle: 'Full booking, records, AI guidance',
                      route: '/home',
                      colors: [AppColors.aqua, AppColors.teal],
                    ),
                    PlatformCard(
                      title: 'Doctor Console',
                      subtitle: 'Schedule, queue, eRx, earnings',
                      route: '/doctor/dashboard',
                      colors: [Color(0xFF3278FF), Color(0xFF5B3DF5)],
                    ),
                    PlatformCard(
                      title: 'Operations Admin',
                      subtitle: 'Users, doctors, orders, payments',
                      route: '/admin/dashboard',
                      colors: [Color(0xFF8B3BFF), Color(0xFFD100D6)],
                    ),
                    PlatformCard(
                      title: 'Enterprise HIS',
                      subtitle: 'HIS - LIS - RIS - PIS - Billing - AI',
                      route: '/admin/his',
                      colors: [AppColors.navy, Color(0xFF1E2C44)],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const WebCtaPanels(),
        ],
      ),
    );
  }
}

class HeroSearchCard extends StatelessWidget {
  const HeroSearchCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 960),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stacked = constraints.maxWidth < 680;
          final cityField = SizedBox(
            width: stacked ? double.infinity : 240,
            child: DropdownButtonFormField<String>(
              isExpanded: true,
              initialValue: 'Lahore',
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.location_on_outlined),
                hintText: 'City',
              ),
              items: [
                for (final city in cities)
                  DropdownMenuItem(value: city, child: Text(city)),
              ],
              onChanged: (_) {},
            ),
          );
          final searchField = TextFormField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search_rounded),
              hintText:
                  'Doctor, specialty, symptom, hospital, test or medicine',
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
                    const SizedBox(height: 10),
                    searchField,
                    const SizedBox(height: 10),
                    button,
                  ],
                )
              : Row(
                  children: [
                    cityField,
                    const SizedBox(width: 14),
                    Expanded(child: searchField),
                    const SizedBox(width: 14),
                    button,
                  ],
                );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 22,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: fields,
              ),
              const SizedBox(height: 18),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: [
                  const Text(
                    'Popular:',
                    style: TextStyle(
                      color: AppColors.muted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  for (final city in cities.take(5))
                    ActionChip(
                      label: Text(city),
                      side: const BorderSide(color: AppColors.borderStrong),
                      backgroundColor: Colors.white,
                      onPressed: () => go(context, '/web/doctors'),
                    ),
                ],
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
                      context.tr('MediVerse care intelligence'),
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
      ('4.8★', 'Average rating'),
    ];
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [AppColors.teal, AppColors.sapphire],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 46),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: ResponsiveGrid(
            minItemWidth: 220,
            aspectRatio: 1.55,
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
                        fontSize: 36,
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

const healthPackageOffers = [
  HealthPackageOffer(
    badge: 'Best Seller',
    title: 'Comprehensive Wellness',
    tests: '42 tests included',
    price: 'PKR 8,499',
    oldPrice: 'PKR 14,200',
    route: '/web/labs',
  ),
  HealthPackageOffer(
    badge: 'Most Booked',
    title: 'Diabetes Care Profile',
    tests: '12 tests included',
    price: 'PKR 3,200',
    oldPrice: 'PKR 5,400',
    route: '/web/labs',
  ),
  HealthPackageOffer(
    badge: 'Couple',
    title: 'Pre-Marital Screening',
    tests: '18 tests included',
    price: 'PKR 5,999',
    oldPrice: 'PKR 9,800',
    route: '/web/labs',
  ),
];

class HealthPackageOffer {
  const HealthPackageOffer({
    required this.badge,
    required this.title,
    required this.tests,
    required this.price,
    required this.oldPrice,
    required this.route,
  });

  final String badge;
  final String title;
  final String tests;
  final String price;
  final String oldPrice;
  final String route;
}

class PackageCard extends StatelessWidget {
  const PackageCard({super.key, required this.offer});

  final HealthPackageOffer offer;

  @override
  Widget build(BuildContext context) {
    return CrystalPanel(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Pill(offer.badge, color: AppColors.amber),
          const Spacer(),
          Text(
            context.tr(offer.title),
            style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 26),
          Text(
            '${offer.tests} - Home sample available',
            style: const TextStyle(color: AppColors.muted, fontSize: 16),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 34),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 10,
            runSpacing: 4,
            children: [
              Text(
                offer.price,
                style: const TextStyle(
                  color: AppColors.tealDark,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                offer.oldPrice,
                style: const TextStyle(
                  color: Color(0xFF9AAAC0),
                  decoration: TextDecoration.lineThrough,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 34),
          SizedBox(
            width: double.infinity,
            child: AppButton(label: 'Book Now', route: offer.route),
          ),
        ],
      ),
    );
  }
}

class WebCtaPanels extends StatelessWidget {
  const WebCtaPanels({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1440),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 26, 24, 180),
          child: ResponsiveGrid(
            minItemWidth: 520,
            aspectRatio: .78,
            spacing: 20,
            children: const [
              _MarketingCtaCard(
                badge: 'For Businesses',
                title: 'Corporate Health Screening',
                subtitle:
                    'Pre-employment screenings, annual checkups, and customized packages for your team.',
                button: 'Talk to sales',
                route: '/web/corporate',
                background: AppColors.heroBg,
                accent: AppColors.teal,
              ),
              _MarketingCtaCard(
                badge: 'AI Insights',
                title: 'Check your symptoms with AI',
                subtitle:
                    'Get an instant triage suggestion and the right specialist match.',
                button: 'Start now',
                route: '/ai-symptom-checker',
                background: AppColors.violetSoft,
                accent: AppColors.iris,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MarketingCtaCard extends StatelessWidget {
  const _MarketingCtaCard({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.button,
    required this.route,
    required this.background,
    required this.accent,
  });

  final String badge;
  final String title;
  final String subtitle;
  final String button;
  final String route;
  final Color background;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Pill(
            badge,
            color: accent,
            icon: badge.contains('AI') ? Icons.auto_awesome_rounded : null,
          ),
          const Spacer(),
          Text(
            context.tr(title),
            style: const TextStyle(
              color: AppColors.ink,
              fontSize: 28,
              fontWeight: FontWeight.w900,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 28),
          Text(
            context.tr(subtitle),
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 20,
              height: 1.45,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: AppButton(label: button, route: route),
          ),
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
