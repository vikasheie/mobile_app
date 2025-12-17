import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_constants.dart';

class MoodCheckFlow extends StatefulWidget {
  const MoodCheckFlow({super.key});

  @override
  State<MoodCheckFlow> createState() => _MoodCheckFlowState();
}

class _MoodCheckFlowState extends State<MoodCheckFlow> {
  int _currentStep = 0;
  String? selectedMood;
  List<String> selectedContexts = [];
  List<String> selectedEmotions = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Skip'),
          ),
        ],
      ),
      body: SafeArea(
        child: _buildStepContent(),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _MoodSelectionStep(
          onNext: (mood) {
            setState(() {
              selectedMood = mood;
              _currentStep++;
            });
          },
        );
      case 1:
        return _ContextSelectionStep(
          onNext: (contexts) {
            setState(() {
              selectedContexts = contexts;
              _currentStep++;
            });
          },
        );
      case 2:
        return _EmotionSelectionStep(
          onDone: (emotions) {
            setState(() {
              selectedEmotions = emotions;
            });
            Navigator.pop(context);
          },
        );
      default:
        return const SizedBox();
    }
  }
}

class _MoodSelectionStep extends StatefulWidget {
  final Function(String) onNext;

  const _MoodSelectionStep({required this.onNext});

  @override
  State<_MoodSelectionStep> createState() => _MoodSelectionStepState();
}

class _MoodSelectionStepState extends State<_MoodSelectionStep> {
  String? _selectedMood;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Text(
            'Hey, Ella .how are you feeling today',
            style: Theme.of(context).textTheme.displayMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),
          Text(
            'How are you feeling today?',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: AppConstants.moods.map((mood) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedMood = mood;
                  });
                },
                child: Column(
                  children: [
                    Icon(
                      Icons.sentiment_satisfied_alt,
                      size: 48,
                      color: _selectedMood == mood
                          ? AppColors.primary
                          : AppColors.textSecondary,
                    ),
                    const SizedBox(height: 8),
                    Text(mood, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 48),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedMood != null
                  ? () => widget.onNext(_selectedMood!)
                  : null,
              child: const Text('Next'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContextSelectionStep extends StatefulWidget {
  final Function(List<String>) onNext;

  const _ContextSelectionStep({required this.onNext});

  @override
  State<_ContextSelectionStep> createState() => _ContextSelectionStepState();
}

class _ContextSelectionStepState extends State<_ContextSelectionStep> {
  final List<String> _selected = [];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Text(
            'What\'s making your evening mood good?',
            style: Theme.of(context).textTheme.displayMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'You can select multiple options',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 32),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              _buildContextItem('Family', Icons.work_outline),
              _buildContextItem('Home', Icons.home_outlined),
              _buildContextItem('Friends', Icons.people_outline),
              _buildContextItem('Relationship', Icons.favorite_outline),
              _buildContextItem('Travel', Icons.flight_outlined),
              _buildContextItem('Food', Icons.restaurant_outlined),
              _buildContextItem('Exercise', Icons.fitness_center_outlined),
              _buildContextItem('School', Icons.school_outlined),
              _buildContextItem('Health', Icons.favorite_outline),
            ],
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => widget.onNext(_selected),
              child: const Text('Next'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContextItem(String name, IconData icon) {
    final isSelected = _selected.contains(name);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            _selected.remove(name);
          } else {
            _selected.add(name);
          }
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.lightBlueBackground
              : AppColors.cardBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.borderLight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _EmotionSelectionStep extends StatefulWidget {
  final Function(List<String>) onDone;

  const _EmotionSelectionStep({required this.onDone});

  @override
  State<_EmotionSelectionStep> createState() => _EmotionSelectionStepState();
}

class _EmotionSelectionStepState extends State<_EmotionSelectionStep> {
  final List<String> _selected = [];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Text(
            'And How are you feeling about this?',
            style: Theme.of(context).textTheme.displayMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'You can select multiple options',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 32),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: AppConstants.detailedEmotions.map((emotion) {
              final isSelected = _selected.contains(emotion);
              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selected.remove(emotion);
                    } else {
                      _selected.add(emotion);
                    }
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.lightBlueBackground
                        : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.borderLight,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.sentiment_satisfied_alt,
                        size: 32,
                        color: isSelected ? AppColors.primary : AppColors.textSecondary,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        emotion,
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => widget.onDone(_selected),
              child: const Text('Done'),
            ),
          ),
        ],
      ),
    );
  }
}
