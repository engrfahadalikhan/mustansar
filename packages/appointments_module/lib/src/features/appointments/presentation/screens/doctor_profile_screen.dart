import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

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
