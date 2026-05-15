import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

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
          title: 'Visit Summary',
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
