import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../providers/appointment_providers.dart';
import '../widgets/doctor_selector.dart';
import '../widgets/time_slot_widget.dart';

class BookingScreen extends ConsumerStatefulWidget {
  const BookingScreen({super.key});

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  final _symptomsController = TextEditingController();

  @override
  void dispose() {
    _symptomsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final booking = ref.watch(bookAppointmentControllerProvider);
    final consultationType = ref.watch(selectedConsultationTypeProvider);
    ref.listen(bookAppointmentControllerProvider, (previous, next) {
      next.whenOrNull(
        data: (appointment) {
          if (appointment != null) {
            go(context, '/appointment/${appointment.id}');
          }
        },
      );
    });
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DoctorSelector(),
        const SizedBox(height: 16),
        const Text(
          'Choose consultation type',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ChoiceCard(
                label: 'Video',
                icon: Icons.videocam_rounded,
                selected: consultationType == ConsultationType.video,
                onTap: () =>
                    ref.read(selectedConsultationTypeProvider.notifier).state =
                        ConsultationType.video,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ChoiceCard(
                label: 'Clinic',
                icon: Icons.apartment_rounded,
                selected: consultationType == ConsultationType.clinic,
                onTap: () =>
                    ref.read(selectedConsultationTypeProvider.notifier).state =
                        ConsultationType.clinic,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Available slots',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
        ),
        const SizedBox(height: 10),
        const TimeSlotPicker(),
        const SizedBox(height: 16),
        TextFormField(
          controller: _symptomsController,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.notes_rounded),
            hintText: 'Symptoms note',
          ),
          maxLines: 3,
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.upload_file_rounded),
          label: const Text('Upload reports'),
        ),
        const SizedBox(height: 16),
        AppButton(
          label: booking.isLoading ? 'Booking...' : 'Book Appointment',
          onTap: booking.isLoading
              ? null
              : () => ref
                    .read(bookAppointmentControllerProvider.notifier)
                    .book(
                      patientId: 'current_patient',
                      patientName: 'Muhammad Ali',
                      symptomsNote: _symptomsController.text.trim(),
                    ),
        ),
        booking.when(
          data: (_) => const SizedBox.shrink(),
          loading: () => const Padding(
            padding: EdgeInsets.only(top: 12),
            child: LinearProgressIndicator(),
          ),
          error: (error, stackTrace) => Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              error.toString(),
              style: const TextStyle(color: AppColors.red),
            ),
          ),
        ),
      ],
    );
  }
}

class ChoiceCard extends StatelessWidget {
  const ChoiceCard({
    super.key,
    required this.label,
    required this.icon,
    this.selected = false,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Card(
        color: selected ? AppColors.teal.withAlpha(20) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: selected ? AppColors.teal : AppColors.border),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Icon(icon, color: selected ? AppColors.teal : AppColors.muted),
              const SizedBox(height: 8),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w900)),
            ],
          ),
        ),
      ),
    );
  }
}
