import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ExamStatusChip extends StatelessWidget {
  final bool isPast;

  const ExamStatusChip({super.key, required this.isPast});

  @override
  Widget build(BuildContext context) {
    final color = isPast ? AppColors.pastText : AppColors.upcomingText;
    final bg = isPast ? AppColors.pastLight : AppColors.upcomingLight;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPast ? Icons.task_alt : Icons.pending_actions,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            isPast ? 'Завршен' : 'Следен',
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
