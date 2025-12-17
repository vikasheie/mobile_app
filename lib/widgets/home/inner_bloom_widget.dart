import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class InnerBloomWidget extends StatelessWidget {
  const InnerBloomWidget({super.key});

  @override
  Widget build(BuildContext context) {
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
          Text(
            'Inner Bloom',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Each reflection "waters" a seed of growth.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          const SizedBox(height: 16),
          // Plant growth stages
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(5, (index) {
              return Icon(
                Icons.eco_outlined,
                size: 40,
                color: index < 2 ? AppColors.success : AppColors.borderLight,
              );
            }),
          ),
          const SizedBox(height: 16),
          Text(
            '3 More Entries to Unlock',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            '• You\'ve reflected 34 times so far - a consistent rhythm of selfawareness.\n\n'
            '• Your tone shows 60% more calm words and fewer anxious phrases.\n\n'
            '• You\'re learning to express gratitude more naturally - your inner growth is steady and real.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    // Later
                  },
                  child: const Text('Later'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // See your growth
                  },
                  child: const Text('See your growth'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
