import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_constants.dart';
import '../../screens/mood/mood_check_flow.dart';

class MoodCheckWidget extends StatelessWidget {
  const MoodCheckWidget({super.key});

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'How are you feeling today',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 20),
                onPressed: () {
                  // Dismiss widget
                },
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: AppConstants.moods.map((mood) {
              return Column(
                children: [
                  _getMoodIcon(mood),
                  const SizedBox(height: 8),
                  Text(
                    mood,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MoodCheckFlow(),
                  ),
                );
              },
              child: const Text('Start'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getMoodIcon(String mood) {
    IconData icon;
    Color color;

    switch (mood) {
      case 'Happy':
        icon = Icons.sentiment_satisfied_alt;
        color = AppColors.moodHappy;
        break;
      case 'Amazing':
        icon = Icons.sentiment_very_satisfied;
        color = AppColors.moodAmazing;
        break;
      case 'Sad':
        icon = Icons.sentiment_dissatisfied;
        color = AppColors.moodSad;
        break;
      case 'Disappointed':
        icon = Icons.sentiment_neutral;
        color = AppColors.moodDisappointed;
        break;
      case 'Angry':
        icon = Icons.sentiment_very_dissatisfied;
        color = AppColors.moodAngry;
        break;
      default:
        icon = Icons.sentiment_neutral;
        color = AppColors.textSecondary;
    }

    return Icon(icon, color: color, size: 32);
  }
}
