import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_constants.dart';
import '../home/main_navigation_screen.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  int _currentStep = 0;
  final int _totalSteps = 9;

  // User selections
  List<String> selectedIntents = [];
  String? selectedAgeRange;
  String? selectedPronoun;
  List<String> selectedStruggles = [];
  List<String> selectedValues = [];
  String? selectedHistory;
  List<String> selectedPromptTypes = [];
  List<String> selectedInterests = [];
  String? selectedTheme;
  int? selectedEmojiStyle;

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() {
        _currentStep++;
      });
    } else {
      // Complete onboarding, navigate to home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const MainNavigationScreen(),
        ),
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  void _skipStep() {
    _nextStep();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Progress bar
            LinearProgressIndicator(
              value: (_currentStep + 1) / _totalSteps,
              backgroundColor: AppColors.borderLight,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 4,
            ),
            // Navigation header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentStep > 0)
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: _previousStep,
                    )
                  else
                    const SizedBox(width: 48),
                  TextButton(
                    onPressed: _skipStep,
                    child: const Text('Skip'),
                  ),
                ],
              ),
            ),
            // Step content
            Expanded(
              child: _buildStepContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _IntentSelectionStep(
          selectedIntents: selectedIntents,
          onNext: (intents) {
            setState(() => selectedIntents = intents);
            _nextStep();
          },
        );
      case 1:
        return _AgeSelectionStep(
          selectedAge: selectedAgeRange,
          onNext: (age) {
            setState(() => selectedAgeRange = age);
            _nextStep();
          },
        );
      case 2:
        return _PronounSelectionStep(
          selectedPronoun: selectedPronoun,
          onNext: (pronoun) {
            setState(() => selectedPronoun = pronoun);
            _nextStep();
          },
        );
      case 3:
        return _StrugglesSelectionStep(
          selectedStruggles: selectedStruggles,
          onNext: (struggles) {
            setState(() => selectedStruggles = struggles);
            _nextStep();
          },
        );
      case 4:
        return _ValuesSelectionStep(
          selectedValues: selectedValues,
          onNext: (values) {
            setState(() => selectedValues = values);
            _nextStep();
          },
        );
      case 5:
        return _HistorySelectionStep(
          selectedHistory: selectedHistory,
          onNext: (history) {
            setState(() => selectedHistory = history);
            _nextStep();
          },
        );
      case 6:
        return _PromptTypesSelectionStep(
          selectedPromptTypes: selectedPromptTypes,
          onNext: (prompts) {
            setState(() => selectedPromptTypes = prompts);
            _nextStep();
          },
        );
      case 7:
        return _InterestsSelectionStep(
          selectedInterests: selectedInterests,
          onNext: (interests) {
            setState(() => selectedInterests = interests);
            _nextStep();
          },
        );
      case 8:
        return _ThemeCustomizationStep(
          selectedTheme: selectedTheme,
          selectedEmojiStyle: selectedEmojiStyle,
          onSubmit: (theme, emojiStyle) {
            setState(() {
              selectedTheme = theme;
              selectedEmojiStyle = emojiStyle;
            });
            _nextStep();
          },
        );
      default:
        return const SizedBox();
    }
  }
}

// Step 1: Intent Selection
class _IntentSelectionStep extends StatefulWidget {
  final List<String> selectedIntents;
  final Function(List<String>) onNext;

  const _IntentSelectionStep({
    required this.selectedIntents,
    required this.onNext,
  });

  @override
  State<_IntentSelectionStep> createState() => _IntentSelectionStepState();
}

class _IntentSelectionStepState extends State<_IntentSelectionStep> {
  late List<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List.from(widget.selectedIntents);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tell us what brings you here,',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'so we can help your mind find its rhythm',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          const SizedBox(height: 40),
          ...AppConstants.userIntents.map((intent) {
            final isSelected = _selected.contains(intent);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selected.remove(intent);
                    } else {
                      _selected.add(intent);
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.lightBlueBackground
                        : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          intent,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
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
}

// Step 2: Age Selection
class _AgeSelectionStep extends StatefulWidget {
  final String? selectedAge;
  final Function(String) onNext;

  const _AgeSelectionStep({
    required this.selectedAge,
    required this.onNext,
  });

  @override
  State<_AgeSelectionStep> createState() => _AgeSelectionStepState();
}

class _AgeSelectionStepState extends State<_AgeSelectionStep> {
  String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedAge;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tell us about your age,',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            '"Every stage of life holds a different kind of reflection."',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          const SizedBox(height: 40),
          ...AppConstants.ageRanges.map((age) {
            final isSelected = _selected == age;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selected = age;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.lightBlueBackground
                        : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          age,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selected != null
                  ? () => widget.onNext(_selected!)
                  : null,
              child: const Text('Next'),
            ),
          ),
        ],
      ),
    );
  }
}

// Step 3: Pronoun Selection
class _PronounSelectionStep extends StatefulWidget {
  final String? selectedPronoun;
  final Function(String) onNext;

  const _PronounSelectionStep({
    required this.selectedPronoun,
    required this.onNext,
  });

  @override
  State<_PronounSelectionStep> createState() => _PronounSelectionStepState();
}

class _PronounSelectionStepState extends State<_PronounSelectionStep> {
  String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedPronoun;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How we can refer to you?',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            '"Your identity is part of your story - we honor it with care."',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          const SizedBox(height: 40),
          ...AppConstants.pronouns.map((pronoun) {
            final isSelected = _selected == pronoun;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selected = pronoun;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.lightBlueBackground
                        : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          pronoun,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selected != null
                  ? () => widget.onNext(_selected!)
                  : null,
              child: const Text('Next'),
            ),
          ),
        ],
      ),
    );
  }
}

// Step 4: Struggles Selection (Multi-select)
class _StrugglesSelectionStep extends StatefulWidget {
  final List<String> selectedStruggles;
  final Function(List<String>) onNext;

  const _StrugglesSelectionStep({
    required this.selectedStruggles,
    required this.onNext,
  });

  @override
  State<_StrugglesSelectionStep> createState() =>
      _StrugglesSelectionStepState();
}

class _StrugglesSelectionStepState extends State<_StrugglesSelectionStep> {
  late List<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List.from(widget.selectedStruggles);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Have you been struggling with?',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            '"Emotions are mirrors - let\'s see which ones call to you."',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          const SizedBox(height: 40),
          ...AppConstants.struggles.map((struggle) {
            final isSelected = _selected.contains(struggle);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selected.remove(struggle);
                    } else {
                      _selected.add(struggle);
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.lightBlueBackground
                        : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          struggle,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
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
}

// Step 5: Values Selection (Multi-select)
class _ValuesSelectionStep extends StatefulWidget {
  final List<String> selectedValues;
  final Function(List<String>) onNext;

  const _ValuesSelectionStep({
    required this.selectedValues,
    required this.onNext,
  });

  @override
  State<_ValuesSelectionStep> createState() => _ValuesSelectionStepState();
}

class _ValuesSelectionStepState extends State<_ValuesSelectionStep> {
  late List<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List.from(widget.selectedValues);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What matters to you most?',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Take a moment to think about the values that guide you - the things that make your inner world feel complete.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          const SizedBox(height: 40),
          ...AppConstants.values.map((value) {
            final isSelected = _selected.contains(value);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selected.remove(value);
                    } else {
                      _selected.add(value);
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.lightBlueBackground
                        : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          value,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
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
}

// Step 6: History Selection
class _HistorySelectionStep extends StatefulWidget {
  final String? selectedHistory;
  final Function(String) onNext;

  const _HistorySelectionStep({
    required this.selectedHistory,
    required this.onNext,
  });

  @override
  State<_HistorySelectionStep> createState() => _HistorySelectionStepState();
}

class _HistorySelectionStepState extends State<_HistorySelectionStep> {
  String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedHistory;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What\'s your history?',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Everyone starts somewhere - tell us how familiar you are with reflecting through words.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          const SizedBox(height: 40),
          ...AppConstants.journalingHistory.map((history) {
            final isSelected = _selected == history;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selected = history;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.lightBlueBackground
                        : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          history,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selected != null
                  ? () => widget.onNext(_selected!)
                  : null,
              child: const Text('Next'),
            ),
          ),
        ],
      ),
    );
  }
}

// Step 7: Prompt Types Selection (Multi-select)
class _PromptTypesSelectionStep extends StatefulWidget {
  final List<String> selectedPromptTypes;
  final Function(List<String>) onNext;

  const _PromptTypesSelectionStep({
    required this.selectedPromptTypes,
    required this.onNext,
  });

  @override
  State<_PromptTypesSelectionStep> createState() =>
      _PromptTypesSelectionStepState();
}

class _PromptTypesSelectionStepState extends State<_PromptTypesSelectionStep> {
  late List<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List.from(widget.selectedPromptTypes);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Guided prompts type',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Everyone starts somewhere - tell us how familiar you are with reflecting through words.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          const SizedBox(height: 40),
          ...AppConstants.guidedPromptTypes.map((type) {
            final isSelected = _selected.contains(type);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selected.remove(type);
                    } else {
                      _selected.add(type);
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.lightBlueBackground
                        : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          type,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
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
}

// Step 8: Interests Selection (Multi-select)
class _InterestsSelectionStep extends StatefulWidget {
  final List<String> selectedInterests;
  final Function(List<String>) onNext;

  const _InterestsSelectionStep({
    required this.selectedInterests,
    required this.onNext,
  });

  @override
  State<_InterestsSelectionStep> createState() =>
      _InterestsSelectionStepState();
}

class _InterestsSelectionStepState extends State<_InterestsSelectionStep> {
  late List<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List.from(widget.selectedInterests);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What interests bring you joy?',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Select what you love spending time on.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          const SizedBox(height: 40),
          ...AppConstants.interests.map((interest) {
            final isSelected = _selected.contains(interest);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selected.remove(interest);
                    } else {
                      _selected.add(interest);
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.lightBlueBackground
                        : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          interest,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => widget.onNext(_selected),
              child: const Text('Done'),
            ),
          ),
        ],
      ),
    );
  }
}

// Step 9: Theme Customization
class _ThemeCustomizationStep extends StatefulWidget {
  final String? selectedTheme;
  final int? selectedEmojiStyle;
  final Function(String, int) onSubmit;

  const _ThemeCustomizationStep({
    required this.selectedTheme,
    required this.selectedEmojiStyle,
    required this.onSubmit,
  });

  @override
  State<_ThemeCustomizationStep> createState() =>
      _ThemeCustomizationStepState();
}

class _ThemeCustomizationStepState extends State<_ThemeCustomizationStep> {
  String? _selectedTheme;
  int? _selectedEmojiStyle;

  @override
  void initState() {
    super.initState();
    _selectedTheme = widget.selectedTheme;
    _selectedEmojiStyle = widget.selectedEmojiStyle;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your customisation',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Choose the colors and style that reflect your inner world — soft, calm, or full of energy.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          const SizedBox(height: 40),
          Text(
            'Choose Your Mood Palette',
            style: Theme.of(context).textTheme.displaySmall,
          ),
          const SizedBox(height: 20),
          ...AppConstants.moodPalettes.map((palette) {
            final isSelected = _selectedTheme == palette['name'];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selectedTheme = palette['name'];
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.lightBlueBackground
                        : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Color(palette['color']),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          palette['name'],
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
          const SizedBox(height: 32),
          Text(
            'Choose Your Emoji Style',
            style: Theme.of(context).textTheme.displaySmall,
          ),
          const SizedBox(height: 20),
          // Simplified emoji style selection grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: 15,
            itemBuilder: (context, index) {
              final isSelected = _selectedEmojiStyle == index;
              return InkWell(
                onTap: () {
                  setState(() {
                    _selectedEmojiStyle = index;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.lightGrayBackground,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.borderLight,
                    ),
                  ),
                  child: Icon(
                    Icons.sentiment_satisfied_alt,
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedTheme != null && _selectedEmojiStyle != null
                  ? () => widget.onSubmit(_selectedTheme!, _selectedEmojiStyle!)
                  : null,
              child: const Text('Submit'),
            ),
          ),
        ],
      ),
    );
  }
}
