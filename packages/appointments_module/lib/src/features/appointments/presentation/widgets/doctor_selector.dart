import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../providers/appointment_providers.dart';

class DoctorSelector extends ConsumerWidget {
  const DoctorSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final doctors = ref.watch(availableDoctorsProvider);
    final selected = ref.watch(selectedAppointmentDoctorProvider);
    return doctors.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Text(
        'Unable to load doctors: $error',
        style: const TextStyle(color: AppColors.red),
      ),
      data: (items) {
        if (items.isEmpty) {
          return const DetailBlock(
            title: 'No doctors available',
            lines: ['Please try another specialty or city.'],
          );
        }
        final current = selected ?? items.first;
        if (selected == null) {
          Future.microtask(
            () => ref.read(selectedAppointmentDoctorProvider.notifier).state =
                current,
          );
        }
        return DropdownButtonFormField<Doctor>(
          initialValue: current,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.medical_services_rounded),
            labelText: 'Doctor',
          ),
          items: [
            for (final doctor in items)
              DropdownMenuItem(
                value: doctor,
                child: Text('${doctor.name} - ${doctor.specialty}'),
              ),
          ],
          onChanged: (doctor) =>
              ref.read(selectedAppointmentDoctorProvider.notifier).state =
                  doctor,
        );
      },
    );
  }
}
