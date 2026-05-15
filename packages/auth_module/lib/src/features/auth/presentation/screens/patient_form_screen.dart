import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_utils/shared_utils.dart';
import 'package:ui_kit/ui_kit.dart';

import '../providers/auth_controller.dart';

enum PatientFormKind { profileSetup, dependent }

class PatientFormScreen extends ConsumerStatefulWidget {
  const PatientFormScreen({super.key, required this.kind});

  final PatientFormKind kind;

  @override
  ConsumerState<PatientFormScreen> createState() => _PatientFormScreenState();
}

class _PatientFormScreenState extends ConsumerState<PatientFormScreen> {
  final _nameController = TextEditingController(text: 'Muhammad Ali');
  final _cnicController = TextEditingController();
  final _ageController = TextEditingController(text: '32');
  final _cityController = TextEditingController(text: 'Lahore');

  @override
  void dispose() {
    _nameController.dispose();
    _cnicController.dispose();
    _ageController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dependent = widget.kind == PatientFormKind.dependent;
    final user = ref.watch(currentUserProvider).valueOrNull;
    final state = ref.watch(authControllerProvider);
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
          controller: _nameController,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.person_rounded),
            hintText: context.tr(dependent ? 'Dependent name' : 'Full name'),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _cnicController,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.badge_rounded),
            hintText: context.tr('CNIC / Passport optional'),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _ageController,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.cake_rounded),
            hintText: context.tr('Age'),
          ),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _cityController,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.location_on_rounded),
            hintText: context.tr('City'),
          ),
        ),
        const SizedBox(height: 18),
        AppButton(
          label: state.isLoading
              ? 'Saving...'
              : dependent
              ? 'Save Dependent'
              : 'Create Profile',
          onTap: state.isLoading
              ? null
              : () async {
                  await ref
                      .read(authControllerProvider.notifier)
                      .savePatientProfile(
                        PatientProfile(
                          id: user?.id ?? 'current_patient',
                          userId: user?.id ?? 'current_patient',
                          fullName: _nameController.text.trim(),
                          city: _cityController.text.trim(),
                          cnicOrPassport: _cnicController.text.trim(),
                          age: int.tryParse(_ageController.text),
                          updatedAt: DateTime.now(),
                        ),
                      );
                  if (context.mounted) {
                    go(context, dependent ? '/profile' : '/home');
                  }
                },
        ),
      ],
    );
  }
}
