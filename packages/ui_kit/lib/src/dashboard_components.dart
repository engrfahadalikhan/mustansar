import 'package:flutter/material.dart';
import 'package:shared_utils/shared_utils.dart';

import 'app_colors.dart';
import 'components.dart';
import 'navigation.dart';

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
          padding: const EdgeInsets.symmetric(horizontal: 24),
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
      backgroundColor: AppColors.surfaceWarm,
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
      decoration: const BoxDecoration(color: AppColors.navy),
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

class ModulePage extends StatelessWidget {
  const ModulePage({super.key, required this.model});

  final ModuleModel model;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CrystalPanel(
          accent: model.color,
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              IconBubble(icon: model.icon, color: model.color),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      context.tr(model.subtitle),
                      style: const TextStyle(
                        color: AppColors.muted,
                        height: 1.45,
                        fontSize: 15,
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
    return CrystalPanel(
      onTap: action,
      padding: EdgeInsets.zero,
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
