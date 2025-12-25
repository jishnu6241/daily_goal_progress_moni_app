import 'package:flutter/material.dart';
import '../models/goal.dart';
import 'goal_progress.dart';
import 'goal_step_list.dart';

class GoalCard extends StatelessWidget {
  final Goal goal;
  final VoidCallback onExpand;
  final VoidCallback onLongPress;
  final VoidCallback onAddStep;
  final Function(GoalStep) onEditStep;
  final Function(GoalStep) onDeleteStep;
  final Function(GoalStep, bool?) onToggleStep;

  const GoalCard({
    super.key,
    required this.goal,
    required this.onExpand,
    required this.onLongPress,
    required this.onAddStep,
    required this.onEditStep,
    required this.onDeleteStep,
    required this.onToggleStep,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shadowColor: Colors.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: goal.isPinned
                ? LinearGradient(
                    colors: [
                      const Color(0xFF6366F1).withOpacity(0.05),
                      Colors.white,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: goal.isPinned
                                ? const Color(0xFFFB923C).withOpacity(0.1)
                                : const Color(0xFF10B981).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            goal.isPinned
                                ? Icons.push_pin
                                : Icons.flag_outlined,
                            color: goal.isPinned
                                ? const Color(0xFFFB923C)
                                : const Color(0xFF10B981),
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            goal.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            goal.isExpanded
                                ? Icons.expand_less_rounded
                                : Icons.expand_more_rounded,
                            color: const Color(0xFF6366F1),
                          ),
                          onPressed: onExpand,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    GoalProgress(goal: goal),
                  ],
                ),
              ),
              if (goal.isExpanded)
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: GoalStepsList(
                    goal: goal,
                    onAddStep: onAddStep,
                    onEditStep: onEditStep,
                    onDeleteStep: onDeleteStep,
                    onToggleStep: onToggleStep,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
