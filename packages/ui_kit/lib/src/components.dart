import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shared_utils/shared_utils.dart';

import 'action_item.dart';
import 'app_colors.dart';
import 'navigation.dart';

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
            blurRadius: 18,
            offset: Offset(0, 8),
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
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
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 36),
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
                          fontSize: 28,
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
                            fontSize: 16,
                          ),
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
      padding: EdgeInsets.all(dense ? 18 : 26),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tight =
              constraints.maxHeight < 150 || constraints.maxWidth < 175;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconBubble(
                icon: item.icon,
                color: item.color,
                size: tight ? 36 : (dense ? 42 : 60),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr(item.title),
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: tight ? 15 : (dense ? 16 : 21),
                      color: AppColors.ink,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (!tight) ...[
                    const SizedBox(height: 10),
                    Text(
                      context.tr(item.subtitle),
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 16,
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
      padding: const EdgeInsets.all(18),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconBubble(icon: item.icon, color: item.color, size: 50, soft: true),
          const SizedBox(height: 14),
          Text(
            context.tr(item.title),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
              fontSize: 16,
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
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          IconBubble(icon: item.icon, color: item.color, size: 46, soft: true),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              context.tr(item.title),
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                color: AppColors.ink,
                fontSize: 16,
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
        padding: const EdgeInsets.all(24),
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
                fontSize: 20,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              context.tr(subtitle),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 18),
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
