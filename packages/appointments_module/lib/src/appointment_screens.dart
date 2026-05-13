import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

class PatientDoctorSearchScreen extends StatelessWidget {
  const PatientDoctorSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
        for (final doctor in doctors) ...[
          SizedBox(height: 230, child: DoctorCard(doctor: doctor)),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final doctor = doctors.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: 230, child: DoctorCard(doctor: doctor)),
        const SizedBox(height: 16),
        const DetailBlock(
          title: 'About',
          lines: [
            'MBBS, FCPS Dermatology',
            'Treats acne, eczema, allergies, hairfall, pigmentation',
            'Languages: English, Urdu',
          ],
        ),
        const DetailBlock(
          title: 'Clinic Timings',
          lines: [
            'Gulberg Clinic: Mon to Sat, 5 PM - 9 PM',
            'Video consult: Daily 11 AM - 2 PM',
          ],
        ),
        AppButton(
          label: 'Book Appointment',
          icon: Icons.calendar_month_rounded,
          route: '/book/1',
        ),
      ],
    );
  }
}

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Choose consultation type',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
        ),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: ChoiceCard(
                label: 'Video',
                icon: Icons.videocam_rounded,
                selected: true,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: ChoiceCard(label: 'Clinic', icon: Icons.apartment_rounded),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Available slots',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['10:00 AM', '11:30 AM', '02:00 PM', '05:30 PM', '08:00 PM']
              .map(
                (s) => ChoiceChip(
                  label: Text(s),
                  selected: s == '05:30 PM',
                  onSelected: (_) {},
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        TextFormField(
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
        AppButton(label: 'Continue to Payment', route: '/payment'),
        const SizedBox(height: 8),
        AppButton(
          label: 'Confirm Demo Appointment',
          secondary: true,
          route: '/appointment/1',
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
  });

  final String label;
  final IconData icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Card(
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
    );
  }
}

class AppointmentConfirmationScreen extends StatelessWidget {
  const AppointmentConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(Icons.check_circle_rounded, color: AppColors.green, size: 72),
        SizedBox(height: 16),
        Text(
          'Appointment confirmed',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
        ),
        SizedBox(height: 16),
        DetailBlock(
          title: 'Details',
          lines: [
            'Dr. Ayesha Khan',
            'Video consultation - Today 5:30 PM',
            'Payment: Wallet - PKR 1,500',
          ],
        ),
        DetailBlock(
          title: 'Queue Information',
          lines: [
            'Token: V-18',
            'Estimated wait: 12 minutes',
            'Queue updates are real-time',
          ],
        ),
      ],
    );
  }
}

class QueueTrackingScreen extends StatelessWidget {
  const QueueTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Current Position in Queue',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 8),
        const Text(
          '#3',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 64,
            fontWeight: FontWeight.w900,
            color: AppColors.teal,
          ),
        ),
        const SizedBox(height: 12),
        const LinearProgressIndicator(
          value: .72,
          color: AppColors.teal,
          backgroundColor: AppColors.border,
        ),
        const SizedBox(height: 16),
        const DetailBlock(
          title: 'Queue Management Policy',
          lines: [
            'Queue positions are updated in real-time',
            'You will receive notification before your turn',
            'Late arrival may move the appointment down',
          ],
        ),
        AppButton(
          label: 'Join Video Room',
          icon: Icons.videocam_rounded,
          route: '/teleconsult/1',
        ),
      ],
    );
  }
}

class TeleconsultScreen extends StatelessWidget {
  const TeleconsultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 250,
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Icon(
              Icons.videocam_rounded,
              size: 82,
              color: Colors.white54,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FloatingActionButton.small(
              heroTag: 'mic',
              onPressed: () {},
              child: const Icon(Icons.mic_rounded),
            ),
            const SizedBox(width: 10),
            FloatingActionButton.small(
              heroTag: 'cam',
              onPressed: () {},
              child: const Icon(Icons.videocam_rounded),
            ),
            const SizedBox(width: 10),
            FloatingActionButton.small(
              heroTag: 'chat',
              onPressed: () {},
              child: const Icon(Icons.chat_rounded),
            ),
            const SizedBox(width: 10),
            FloatingActionButton.small(
              heroTag: 'end',
              backgroundColor: AppColors.red,
              onPressed: () {},
              child: const Icon(Icons.call_end_rounded, color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const DetailBlock(
          title: 'Visit Summary (AI-assisted draft)',
          lines: [
            'Symptoms: chest pain radiating to left arm',
            'Advice: urgent ECG and cardiac enzymes',
            'Prescription will appear after doctor approval',
          ],
        ),
      ],
    );
  }
}
