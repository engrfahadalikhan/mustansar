import 'package:flutter/material.dart';
import 'package:shared_utils/shared_utils.dart';
import 'package:ui_kit/ui_kit.dart';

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
              subtitle: 'Clean digital healthcare for Pakistan',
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
