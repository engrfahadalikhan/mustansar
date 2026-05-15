import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

class AppointmentCard extends StatelessWidget {
  const AppointmentCard({super.key, required this.appointment});

  final Appointment appointment;

  @override
  Widget build(BuildContext context) {
    return CrystalPanel(
      accent: appointment.status == AppointmentStatus.completed
          ? AppColors.green
          : AppColors.teal,
      child: Row(
        children: [
          IconBubble(
            icon: appointment.type == ConsultationType.video
                ? Icons.videocam_rounded
                : Icons.apartment_rounded,
            color: AppColors.teal,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appointment.doctorName,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '${appointment.type.name} - ${appointment.status.name}',
                  style: const TextStyle(color: AppColors.muted),
                ),
              ],
            ),
          ),
          Text(
            'PKR ${appointment.fee}',
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
