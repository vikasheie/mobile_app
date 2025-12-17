class AppConstants {
  // App info
  static const String appName = 'Myndrrift';
  static const String appTagline = 'Quiet your noise, trace your patterns, and see how far your mind can drift.';

  // Onboarding
  static const List<String> userIntents = [
    'Find Calm and Balance',
    'Unlock Insights About Myself',
    'Set and achieve my goals',
    'Process my emotions',
    'Grow Emotionally',
    'Journaling daily',
  ];

  static const List<String> ageRanges = [
    'Under 18',
    '18-24 Yrs',
    '25-34 Yrs',
    '35-44 Yrs',
    '45-54 Yrs',
    'More than 55 Yrs',
  ];

  static const List<String> pronouns = [
    'She/Her',
    'He/Him',
    'They/Them',
    'Others',
  ];

  static const List<String> struggles = [
    'Depression',
    'Anxiety',
    'Self-love',
    'Fear',
    'Loneliness',
    'Sleep',
    'Anger',
  ];

  static const List<String> values = [
    'Inner peace',
    'Growth & learning',
    'Relationships & love',
    'Purposes & fulfillment',
    'Clarity & awareness',
    'Balance & rest',
    'Practicing gratitude',
    'Meditation',
  ];

  static const List<String> journalingHistory = [
    'I\'m new to Journaling',
    'I\'m journaling regularly',
    'I write sometimes',
    'I journal often',
    'I was journaling, but stopped',
  ];

  static const List<String> guidedPromptTypes = [
    'Gratitude Journaling',
    'Morning Reflection',
    'Evening Reflection',
    'Goals and Challenges',
    'Healing and Release',
  ];

  static const List<String> interests = [
    'Writing',
    'Music',
    'Reading',
    'Travel',
    'Art',
    'Nature',
    'Fitness',
    'Cooking',
    'Photography',
    'Others',
  ];

  // Mood palettes
  static const List<Map<String, dynamic>> moodPalettes = [
    {
      'name': 'Clay Calm',
      'color': 0xFFD4A574,
    },
    {
      'name': 'Violet Still',
      'color': 0xFF9B8DC7,
    },
    {
      'name': 'Petal drift',
      'color': 0xFFF7B5CA,
    },
    {
      'name': 'Breathe blue',
      'color': 0xFF5B9BD5,
    },
  ];

  // Mood options
  static const List<String> moods = [
    'Happy',
    'Amazing',
    'Sad',
    'Disappointed',
    'Angry',
  ];

  // Mood context
  static const List<Map<String, String>> moodContexts = [
    {'name': 'Family', 'icon': 'briefcase'},
    {'name': 'Family', 'icon': 'home'},
    {'name': 'Friends', 'icon': 'people'},
    {'name': 'Relationship', 'icon': 'rings'},
    {'name': 'Travel', 'icon': 'airplane'},
    {'name': 'Food', 'icon': 'utensils'},
    {'name': 'Exercise', 'icon': 'dumbbell'},
    {'name': 'School', 'icon': 'graduation'},
    {'name': 'Health', 'icon': 'heart'},
  ];

  // Detailed emotions
  static const List<String> detailedEmotions = [
    'Happy',
    'Blessed',
    'Good',
    'Confused',
    'Bored',
    'Awkward',
    'Angry',
    'Anxious',
    'Worried',
  ];

  // Reflection themes
  static const List<String> reflectionThemes = [
    'Growth',
    'Peace',
    'Balance',
    'Anxious',
    'Stress',
    'Sad',
    'Evolve',
    'Adapt',
    'Improve',
    'Grateful',
    'Still',
    'Accept',
    'Love',
    'Forgive',
    'Healing',
    'Direction',
  ];

  // Nudge messages
  static const List<String> nudgeMessages = [
    'Start your day, with a mindful breath',
    'Take 2 minutes before you Scroll',
    'Pause and reflect on this moment',
    'How is your mind feeling right now?',
    'What are you grateful for today?',
  ];

  // Inner bloom stages
  static const int innerBloomMaxStages = 5;
  static const int entriesPerStage = 7;

  // Default reminder time
  static const int defaultReminderHour = 9;
  static const int defaultReminderMinute = 0;
}
