import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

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
            'Doctor and slot saved in appointments collection',
            'Status: confirmed',
            'Notifications queued for patient and doctor',
          ],
        ),
        DetailBlock(
          title: 'Queue Information',
          lines: [
            'Queue token is generated automatically',
            'Queue updates are real-time',
          ],
        ),
      ],
    );
  }
}
