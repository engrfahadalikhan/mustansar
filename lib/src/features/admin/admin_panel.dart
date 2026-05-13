import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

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
                'Guided questionnaire',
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
