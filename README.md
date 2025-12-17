# Journal App - Flutter

A Flutter-based Journal Application for Android and iOS focusing on mindfulness, daily reflection, and personal growth tracking.

## Project Structure

```
lib/
├── main.dart                          # App entry point with navigation
├── screens/
│   └── home_screen.dart              # Home screen implementation
└── widgets/
    ├── gentle_nudges_card.dart       # Daily mindfulness nudges component
    ├── inner_bloom_card.dart         # Reflection progress tracking component
    └── todays_goal_section.dart      # Daily journaling goals component
```

## Features Implemented

### Home Screen
- **Gentle Nudges**: Daily mindfulness reminders with snooze and remind later options
- **Inner Bloom**: Reflection-based progress tracking with visual growth indicators
- **Today's Goal**: Daily journaling goals with completion tracking
- **Bottom Navigation**: 5-tab navigation system (Home, Journals, Explore, Goals, Insights)
- **Floating Action Button**: Quick journal entry creation

### UI/UX Features
- Material Design 3 with custom theming
- Responsive layout for multiple device sizes
- SafeArea handling for Android and iOS
- Smooth scrolling experience
- Visual feedback for all interactions
- Shadow and elevation effects matching design specs

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Android Studio / VS Code with Flutter extensions
- Android SDK / Xcode for iOS development

### Installation

1. Install Flutter dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
# On connected device or emulator
flutter run

# Specific platform
flutter run -d android
flutter run -d ios
```

### Development Commands

```bash
# Analyze code
flutter analyze

# Format code
dart format .

# Run tests
flutter test

# Build for production
flutter build apk          # Android APK
flutter build appbundle    # Android App Bundle
flutter build ios          # iOS
```

## Design Specifications

All design specifications are documented in `projectplan.md`. UI mockups are available in the `figma_designs/` directory.

### Color Scheme
- Primary Blue: `#0080D0`
- Background: `#F5F5F5`
- Card Background: `#FFFFFF`
- Success Green: `#4CAF50`

### Typography
- Headers: 20px, Font Weight 600
- Body: 14-15px
- Captions: 12-13px

## Current Status

The home screen is fully implemented with all required components:
- ✅ Gentle Nudges card
- ✅ Inner Bloom progress section
- ✅ Today's Goal items list
- ✅ Bottom navigation bar
- ✅ Floating action button

## Future Enhancements

- State management (Provider/Riverpod/Bloc)
- Backend API integration
- Data persistence (local storage)
- User authentication
- Push notifications for reminders
- Analytics and insights screen
- Journal entry creation and editing
- Goal tracking functionality

## Contributing

This project follows Flutter best practices and Material Design guidelines. Please ensure code is properly formatted and analyzed before committing.

## License

This is a private project for educational and personal use.
