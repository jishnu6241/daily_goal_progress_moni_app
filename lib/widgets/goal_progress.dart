import 'package:flutter/material.dart';
import '../models/goal.dart';

class GoalProgress extends StatelessWidget {
  final Goal goal;

  const GoalProgress({super.key, required this.goal});

  @override
  Widget build(BuildContext context) {
    final progress = goal.progress;
    final completedSteps = goal.completedSteps;
    final totalSteps = goal.totalSteps;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              totalSteps == 0
                  ? 'No steps yet'
                  : '$completedSteps of $totalSteps steps',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${(progress * 100).toStringAsFixed(0)}%',
              style: TextStyle(
                fontSize: 14,
                color: const Color(0xFF6366F1),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(
              _getProgressColor(progress),
            ),
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Color _getProgressColor(double progress) {
    if (progress == 1.0) {
      return const Color(0xFF10B981); // Green for complete
    } else if (progress >= 0.5) {
      return const Color(0xFF6366F1); // Blue for halfway
    } else if (progress > 0) {
      return const Color(0xFFFB923C); // Orange for started
    }
    return Colors.grey; // Grey for not started
  }
}
