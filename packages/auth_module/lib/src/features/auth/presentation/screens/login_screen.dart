import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_utils/shared_utils.dart';
import 'package:ui_kit/ui_kit.dart';

import '../providers/auth_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _nameController = TextEditingController(text: 'Muhammad Ali');
  final _emailController = TextEditingController(text: 'patient@example.com');
  final _passwordController = TextEditingController(text: 'telehealth123');
  bool _register = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final role = ref.watch(selectedAuthRoleProvider);
    final state = ref.watch(authControllerProvider);
    ref.listen(authControllerProvider, (previous, next) {
      next.whenOrNull(
        data: (user) {
          if (user == null) return;
          final route = switch (user.role) {
            UserRole.patient => '/profile-setup',
            UserRole.doctor => '/doctor/onboarding',
            UserRole.admin => '/admin/dashboard',
          };
          go(context, route);
        },
      );
    });
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 18),
        const BrandMark(),
        const SizedBox(height: 28),
        Text(
          context.tr(_register ? 'Create account' : 'Welcome back'),
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 8),
        Text(
          context.tr(
            'Login with Firebase Auth to manage appointments, reports, prescriptions, and family members.',
          ),
          style: const TextStyle(color: AppColors.muted, height: 1.45),
        ),
        const SizedBox(height: 20),
        SegmentedButton<UserRole>(
          segments: const [
            ButtonSegment(value: UserRole.patient, label: Text('Patient')),
            ButtonSegment(value: UserRole.doctor, label: Text('Doctor')),
            ButtonSegment(value: UserRole.admin, label: Text('Admin')),
          ],
          selected: {role},
          onSelectionChanged: (selection) {
            ref.read(selectedAuthRoleProvider.notifier).state = selection.first;
          },
        ),
        const SizedBox(height: 14),
        if (_register)
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.person_rounded),
              hintText: 'Full name',
            ),
          ),
        if (_register) const SizedBox(height: 12),
        TextFormField(
          controller: _emailController,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.email_rounded),
            hintText: 'email@example.com',
          ),
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _passwordController,
          obscureText: true,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.lock_rounded),
            hintText: 'Password',
          ),
        ),
        const SizedBox(height: 14),
        AppButton(
          label: state.isLoading
              ? 'Please wait...'
              : _register
              ? 'Create account'
              : 'Login',
          onTap: state.isLoading ? null : _submit,
        ),
        TextButton(
          onPressed: () => setState(() => _register = !_register),
          child: Text(
            _register ? 'I already have an account' : 'Create account',
          ),
        ),
        state.when(
          data: (_) => const SizedBox.shrink(),
          loading: () => const LinearProgressIndicator(),
          error: (error, stackTrace) => Text(
            error.toString(),
            style: const TextStyle(color: AppColors.red),
          ),
        ),
      ],
    );
  }

  Future<void> _submit() {
    if (_register) {
      return ref
          .read(authControllerProvider.notifier)
          .register(
            email: _emailController.text.trim(),
            password: _passwordController.text,
            displayName: _nameController.text.trim(),
            role: ref.read(selectedAuthRoleProvider),
          );
    }
    return ref
        .read(authControllerProvider.notifier)
        .signIn(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }
}

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DetailBlock(
      title: 'Firebase authentication',
      lines: [
        'Email and password auth is enabled',
        'Phone OTP can be enabled in Firebase Console',
        'Roles are stored in users collection',
      ],
    );
  }
}
