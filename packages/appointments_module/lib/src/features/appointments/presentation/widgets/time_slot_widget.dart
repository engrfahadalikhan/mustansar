import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/appointment_providers.dart';

class TimeSlotPicker extends ConsumerWidget {
  const TimeSlotPicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedSlotProvider);
    final now = DateTime.now();
    final slots = List.generate(
      5,
      (index) => DateTime(now.year, now.month, now.day, 10 + (index * 2), 0),
    );
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final slot in slots)
          ChoiceChip(
            label: Text(_formatTime(slot)),
            selected: slot.hour == selected.hour,
            onSelected: (_) =>
                ref.read(selectedSlotProvider.notifier).state = slot,
          ),
      ],
    );
  }

  String _formatTime(DateTime slot) {
    final hour = slot.hour > 12 ? slot.hour - 12 : slot.hour;
    final suffix = slot.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:00 $suffix';
  }
}
