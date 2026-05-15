import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../providers/appointment_providers.dart';

class PatientDoctorSearchScreen extends ConsumerWidget {
  const PatientDoctorSearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final doctors = ref.watch(availableDoctorsProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search_rounded),
            hintText: 'Dermatologist, doctor name, symptom',
          ),
        ),
        const SizedBox(height: 12),
        const FilterBar(
          filters: ['City', 'Specialty', 'Female', 'Fee', 'Online', 'Verified'],
        ),
        const SizedBox(height: 16),
        doctors.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Text(
            'Unable to load doctors: $error',
            style: const TextStyle(color: AppColors.red),
          ),
          data: (items) => Column(
            children: [
              for (final doctor in items) ...[
                SizedBox(height: 230, child: DoctorCard(doctor: doctor)),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
