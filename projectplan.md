# Home Screen – Journal App (Flutter | Android & iOS)

## 1. Screen Overview
The Home screen is the primary dashboard of the Journal application.  
It provides daily mindfulness nudges, reflection progress, and today’s journaling goals with quick navigation to all core features.

---

## 2. Platform & Technology
- Framework: Flutter
- Platforms: Android & iOS
- Screen Type: Compact (mobile)
- Orientation: Portrait only
- Entry Point: App launch / Post-login

---

## 3. Header Section

### 3.1 Status & Safe Area
- Respect safe areas for both Android and iOS.
- System status bar must remain visible.
- Use `SafeArea` widget in Flutter.

---

## 4. Gentle Nudges Section

### UI Components
- Title: **Gentle Nudges**
- Description: *Start your day, with a mindful breath*
- Reminder Info: *Remind, Daily 9 am*
- Hint Text: *Take 2 minutes before you scroll*
- Primary Button: **Snooze**
- Secondary Action: **Remind me Later**

### Functional Requirements
- Display one daily mindfulness nudge.
- Default reminder time is 9:00 AM (configurable later).
- **Snooze** delays the reminder by a predefined duration.
- **Remind me Later** schedules the reminder later in the day.
- Button interactions must provide visual feedback.

---

## 5. Inner Bloom Section

### UI Components
- Title: **Inner Bloom**
- Subtitle: *Each reflection waters a seed of growth.*
- Progress Icons: 5 visual indicators
- Progress Text: *3 More Entries to Unlock*
- Bullet Insights (dynamic)
- Buttons:
  - Secondary: **Later**
  - Primary: **See your growth**

### Functional Requirements
- Display reflection-based growth progress.
- Progress icons update dynamically based on journal entries.
- Bullet insights are generated from user activity data.
- **See your growth** navigates to the Insights screen.
- **Later** hides this section temporarily.

---

## 6. Today’s Goal Section

### UI Components
- Section Header: **Today’s Goal**
- Action Link: **See All**
- Goal Items:
  - Gratitude Journal
  - Response to today’s question
  - Morning Thoughts
  - Evening Thoughts
- Each item includes:
  - Icon
  - Title
  - Subtitle: *Add your writing*
  - Completion Indicator (checkmark)

### Functional Requirements
- Show all daily journal goals.
- Completed goals display a checkmark.
- Incomplete goals remain actionable.
- Tapping a goal navigates to its respective journal editor.
- **See All** opens a full goals list screen.

---

## 7. Floating Action Button (FAB)

### UI Components
- Circular FAB with “+” icon

### Functional Requirements
- FAB opens a quick journal creation flow.
- FAB remains accessible above scrolling content.
- Use Flutter’s `FloatingActionButton`.

---

## 8. Bottom Navigation Bar

### Tabs
1. Home
2. Journals
3. Explore
4. Goals
5. Insights

### Functional Requirements
- Home tab is selected by default.
- Navigation state persists across tab switches.
- Use `BottomNavigationBar` or `CupertinoTabBar` with platform adaptation.

---

## 9. Navigation Summary
- Home → Journal Entry (via goal item or FAB)
- Home → Insights (via See your growth)
- Home → Goals (via See All)
- Bottom navigation allows switching between core modules.

---

## 10. Non-Functional Requirements
- Smooth scrolling on compact screens.
- Load time < 2 seconds.
- Responsive layout for multiple device sizes.
- Accessibility support (font scaling, touch targets).
- Error handling for missing or delayed data.

---

## 11. Assumptions
- User is already authenticated.
- Journal data is fetched from backend APIs.
- Offline handling will be implemented in later phases.

---

## 12. Out of Scope (This Screen)
- Authentication
- Notification permission handling
- Backend API implementation
