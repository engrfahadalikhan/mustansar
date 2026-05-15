import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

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
