import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ExamCountBadge extends StatelessWidget {
  final int count;

  const ExamCountBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: const Icon(Icons.event_note, color: AppColors.coral),
      label: Text('Вкупно испити: $count'),
      labelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      backgroundColor: AppColors.teal,
      side: BorderSide.none,
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    );
  }
}
