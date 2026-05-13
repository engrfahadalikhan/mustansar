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

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 18),
        const BrandMark(),
        const SizedBox(height: 28),
        Text(
          context.tr('Welcome back'),
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 8),
        Text(
          context.tr(
            'Login with phone OTP to manage appointments, reports, prescriptions, and family members.',
          ),
          style: const TextStyle(color: AppColors.muted, height: 1.45),
        ),
        const SizedBox(height: 20),
        TextFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.phone_rounded),
            hintText: '+92 300 1234567',
          ),
        ),
        const SizedBox(height: 14),
        AppButton(label: 'Send OTP', route: '/otp'),
        const SizedBox(height: 12),
        AppButton(label: 'Continue as guest', secondary: true, route: '/home'),
      ],
    );
  }
}

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.tr('Enter the 6-digit code sent to your phone.'),
          style: const TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            for (var i = 0; i < 6; i++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: TextFormField(
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    decoration: const InputDecoration(counterText: ''),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 20),
        AppButton(label: 'Verify & Continue', route: '/profile-setup'),
        TextButton(onPressed: () {}, child: Text(context.tr('Resend code'))),
      ],
    );
  }
}

enum PatientFormKind { profileSetup, dependent }

class PatientFormScreen extends StatelessWidget {
  const PatientFormScreen({super.key, required this.kind});

  final PatientFormKind kind;

  @override
  Widget build(BuildContext context) {
    final dependent = kind == PatientFormKind.dependent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.tr(
            dependent ? 'Add a family member' : 'Complete your profile',
          ),
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.person_rounded),
            hintText: context.tr(dependent ? 'Dependent name' : 'Full name'),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.badge_rounded),
            hintText: context.tr('CNIC / Passport optional'),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.cake_rounded),
            hintText: context.tr('Age'),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.location_on_rounded),
            hintText: context.tr('City'),
          ),
        ),
        const SizedBox(height: 18),
        AppButton(
          label: dependent ? 'Save Dependent' : 'Create Profile',
          route: dependent ? '/profile' : '/home',
        ),
      ],
    );
  }
}
