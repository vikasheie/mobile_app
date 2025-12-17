import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class TodaysGoalsWidget extends StatelessWidget {
  const TodaysGoalsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final goals = [
      {'title': 'Gratitude Journal', 'subtitle': 'Add your writing'},
      {'title': 'Response to today\'s question', 'subtitle': 'Add your writing'},
      {'title': 'Morning Thoughts', 'subtitle': 'Add your writing'},
      {'title': 'Evening Thoughts', 'subtitle': 'Add your writing'},
    ];

    return Container(
      margin: const EdgeInsets.all(16.0),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Today\'s Goal',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              TextButton(
                onPressed: () {
                  // See all
                },
                child: const Text('See All'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...goals.map((goal) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Row(
                children: [
                  const Icon(Icons.book_outlined, size: 24, color: AppColors.textSecondary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          goal['title']!,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        Text(
                          goal['subtitle']!,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.check_circle_outline, color: AppColors.borderLight),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
