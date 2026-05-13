import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_utils/shared_utils.dart';

import 'action_item.dart';
import 'app_colors.dart';
import 'navigation.dart';

const _serviceIconAssets = <String, String>{
  'Find Doctor': 'assets/icons/find_doctor.svg',
  'Find Doctors': 'assets/icons/find_doctor.svg',
  'Video Consultation': 'assets/icons/video_consultation.svg',
  'In-clinic Visit': 'assets/icons/clinic_visit.svg',
  'Appointments': 'assets/icons/appointments.svg',
  'Lab Tests': 'assets/icons/lab_tests.svg',
  'Labs': 'assets/icons/lab_tests.svg',
  'Radiology': 'assets/icons/radiology.svg',
  'Medicine Delivery': 'assets/icons/medicines.svg',
  'Medicines': 'assets/icons/medicines.svg',
  'Pharmacy': 'assets/icons/pharmacy.svg',
  'Health Hub': 'assets/icons/health_hub.svg',
  'Hospitals': 'assets/icons/hospitals.svg',
  'Home Sample': 'assets/icons/home_sample.svg',
  'Health Plans': 'assets/icons/health_plans.svg',
  'Ask Doctor': 'assets/icons/ask_doctor.svg',
  'Records': 'assets/icons/records.svg',
  'Wallet': 'assets/icons/wallet.svg',
  'Emergency': 'assets/icons/emergency.svg',
  'AI Symptom': 'assets/icons/ai_symptom.svg',
  'Weight Loss Clinic': 'assets/icons/weight_loss.svg',
  'Instant Doctor': 'assets/icons/instant_doctor.svg',
};

String? serviceIconAssetFor(String title) => _serviceIconAssets[title];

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
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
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
            color: AppColors.aqua,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.favorite_rounded,
            color: Colors.white,
            size: 25,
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
                    color: light ? Colors.white : AppColors.tealDark,
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                    height: 1.05,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  context.tr(kAppOwner),
                  style: TextStyle(
                    color: light ? Colors.white70 : AppColors.muted,
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                    letterSpacing: 1.2,
                    height: 1.15,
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
      return OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.tealDark,
          side: const BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: handler,
        child: child,
      );
    }
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.teal,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
    this.minItemWidth = 220,
    this.aspectRatio = 1.8,
    this.spacing = 12,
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
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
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
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: AppColors.ink,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 5),
                        Text(
                          context.tr(subtitle!),
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
            const SizedBox(height: 12),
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
      padding: EdgeInsets.all(dense ? 14 : 18),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tight =
              constraints.maxHeight < 138 || constraints.maxWidth < 180;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ServiceAssetIcon(
                title: item.title,
                fallbackIcon: item.icon,
                color: item.color,
                size: tight ? 34 : (dense ? 40 : 48),
              ),
              SizedBox(height: tight ? 8 : 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr(item.title),
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: tight ? 14 : (dense ? 15 : 18),
                      color: AppColors.ink,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (!tight) ...[
                    const SizedBox(height: 5),
                    Text(
                      context.tr(item.subtitle),
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: dense ? 12 : 13,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class MiniFeatureTile extends StatelessWidget {
  const MiniFeatureTile({super.key, required this.item});

  final ActionItem item;

  @override
  Widget build(BuildContext context) {
    return CrystalPanel(
      onTap: item.route == null ? null : () => go(context, item.route!),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ServiceAssetIcon(
            title: item.title,
            fallbackIcon: item.icon,
            color: item.color,
            size: 40,
            soft: true,
          ),
          const SizedBox(height: 8),
          Text(
            context.tr(item.title),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
              fontSize: 13,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class SoftActionTile extends StatelessWidget {
  const SoftActionTile({super.key, required this.item});

  final ActionItem item;

  @override
  Widget build(BuildContext context) {
    return CrystalPanel(
      onTap: item.route == null ? null : () => go(context, item.route!),
      padding: const EdgeInsets.all(11),
      child: Row(
        children: [
          ServiceAssetIcon(
            title: item.title,
            fallbackIcon: item.icon,
            color: item.color,
            size: 34,
            soft: true,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.tr(item.title),
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                color: AppColors.ink,
                fontSize: 13,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class PlatformCard extends StatelessWidget {
  const PlatformCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.route,
    required this.colors,
  });

  final String title;
  final String subtitle;
  final String route;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => go(context, route),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              context.tr(title),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 17,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            Text(
              context.tr(subtitle),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            const Text(
              'Open ->',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceAssetIcon extends StatelessWidget {
  const ServiceAssetIcon({
    super.key,
    required this.title,
    required this.fallbackIcon,
    required this.color,
    this.size = 42,
    this.soft = false,
  });

  final String title;
  final IconData fallbackIcon;
  final Color color;
  final double size;
  final bool soft;

  @override
  Widget build(BuildContext context) {
    final asset = serviceIconAssetFor(title);
    final background = Color.alphaBlend(color.withAlpha(18), Colors.white);
    final borderColor = color.withAlpha(30);
    if (asset == null) {
      return IconBubble(
        icon: fallbackIcon,
        color: color,
        size: size,
        soft: soft,
      );
    }
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Padding(
        padding: EdgeInsets.all(math.max(3, size * .1)),
        child: SvgPicture.asset(asset, package: 'ui_kit', fit: BoxFit.contain),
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
    this.soft = false,
  });

  final IconData icon;
  final Color color;
  final double size;
  final bool soft;

  @override
  Widget build(BuildContext context) {
    final softColor = Color.alphaBlend(color.withAlpha(22), Colors.white);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: soft ? softColor : null,
        gradient: soft
            ? null
            : LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [color, Color.alphaBlend(Colors.black26, color)],
              ),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: soft ? Colors.transparent : color),
      ),
      child: Icon(icon, color: soft ? color : Colors.white, size: size * .52),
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Color.alphaBlend(color.withAlpha(18), Colors.white),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withAlpha(24)),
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
