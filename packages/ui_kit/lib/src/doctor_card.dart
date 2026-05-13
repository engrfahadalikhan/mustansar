import 'package:flutter/material.dart';
import 'package:shared_models/shared_models.dart';

import 'app_colors.dart';
import 'components.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard({super.key, required this.doctor, this.compact = false});

  final Doctor doctor;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tight =
              compact ||
              constraints.maxHeight < 270 ||
              constraints.maxWidth < 340;
          return Padding(
            padding: EdgeInsets.all(tight ? 11 : 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: tight ? 20 : 28,
                      backgroundColor: AppColors.teal.withAlpha(32),
                      child: Text(
                        doctor.name.split(' ').last.characters.first,
                        style: const TextStyle(
                          color: AppColors.teal,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            doctor.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              color: AppColors.ink,
                              fontSize: 13,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            '${doctor.specialty} - ${doctor.experience} yrs exp',
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontSize: 12,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      doctor.available
                          ? Icons.wifi_rounded
                          : Icons.schedule_rounded,
                      color: doctor.available
                          ? AppColors.green
                          : AppColors.amber,
                    ),
                  ],
                ),
                SizedBox(height: tight ? 8 : 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    Pill(
                      tight ? '${doctor.rating}' : '${doctor.rating} rating',
                      color: AppColors.amber,
                      icon: Icons.star_rounded,
                    ),
                    if (!tight)
                      Pill(
                        '${doctor.satisfaction}% satisfied',
                        color: AppColors.green,
                        icon: Icons.thumb_up_rounded,
                      ),
                    Pill(
                      tight ? 'PMDC' : 'PMDC verified',
                      color: AppColors.blue,
                      icon: Icons.verified_rounded,
                    ),
                  ],
                ),
                if (!tight) ...[
                  const SizedBox(height: 10),
                  Text(
                    doctor.hospital,
                    style: const TextStyle(color: AppColors.muted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                SizedBox(height: tight ? 8 : 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        tight
                            ? 'Clinic PKR ${doctor.fee} | Video PKR ${doctor.onlineFee}'
                            : 'Clinic PKR ${doctor.fee}\nVideo PKR ${doctor.onlineFee}',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                        maxLines: tight ? 1 : 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    AppButton(
                      label: 'Book',
                      icon: Icons.calendar_month_rounded,
                      route: '/book/1',
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class FilterBar extends StatelessWidget {
  const FilterBar({super.key, required this.filters});

  final List<String> filters;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final filter in filters)
          FilterChip(
            label: Text(filter),
            avatar: const Icon(Icons.tune_rounded, size: 16),
            selected: filter == 'Verified' || filter == 'Online now',
            onSelected: (_) {},
          ),
      ],
    );
  }
}
