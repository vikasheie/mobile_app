# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter-based **Journal Application** for Android and iOS. The app focuses on mindfulness, daily reflection, and personal growth tracking through journaling.

## Current Status

This project is in the **design and planning phase**. The codebase contains:
- Design specifications in `projectplan.md` (Home Screen detailed requirements)
- UI mockups in `figma_designs/` directory
- No Flutter code has been implemented yet

## Architecture Plan

Based on the project plan, the app will have the following architecture:

### Core Screens
1. **Home Screen** - Main dashboard with daily nudges, progress tracking, and goals
2. **Journals** - Journal entry management
3. **Explore** - Discovery and content exploration
4. **Goals** - Goal tracking and management
5. **Insights** - Analytics and growth visualization

### Key Features (Home Screen)
- **Gentle Nudges**: Daily mindfulness reminders (configurable, default 9 AM)
- **Inner Bloom**: Reflection-based progress tracking with visual growth indicators
- **Today's Goal**: Daily journaling goals (Gratitude, Morning/Evening Thoughts, Daily Question)
- **Bottom Navigation**: 5-tab navigation system
- **FAB**: Quick journal entry creation

### Platform Requirements
- Framework: Flutter
- Target Platforms: Android & iOS
- Orientation: Portrait only
- Performance: Load time < 2 seconds
- Accessibility: Font scaling, appropriate touch targets
- Safe area handling for both platforms

## Development Commands

Once the Flutter project is initialized, use these commands:

```bash
# Install dependencies
flutter pub get

# Run on connected device/emulator
flutter run

# Run on specific platform
flutter run -d android
flutter run -d ios

# Run tests
flutter test

# Run a specific test file
flutter test test/path/to/test_file.dart

# Build for production
flutter build apk          # Android
flutter build ios          # iOS
flutter build appbundle    # Android App Bundle

# Analyze code
flutter analyze

# Format code
dart format .
```

## Implementation Considerations

### State Management
The project plan doesn't specify a state management solution. When implementing, consider:
- Provider (simple, recommended for beginners)
- Riverpod (modern, type-safe)
- Bloc (for complex state logic)

### Data Layer
- Journal entries will be fetched from backend APIs (not yet implemented)
- Offline support is planned for later phases
- User authentication is required but out of scope for Home Screen

### UI/UX Requirements
- Platform-adaptive widgets (Material for Android, Cupertino for iOS where appropriate)
- Smooth scrolling on compact screens
- Visual feedback for all button interactions
- Progress indicators update dynamically based on user activity
- Responsive layout for multiple device sizes

### Navigation
- Bottom navigation persists state across tab switches
- Home → Journal Entry (via goal item or FAB)
- Home → Insights (via "See your growth")
- Home → Goals (via "See All")

## Design References

All UI mockups are in `figma_designs/`:
- `MYNDRRIFT JOURNALING APP.pdf` inside this pdf screen wise design is there. Analyse it and create reuirements
Refer to `projectplan.md` for detailed UI component specifications, functional requirements, and exact copy text.
