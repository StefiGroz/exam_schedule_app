import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../theme/app_colors.dart';
import '../utils/date_formatter.dart';
import '../widgets/exam_status_chip.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.isPastAt(now);
    final difference = exam.dateTime.difference(now);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испитот')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _CountdownCard(
                isPast: isPast,
                timeText: formatDaysAndHours(difference),
              ),
              const SizedBox(height: 12),
              _SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ExamStatusChip(isPast: isPast),
                    const SizedBox(height: 12),
                    Text(
                      exam.subjectName,
                      style: textTheme.headlineSmall?.copyWith(
                        color: AppColors.teal,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(height: 32),
                    _DetailRow(
                      icon: Icons.event,
                      label: 'Датум',
                      child: Text(
                        formatFullDate(exam.dateTime),
                        style: textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _DetailRow(
                      icon: Icons.schedule,
                      label: 'Време на полагање',
                      child: Text(
                        '${formatTime(exam.dateTime)} часот',
                        style: textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _DetailRow(
                      icon: Icons.location_on_outlined,
                      label: 'Простории',
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final room in exam.rooms)
                            Chip(
                              avatar: const Icon(
                                Icons.meeting_room_outlined,
                                size: 16,
                                color: AppColors.upcomingText,
                              ),
                              label: Text(room),
                              labelStyle: const TextStyle(
                                color: AppColors.teal,
                                fontWeight: FontWeight.w500,
                              ),
                              backgroundColor: AppColors.upcomingLight,
                              side: BorderSide.none,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;

  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      child: Padding(padding: const EdgeInsets.all(20), child: child),
    );
  }
}

class _CountdownCard extends StatelessWidget {
  final bool isPast;
  final String timeText;

  const _CountdownCard({required this.isPast, required this.timeText});

  @override
  Widget build(BuildContext context) {
    final accent = isPast ? AppColors.pastText : AppColors.coral;
    final textColor = isPast ? AppColors.pastText : Colors.white;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isPast ? AppColors.pastCard : AppColors.teal,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            isPast ? Icons.task_alt : Icons.timer_outlined,
            size: 40,
            color: accent,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isPast ? 'Испитот се одржа пред:' : 'Преостанато време:',
                  style: textTheme.bodyMedium?.copyWith(color: accent),
                ),
                const SizedBox(height: 4),
                Text(
                  timeText,
                  style: textTheme.headlineSmall?.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget child;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.upcomingText),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              child,
            ],
          ),
        ),
      ],
    );
  }
}
