# Myndrrift Journaling App - Comprehensive Requirements

## Document Information
- **Source**: MYNDRRIFT JOURNALING APP.pdf
- **Generated**: 2025-12-16
- **App Name**: Myndrrift
- **Tagline**: "Quiet your noise, trace your patterns, and see how far your mind can drift."

---

## 1. Authentication & Onboarding

### 1.1 Welcome/Landing Screen
**Screen**: Page 1

**Components**:
- App logo/branding (circular, light blue background)
- App name: "Myndrrift"
- Tagline: "Quiet your noise, trace your patterns, and see how far your mind can drift."
- Primary CTA: "Let's Begin" button (blue, full-width, rounded)
- Secondary CTA: "Login" button (outlined, full-width, rounded)
- Divider text: "or"
- Social login section: "Signup with"
  - Google icon button
  - Email icon button
  - Apple icon button
  - Facebook icon button
- Footer link: "Don't have an account? Signup"

**Requirements**:
- Display app branding prominently centered
- Support multiple authentication methods
- Smooth navigation to signup/login flows
- Platform-specific social login (Apple for iOS, Google for Android)

---

### 1.2 Login Screen
**Screen**: Page 11

**Components**:
- Back button (top left)
- Page title: "Welcome back"
- Screen heading: "Login"
- Subtitle: "Welcome back to your inner world."
- Email input field
  - Label: "Enter email"
  - Placeholder: "Enter your Email address"
- Password input field
  - Label: "Enter password"
  - Placeholder: "Enter your password"
  - Password visibility toggle
- "Forgot Password?" link (blue, right-aligned)
- Primary button: "Login" (blue, full-width)
- Divider: "Or"
- "Continue with Google" button (with Google icon)
- "Continue with Email" button (with email icon)
- Legal disclaimer: "By Logging, you agree to our Terms of Use and Privacy Policy" (with links)
- Footer link: "Don't have account? Create new"

**Requirements**:
- Email validation
- Password strength requirements (minimum 8 characters)
- Secure password storage (hashed)
- Session management
- Error handling for invalid credentials
- "Remember me" functionality (implicit)
- Password recovery flow

---

### 1.3 Signup Screen
**Screen**: Page 12

**Components**:
- Back button
- Page title: "Welcome"
- Screen heading: "Signup"
- Subtitle: "Begin your journey inward."
- Email input field
  - Label: "Enter email"
  - Placeholder: "Enter your Email address"
- Password input field
  - Label: "Enter password"
  - Placeholder: "Enter your password"
- Confirm password field
  - Label: "Confirm password"
  - Placeholder: "Confirm your password"
- Primary button: "Signup"
- Divider: "Or"
- "Continue with Google" button
- "Continue with Email" button
- Legal disclaimer with links
- Footer link: "Already have an account? Login"

**Requirements**:
- Email format validation
- Duplicate email check
- Password strength requirements:
  - Minimum 8 characters
  - Must match confirmation field
- Real-time validation feedback
- Successful signup triggers onboarding flow
- Account creation via email or social providers

---

### 1.4 Onboarding Flow

#### 1.4.1 User Intent (Step 1)
**Screen**: Page 2

**Components**:
- Progress indicator (horizontal bar, ~15% filled)
- Back button (top left)
- Skip button (top right)
- Title: "Tell us what brings you here,"
- Subtitle: "so we can help your mind find its rhythm"
- Multi-select checkboxes (light blue background when selected):
  - Find Calm and Balance
  - Unlock Insights About Myself
  - Set and achieve my goals
  - Process my emotions
  - Grow Emotionally
  - Journaling daily
- Navigation: "Next" button (full-width, blue)

**Requirements**:
- Allow multiple selections
- Visual feedback on selection (checkmark appears)
- Store user intentions for personalization
- Skip functionality available
- Can proceed without selection

---

#### 1.4.2 Age Selection (Step 2)
**Screen**: Page 3

**Components**:
- Progress indicator (~30% filled)
- Back and Skip buttons
- Title: "Tell us about your age,"
- Subtitle: "Every stage of life holds a different kind of reflection."
- Single-select options (radio button behavior):
  - Under 18
  - 18-24 Yrs
  - 25-34 Yrs
  - 35-44 Yrs
  - 45-54 Yrs
  - More than 55 Yrs
- "Next" button

**Requirements**:
- Single selection only
- Store age range for analytics and content personalization
- Handle minor users appropriately (under 18)
- Cannot select multiple ages

---

#### 1.4.3 Pronouns (Step 3)
**Screen**: Page 4

**Components**:
- Progress indicator (~45% filled)
- Title: "How we can refer to you?"
- Subtitle: "Your identity is part of your story - we honor it with care."
- Single-select options:
  - She/Her
  - He/Him
  - They/Them
  - Others
- "Next" button

**Requirements**:
- Single selection
- Store for personalized app communication
- Support custom pronouns if "Others" selected
- Respect user's gender identity throughout app

---

#### 1.4.4 Emotional Struggles (Step 4)
**Screen**: Page 5

**Components**:
- Progress indicator (~60% filled)
- Title: "Have you been struggling with?"
- Subtitle: "Emotions are mirrors - let's see which ones call to you."
- Multi-select options:
  - Depression
  - Anxiety
  - Self-love
  - Fear
  - Loneliness
  - Sleep
  - Anger
- "Next" button

**Requirements**:
- Multiple selections allowed
- Store for content personalization and insights
- Handle sensitive data with care
- May inform prompt suggestions and guides

---

#### 1.4.5 Values (Step 5)
**Screen**: Page 6

**Components**:
- Progress indicator (~70% filled)
- Title: "What matters to you most?"
- Subtitle: "Take a moment to think about the values that guide you - the things that make your inner world feel complete."
- Multi-select options:
  - Inner peace
  - Growth & learning
  - Relationships & love
  - Purposes & fulfillment
  - Clarity & awareness
  - Balance & rest
  - Practicing gratitude
  - Meditation
- "Next" button

**Requirements**:
- Multiple selections
- Inform recommended content and prompts
- Store for personalization algorithm

---

#### 1.4.6 Journaling History (Step 6)
**Screen**: Page 7

**Components**:
- Progress indicator (~80% filled)
- Title: "What's your history?"
- Subtitle: "Everyone starts somewhere - tell us how familiar you are with reflecting through words."
- Single-select options:
  - I'm new to Journaling
  - I'm journaling regularly
  - I write sometimes
  - I journal often
  - I was journaling, but stopped
- "Next" button

**Requirements**:
- Single selection
- Determines onboarding content complexity
- Influences suggested prompts and guides
- May affect tutorial/tips display

---

#### 1.4.7 Guided Prompt Preferences (Step 7)
**Screen**: Page 8

**Components**:
- Progress indicator (~85% filled)
- Title: "Guided prompts type"
- Subtitle: "Everyone starts somewhere - tell us how familiar you are with reflecting through words."
- Multi-select options:
  - Gratitude Journaling
  - Morning Reflection
  - Evening Reflection
  - Goals and Challenges
  - Healing and Release
- "Next" button

**Requirements**:
- Multiple selections
- Determines default prompt categories shown
- Customizes "Today's Goal" section
- Populates Explore > Prompts with relevant categories

---

#### 1.4.8 Interests (Step 8)
**Screen**: Page 9

**Components**:
- Progress indicator (~90% filled)
- Title: "What interests bring you joy?"
- Subtitle: "Select what you love spending time on."
- Multi-select options:
  - Writing
  - Music
  - Reading
  - Travel
  - Art
  - Nature
  - Fitness
  - Cooking
  - Photography
  - Others
- "Done" button (not "Next")

**Requirements**:
- Multiple selections
- May inform content recommendations in Explore
- Store for user profile
- Custom interests if "Others" selected

---

#### 1.4.9 Theme Customization (Step 9)
**Screen**: Page 10

**Components**:
- Progress indicator (100% filled)
- Title: "Your customisation"
- Subtitle: "Choose the colors and style that reflect your inner world — soft, calm, or full of energy."
- Section 1: "Choose Your Mood Palette"
  - Clay Calm (terracotta/brown color dot)
  - Violet Still (purple color dot)
  - Petal drift (pink color dot)
  - Breathe blue (blue color dot)
- Section 2: "Choose Your Mood Palette" (Emoji Style)
  - Grid of emoji style options (3 rows × 5 columns)
  - Different emoji design styles (outline, filled, minimal, etc.)
- "Submit" button

**Requirements**:
- Color theme selection (single select)
- Emoji style selection (single select from grid)
- Apply theme throughout app immediately
- Store preferences in user profile
- Allow theme changes later in settings
- Complete onboarding after submission

---

## 2. Home Screen (Dashboard)

**Screen**: Page 13

### 2.1 Header Section

**Components**:
- App logo/icon (top left, flame-like symbol)
- User greeting: "Hello [Name],"
- Current date: "Thu, Oct 24"
- Profile icon (top right, circular avatar)
- System status bar (time, battery, signal)

**Requirements**:
- Display personalized greeting with user's name
- Show current date dynamically
- Profile icon navigates to Profile screen
- Logo may navigate to home (if on sub-screen)

---

### 2.2 Calendar Week View

**Components**:
- Horizontal scrollable date picker
- Shows 7 days (Sun-Sat)
- Current day highlighted (blue background, white text)
- Other days: light background with day number and abbreviated name
- "View" link (blue text, calendar icon) on right side

**Requirements**:
- Highlight current day
- Allow horizontal scrolling through weeks
- Tap day to filter journal entries/insights for that date
- "View" opens calendar modal for date selection
- Show indicators for days with journal entries

---

### 2.3 Mood Check-in Widget

**Components**:
- Question: "How are you feeling today"
- 5 emoji mood options in a row:
  - Happy (smiling face)
  - Amazing (beaming face)
  - Sad (crying face)
  - Disappointed (concerned face)
  - Angry (angry face)
- Labels under each emoji
- "Start" button (blue, rounded)
- Close button (X) in top right

**Requirements**:
- Display once per day (or configurable frequency)
- Dismissible
- Selecting mood initiates mood check-in flow
- Store mood data with timestamp
- Use for mood tracking analytics
- "Start" button proceeds to extended mood flow (Pages 14-16)

---

### 2.4 Today's Quote Widget

**Components**:
- Card with light background
- Title: "Today's Quote"
- Quote text: Dynamic motivational/mindfulness quote
- Close button (X) to dismiss

**Requirements**:
- Display daily rotating quote
- Source from quote database or API
- Dismissible for the day
- Returns next day
- Quotes aligned with mindfulness/journaling themes

---

### 2.5 Reflection Cards

**Components**:

**Morning Reflection Card**:
- Sun icon (yellow/orange)
- Title: "Morning Reflection"
- Status indicator:
  - If completed: Green checkmark + "Completed"
  - If not: Action prompt

**Evening Reflection Card**:
- Moon/stars icon (purple/blue)
- Title: "Evening Reflection"
- Status: "Access your day" (if not completed)

**Requirements**:
- Two cards side-by-side (responsive layout)
- Track completion status
- Tapping card opens journal entry screen with appropriate prompt
- Visual distinction between completed/incomplete
- Reset daily
- Part of "Today's Goal" tracking

---

### 2.6 Gentle Nudges Widget

**Components**:
- Title: "Gentle Nudges"
- Nudge text: "Start your day, with a mindful breath"
- Reminder info: "Remind, Daily 9 am"
- Countdown: "Take 2 minutes before you Scroll"
- Action buttons:
  - "Snooze" (blue, filled)
  - "Remind me Later" (text link below)

**Requirements**:
- Customizable notification time (default 9 AM)
- Display configurable mindfulness prompts
- Snooze functionality (configurable duration)
- "Remind me Later" options (15m, 30m, 1h)
- Track user engagement with nudges
- Settings to enable/disable
- Dismissible

---

### 2.7 Inner Bloom Widget

**Components**:
- Title: "Inner Bloom"
- Subtitle: "Each reflection 'waters' a seed of growth."
- Visual: 5 plant growth stage icons (progressively growing)
- Progress text: "3 More Entries to Unlock"
- Insights list (3 bullet points):
  - "You've reflected 34 times so far - a consistent rhythm of selfawareness."
  - "Your tone shows 60% more calm words and fewer anxious phrases."
  - "You're learning to express gratitude more naturally - your inner growth is steady and real."
- Action buttons:
  - "Later" (outlined)
  - "See your growth" (filled blue)

**Requirements**:
- Gamification element tracking journal entries
- 5 growth stages to unlock
- Dynamic insights based on AI analysis of journal content
- Progress tracking visible
- "See your growth" navigates to detailed analytics
- Visual feedback for milestones
- Encourage consistent journaling habit
- Reset/evolve after completing all stages

---

### 2.8 Today's Goal Widget

**Components**:
- Title: "Today's Goal"
- "See All" link (top right)
- Goal list items (4 shown):
  1. **Gratitude Journal**
     - Icon: journal/notebook
     - Subtitle: "Add your writing"
     - Checkmark/status indicator
  2. **Response to today's question**
     - Icon: journal
     - Subtitle: "Add your writing"
  3. **Morning Thoughts**
     - Icon: journal
     - Subtitle: "Add your writing"
  4. **Evening Thoughts**
     - Icon: journal
     - Subtitle: "Add your writing"

**Requirements**:
- Display daily journaling goals
- Tap goal item to open journal entry with relevant prompt
- Visual indicator for completed goals
- "See All" navigates to Goals screen
- Goals personalized based on onboarding preferences
- Reset daily
- Track completion for streak/analytics

---

### 2.9 Bottom Navigation

**Components**:
- 5 navigation items (icons + labels):
  1. **Home** - House icon (active: filled blue)
  2. **Journals** - Book icon
  3. **Explore** - Compass icon (center, elevated/special)
  4. **Goals** - Target/checkmark icon
  5. **Insights** - Graph/chart icon
- Active state: Blue color
- Inactive state: Gray color

**Requirements**:
- Persistent across all main screens
- Active state indication
- Smooth transitions between tabs
- Explore tab visually prominent (center position)
- Maintain scroll position when returning to tabs

---

### 2.10 Floating Action Button (FAB)

**Components**:
- Blue circular button
- White "+" icon
- Positioned bottom right, above navigation

**Requirements**:
- Always visible on main screens
- Taps to create new journal entry
- Opens journal creation screen
- Subtle shadow/elevation for depth
- Accessible touch target (48×48dp minimum)

---

## 3. Mood Check-in Flow

### 3.1 Initial Mood Selection
**Screen**: Page 14

**Components**:
- Back button, Skip button
- Personalized greeting: "Hey, Ella .how are you feeling today"
- Question: "How are you feeling today?"
- Slider/selector with 5 moods (same as home widget)
- Visual slider indicator
- "Next" button

**Requirements**:
- Smooth slider interaction
- Or tap individual mood
- Visual feedback on selection
- Can skip entire flow
- Stores mood with timestamp

---

### 3.2 Mood Context Selection
**Screen**: Page 15

**Components**:
- Title: "What's making your evening mood good?"
- Subtitle: "You can select multiple options"
- Icon-based multi-select grid (3 columns):
  - Family (briefcase icon)
  - Family (home icon)
  - Friends (people icon)
  - Relationship (rings icon)
  - Travel (airplane icon)
  - Food (utensils icon)
  - Exercise (dumbbell icon)
  - School (graduation cap icon)
  - Health (heart icon)
- "Next" button

**Requirements**:
- Multiple selections allowed
- Visual selection state (blue background)
- Context-aware title (changes based on initial mood)
- Stores context tags
- Used for mood analytics

---

### 3.3 Detailed Emotion Selection
**Screen**: Page 16

**Components**:
- Title: "And How are you feeling about this?"
- Subtitle: "You can select multiple options"
- Icon grid (3×3):
  - Happy (smile icon)
  - Blessed (prayer hands icon)
  - Good (thumbs up icon)
  - Confused (uncertain face icon)
  - Bored (neutral face icon)
  - Awkward (grimace icon)
  - Angry (angry face icon)
  - Anxious (anxious face icon)
  - Worried (worried face icon)
- "Done" button

**Requirements**:
- Multiple selections
- Completes mood check-in flow
- Stores detailed emotion tags
- Returns to home screen
- Updates mood tracking data
- May trigger journal prompt related to mood

---

## 4. Insights Screen

### 4.1 Navigation & Layout

**Components**:
- Back button (top left)
- Title: "Insights" (centered)
- Close button (X, top right)
- Tab selector: Daily | Weekly | Monthly
- Bottom navigation (same as home)

**Requirements**:
- Three view modes
- Tab switching maintains context
- Pull to refresh
- Loading states for data analytics

---

### 4.2 Daily Insights View
**Screen**: Page 17

**Components**:

**Today Section**:
- Header: "Today" with "See all past Entries" link
- Entry cards (multiple):
  - Entry title (e.g., "Feeling grateful for today")
  - Preview text (first 2 lines)
  - Mood emoji (right side)
  - Entry type label (e.g., "Evening reflection")

**Yesterday Section**:
- Similar structure to Today
- Entry cards with previews

**Your Entries Calendar**:
- Week view (Sun-Sat)
- Checkmarks on days with entries
- "View" link to expand calendar

**Mood Patterns Graph**:
- Line chart
- Y-axis: Mood scale (5 emoji levels)
- X-axis: Days of week
- Shows mood trend over week

**Inner Bloom Section**:
- Same widget as home screen
- Growth visualization
- Action buttons

**Requirements**:
- Chronological entry display
- Tappable entries to view full content
- Real-time mood visualization
- Interactive graph (tap for details)
- Calendar integration
- Data persistence

---

### 4.3 Weekly Insights View
**Screen**: Page 18

**Components**:

**Week Navigation**:
- Previous week arrow
- Current week text: "This week Oct 17 - Oct 24"
- Next week arrow

**Weekly Report Section**:
- Title: "Weekly Report"
- Description: "Get in depth AI analysis of your entries, themes, patterns and more"
- Status: "Requires 1 more entry" (if incomplete)

**Week Comparison Cards**:
- **Last week** card:
  - Summary text
  - "See more" link
- **This week** card:
  - Summary text
  - "See more" link

**Overview Stats** (4 metric cards):
- Current streak: [number] with icon
- Highest Streak: [number] with icon
- Total writings: [number] with icon
- Days since started: [number] with icon
- Achievement message: "Amazing 2 day streak / 5 days to unlock new milestone"

**Reflection Themes**:
- Tag cloud with keywords (3 rows):
  - Row 1: Growth, Peace, Balance, Anxious, Stress, Sad
  - Row 2: Evolve, Adapt, Improve, Grateful, Still, Accept
  - Row 3: Love, Forgive, Accept, Healing, Direction, Balance
- Tags clickable for filtering

**Mood Patterns**:
- Weekly line chart (similar to daily)

**Calendar**:
- Full month view (October 2025)
- Days with entries highlighted in blue
- Selected date range highlighted
- Date picker: "Oct" dropdown, "2025" dropdown
- Navigation arrows
- "Cancel" and "OK" buttons

**Requirements**:
- Week-by-week navigation
- AI-powered weekly summary (requires minimum entries)
- Comparative insights (week over week)
- Streak tracking and gamification
- Milestone celebrations
- Tag-based filtering
- Mood trend visualization
- Full calendar integration
- Date range selection

---

### 4.4 Monthly Insights View
**Screen**: Page 19

**Components**:

**Month Navigation**:
- Previous month arrow
- Current month: "This month Oct 2025"
- Next month arrow

**Monthly Report**:
- Title: "Monthly Report"
- Description: Same as weekly
- Status: "Requires 3 more entries"

**Overview Stats** (same 4 metrics as weekly):
- Higher numbers reflecting monthly totals
- Current streak: 24
- Highest Streak: 24
- Total writings: 20
- Days since started: 25
- Achievement message

**Reflection Themes**:
- Same tag cloud format

**Mood Patterns**:
- Monthly line chart
- Smoother trend visualization

**Requirements**:
- Month-by-month navigation
- Monthly AI summary (requires minimum 3 entries)
- Long-term trend analysis
- Monthly statistics
- All-time high tracking
- Similar visualization to weekly

---

## 5. Goals Screen

### 5.1 Lists View (Active Goals)
**Screen**: Page 20

**Components**:

**Tab Navigation**:
- Lists (active)
- Set goals

**Goal Cards** (scrollable list):
Each card contains:
- Goal title
- Description text
- Progress tracker:
  - Week view (Sun-Mon-Tue-Wed-Thu-Fri-Sat)
  - Checkmarks on completed days
  - Empty circles on incomplete days
- "Start writing" button (blue)
- Heart icon (favorite/bookmark)
- More options menu (...)

**Example Goals Shown**:
1. "Reflect for 5 minutes every day"
   - Description provided
   - Weekly progress tracker
2. "Feeling disconnected from self"
   - Description provided
   - Weekly progress tracker
3. "Improve sleep habits"
   - Description provided
   - Weekly progress tracker

**Inner Bloom Widget**:
- Same as home screen
- Positioned at bottom

**FAB**:
- "+" button for adding goals

**Requirements**:
- Display active/ongoing goals
- Visual progress tracking
- Quick access to start journal entry
- Favorite/bookmark goals
- Options menu:
  - Edit goal
  - Mark as complete
  - Delete goal
  - Share goal
- Weekly reset of progress tracker
- Motivation through visualization

---

### 5.2 Set Goals View (Goal Templates)
**Screen**: Page 21

**Components**:

**Tab Navigation**:
- Lists
- Set goals (active)

**Goal Template Cards**:
Each card shows:
- Goal title
- Description
- Frequency label (e.g., "Thrice a week", "Weekly")
- "Modify" button (blue, filled)
- "+ Add goal" link (blue text)
- Bookmark icon (top right)

**Templates Shown**:
1. **Practice deep breathing**
   - "Engage in deep breathing exercises to reduce anxiety and promote relaxation"
   - Frequency: Thrice a week

2. **Celebrate small wins**
   - "Acknowledge even the quiet progress—each step matters."
   - Frequency: Weekly

3. **Weekly gratitude challenge**
   - "Let gratitude guide your mindset for the week ahead."
   - Frequency: Thrice a week

4. **Capture today's drift**
   - "Write one line about where your mind traveled today."
   - Frequency: Thrice a week

**Requirements**:
- Pre-defined goal templates
- Customize before adding:
  - Modify title
  - Edit description
  - Change frequency
  - Set start date
- Add to active goals list
- Bookmark templates for later
- Create custom goals via FAB
- Category filtering (future enhancement)

---

## 6. Journal Screen

### 6.1 Entries Tab
**Screen**: Page 22

**Components**:

**Tab Navigation**:
- Entries (active)
- Analysis

**Search & Filter**:
- Search bar with magnifying glass icon
- Filter icon (funnel/sliders)

**Past Entries Section**:
- Header: "Past Entries" with "See all" link
- Chronological grouping: Today, Yesterday, [Date]

**Entry Cards**:
Each entry displays:
- Date/time header
- "Your Mood" label with mood tags (e.g., "Confused, Calm")
- Entry type badge (e.g., "Morning Reflection", "Evening Reflection")
- Entry title
- Preview text (2-3 lines)
- "Edit" button (blue)
- Mood emoji indicator (circle, right side)
- Attachments (if present):
  - Photo thumbnails
  - Voice note waveform with play button

**Example Entries Shown**:
- Today: Morning Reflection, Evening Reflection
- Yesterday: Feeling grateful entry (with photo and audio)
- Oct 20: Morning reflection, Gratitude list
- Oct 19: "A breathing moment"

**Requirements**:
- Chronological display (newest first)
- Search functionality:
  - Search by text content
  - Search by mood
  - Search by date
  - Search by tags
- Filter options:
  - By entry type
  - By mood
  - By date range
  - By media attachments
- Entry card tap opens full view
- Edit button for modifications
- Support for:
  - Text entries
  - Photo attachments (multiple)
  - Voice notes (recording + playback)
- Infinite scroll/pagination
- Pull to refresh

---

### 6.2 Analysis Tab
**Screen**: Not shown but referenced

**Requirements**:
- AI-powered analysis of all entries
- Sentiment analysis
- Pattern recognition
- Theme extraction
- Word cloud visualization
- Emotional trends
- Growth indicators

---

## 7. Explore Screen

### 7.1 Guides Tab
**Screen**: Page 23

**Components**:

**Tab Navigation**:
- Guides (active)
- Prompts

**Section 1: Recommended**
- Large image cards (scrollable):
  - **Guided Meditation**
    - Hero image
    - Title
    - Description: "A gentle guided practice that brings your awareness back to your breath, body, and present moment."
  - **Unique takes on life**
    - Hero image
    - Description: "Fresh perspectives to help you see your journey with softer eyes."
  - **A guide to being still**
    - Hero image
    - Description

**Section 2: Listed guides**
- Horizontal scroll cards with "Premium" badge
- Cards shown:
  - "Processing emotions" - "Uncover emotions & embrace selfcompassion"
  - "Your reunion journey" - "Healing ourselves"
  - "Cultivate your inner quiet" - "Magnify what you want and retire what doesn't serve"

**Section 3: Premium guides**
- Horizontal scroll cards with "Premium" badge
- Cards shown:
  - "Intention: Empower your goals" - "Subtext"
  - "Wellness: Cultivate a fulfilling life" - "Subtext"
  - "Simplicity: Rediscover joy & let go" - "Subtext"

**Section 4: Explore by tags**
- Tag cloud (same format as Insights):
  - Growth, Peace, Balance, Anxious, Stress, Sad
  - Evolve, Adapt, Improve, Grateful, Still, Accept
  - Love, Forgive, Accept, Healing, Direction, Balance

**FAB**: Present for quick journaling

**Requirements**:
- Curated content library
- Premium content indication
- Content categories:
  - Meditation guides
  - Journaling techniques
  - Mindfulness exercises
  - Self-care practices
- Tag-based filtering
- Content preview before access
- Premium content gate (subscription required)
- Bookmark/save guides
- Track completed guides
- Recommendation algorithm based on:
  - Onboarding preferences
  - Journal content
  - Mood patterns

---

### 7.2 Prompts Tab
**Screen**: Page 24

**Components**:

**Tab Navigation**:
- Guides
- Prompts (active)

**Prompt Categories** (each with "More" link and "+ Add Prompts"):

1. **Text Suggestions**:
   - "How can I show kindness to myself today?"
   - "What moment from today stands out the most?"
   - "What thoughts kept returning today?"
   - "What am I avoiding, and why?"

2. **Morning**:
   - "What is one thing I am grateful for this morning?"
   - "What is one intention I want to set for today?"
   - "A positive affirmation for today"

3. **Evening**:
   - "What went well today?"
   - "How did I feel throughout the day?"
   - "A closing thought for the day"

4. **Gratitude Prompts**:
   - "Three things I'm grateful for?"
   - "Who is one person I appreciate today, and why?"
   - "What simple thing today brought me peace?"

**Requirements**:
- Pre-defined prompt library
- Categorized prompts:
  - Time-based (Morning, Evening)
  - Theme-based (Gratitude, Healing, Goals)
  - General reflection
- Custom prompt creation (+ Add Prompts)
- Tap prompt to start journal entry
- "More" expands category
- Personalized recommendations
- Random daily prompt
- Prompt history tracking
- Favorite/bookmark prompts

---

## 8. Journal Entry Creation/Editing

### 8.1 Free Writing Mode
**Screen**: Page 27

**Components**:

**Header**:
- Back button
- Date: "Thu, Oct 24"
- Close button (X)

**Content Area**:
- Prompt question: "What's on your mind?"
- Placeholder: "Write here"
- Music player link: "Play Music" (blue, top right)
- Large text input area with sample content shown

**Media Attachments**:
- "+ Add voice note" button (blue icon + text)

**Bottom Toolbar**:
- Microphone icon (voice recording)
- Mute/speaker icon (toggle audio)
- Image icon (photo attachment)
- "Prompts" button with menu icon

**Action Buttons**:
- "Finish" (outlined, secondary)
- "AI Suggest" (filled blue, primary)

**Requirements**:
- Auto-save drafts
- Rich text support
- Character/word count (optional)
- Background music integration:
  - Ambient/focus music
  - Play/pause controls
  - Volume control
- Voice recording:
  - Record directly in app
  - Waveform visualization
  - Playback controls
  - Attach to entry
- Photo attachments:
  - Camera access
  - Gallery access
  - Multiple photos
  - Basic editing (crop, rotate)
- Prompt suggestions:
  - Bottom sheet/modal
  - Categorized prompts
  - Tap to insert prompt
- AI suggestions:
  - Writing prompts
  - Sentence completions
  - Mood-based suggestions
- Finish actions:
  - Save entry
  - Add to journal
  - Update insights
  - Trigger mood analysis

---

### 8.2 Prompted Writing Mode
**Screen**: Page 28

**Components**:
- Same layout as free writing
- Prompt header: "Evening reflection"
- Specific prompt: "A closing thought for the day?"
- Content area with response
- All same features (music, voice, etc.)

**Requirements**:
- Prompt displayed prominently
- Optional prompt (can change or remove)
- Same features as free writing
- Prompt metadata saved with entry
- Organized by prompt type

---

## 9. AI Analysis Screen
**Screen**: Page 25

**Components**:

**Header**:
- Back button
- Date: "Thu, Oct 24"
- Close button

**Main Prompt**:
- "What's on your mind?" heading

**Analysis Sections** (expandable cards):

1. **What's on your mind?**
   - Long-form AI-generated narrative analysis
   - Example: Analyzes the day's entries with poetic, mindful language
   - Share arrow button

2. **Insight**
   - Concise summary of key insights
   - Example: "You moved through the day with gentle awareness..."
   - Share button

3. **Mood & Topics**
   - Brief mood summary
   - Example: "Calm with mild stress, overall grounded..."
   - Share button

**Action Buttons**:
- "Set Goals" (outlined)
- "Continue" (filled blue)

**Requirements**:
- AI-powered analysis of journal entries
- Natural language generation
- Personalized insights
- Sentiment analysis
- Pattern recognition
- Growth indicators
- Shareable sections
- "Set Goals" creates goals based on insights
- "Continue" returns to journaling
- Analysis updates with new entries
- Store analysis history

---

## 10. Profile/Settings Screen
**Screen**: Page 26

**Components**:

**Header**:
- Back button
- Title: "Profile"
- Close button

**Profile Card**:
- Profile avatar (circular, placeholder icon)
- Name: "Ella adrina"
- Email: "ellaadrina202@gmail.com"
- Progress: "Profile completed: 80% completed"
- "Edit" button

**Account Section**:
1. **Account**
   - Icon: User profile
   - Email display
   - Arrow/chevron

2. **Subscriptions**
   - Icon: Bell
   - Status: "No Active Subscriptions, Manage your plans and pricing"
   - Expandable arrow

3. **Export Journal**
   - Icon: Upload/share
   - Options: "Archive or PDF"
   - Arrow

4. **Sync**
   - Icon: Refresh/sync
   - Status: "Last updated yesterday"
   - Arrow

5. **Theme**
   - Icon: Palette
   - "Select your theme"
   - Expandable arrow

6. **Style**
   - Icon: Emoji
   - "Select your emoji style"
   - Expandable arrow

7. **Notifications**
   - Icon: Bell
   - "Manage your reminders"
   - Expandable arrow

**Myndrrift Section**:
1. **What's Myndrrift**
   - Icon: Info/document
   - Arrow

2. **Share Myndrrift**
   - Icon: Share
   - Arrow

3. **Terms of use**
   - Icon: Document
   - Arrow

**FAB**: Present

**Requirements**:

**Profile Management**:
- Edit profile information
- Upload profile photo
- Change email
- Profile completion tracking
- Progress incentive

**Subscription Management**:
- View current plan
- Upgrade to premium
- Manage billing
- View premium features
- Cancel subscription

**Export Functionality**:
- Export all entries as:
  - PDF (formatted)
  - Text archive
  - JSON backup
- Date range selection
- Email or download

**Sync**:
- Cloud backup
- Cross-device sync
- Last sync timestamp
- Manual sync trigger
- Sync settings

**Theme Settings**:
- Color palette options (from onboarding)
- Dark mode toggle
- Custom theme creation
- Preview before applying

**Emoji Style**:
- Multiple emoji sets
- Preview styles
- Apply globally

**Notification Settings**:
- Gentle Nudges:
  - Enable/disable
  - Time selection
  - Frequency
  - Custom messages
- Daily reminders
- Streak notifications
- Milestone celebrations
- Goal reminders

**App Information**:
- About the app
- Version number
- Share app with friends
- Rate app
- Privacy policy
- Terms of service
- Support/Contact

---

## 11. Technical Requirements

### 11.1 Platform Support
- **iOS**: 14.0+
- **Android**: API 23+ (Android 6.0 Marshmallow)
- Flutter 3.x framework
- Portrait orientation only

### 11.2 Performance
- App launch: < 2 seconds
- Screen transitions: < 300ms
- Journal entry save: < 1 second
- Image upload: Progress indicator
- Offline mode support

### 11.3 Data & Privacy
- End-to-end encryption for journal entries
- Local database (SQLite/Hive)
- Cloud backup (optional, premium)
- GDPR compliant
- Data export functionality
- Account deletion (complete data removal)
- No third-party data sharing
- Secure authentication (OAuth 2.0)

### 11.4 Accessibility
- Font scaling support (up to 200%)
- Screen reader support
- High contrast mode
- Minimum touch target: 48×48dp
- Color-blind friendly palettes
- Voice input support

### 11.5 Analytics & Monitoring
- Crash reporting (Firebase Crashlytics)
- User analytics (privacy-focused)
- Performance monitoring
- Heatmaps for UX optimization
- A/B testing capability

### 11.6 Backend Requirements
- RESTful API or GraphQL
- Authentication service
- Cloud storage for media
- AI/ML service for analysis:
  - Sentiment analysis
  - Pattern recognition
  - Natural language processing
- Push notification service
- Subscription/payment integration

### 11.7 Security
- Biometric authentication (Face ID, Touch ID, Fingerprint)
- Passcode lock
- Secure token storage
- HTTPS only
- Certificate pinning
- Session timeout

---

## 12. Feature Summary by Priority

### Phase 1 (MVP)
- ✅ Authentication (Email, Google, Apple)
- ✅ Onboarding flow (all steps)
- ✅ Home screen (dashboard)
- ✅ Basic journal entry (text only)
- ✅ Mood check-in (basic)
- ✅ Daily/weekly insights
- ✅ Profile/settings
- ✅ Bottom navigation

### Phase 2
- Voice notes
- Photo attachments
- AI analysis
- Advanced mood tracking
- Goals system
- Streaks & gamification
- Export functionality
- Push notifications

### Phase 3
- Premium content (guides)
- Meditation integration
- Music player
- AI writing suggestions
- Social sharing
- Community features
- Advanced analytics
- Customization options

---

## 13. Content Requirements

### 13.1 Prompts Library
Minimum 100 prompts across categories:
- Morning reflection (20)
- Evening reflection (20)
- Gratitude (15)
- Goals & challenges (15)
- Emotional processing (15)
- Self-discovery (15)

### 13.2 Quotes Database
- Minimum 365 unique quotes
- Categories: mindfulness, growth, gratitude, resilience
- Daily rotation algorithm

### 13.3 Guides Content
- 10+ free guides
- 20+ premium guides
- Categories: meditation, journaling techniques, emotional wellness
- Multimedia support (text, audio, video)

### 13.4 UI Copy
All UI text following the mindful, poetic tone:
- "Quiet your noise, trace your patterns..."
- "Welcome back to your inner world"
- "Each reflection waters a seed of growth"
- Consistent voice throughout app

---

## 14. Design System

### 14.1 Color Palettes
Based on mood themes (from onboarding):
1. **Clay Calm**: Terracotta/browns (#D4A574, #8B7355)
2. **Violet Still**: Purples (#9B8DC7, #6B5B95)
3. **Petal Drift**: Pinks (#F7B5CA, #E89BB5)
4. **Breathe Blue**: Blues (#5B9BD5, #4A7BA7)

**System Colors**:
- Primary: #4A90E2 (blue)
- Success: #5CB85C (green)
- Warning: #F0AD4E (orange)
- Error: #D9534F (red)
- Text Primary: #2C3E50
- Text Secondary: #7F8C8D
- Background: #F8F9FA
- Card Background: #FFFFFF

### 14.2 Typography
- **Headers**: SF Pro Display / Roboto (bold)
- **Body**: SF Pro Text / Roboto (regular)
- **Accent**: Italic for quotes/poetic text

**Sizes**:
- H1: 28sp
- H2: 24sp
- H3: 20sp
- Body: 16sp
- Caption: 14sp

### 14.3 Spacing
- Base unit: 8dp
- Margins: 16dp (mobile), 24dp (tablet)
- Card padding: 16dp
- Button height: 48dp

### 14.4 Components
- Rounded corners: 12dp (cards), 24dp (buttons)
- Elevation: 2dp (cards), 4dp (FAB)
- Transitions: 300ms ease-in-out
- Icons: 24×24dp standard

---

## 15. User Flows

### 15.1 First Time User
1. Land on welcome screen
2. Choose "Let's Begin"
3. Complete 9-step onboarding
4. Arrive at home screen
5. See tutorial tooltips (optional)
6. Create first journal entry

### 15.2 Daily Journaling
1. Open app (biometric unlock)
2. See home dashboard
3. Check mood widget (optional)
4. Tap "Morning Reflection" goal
5. Write entry with prompts
6. Add voice note (optional)
7. Finish entry
8. View AI analysis
9. Continue or set goals

### 15.3 Insights Review
1. Navigate to Insights tab
2. View daily entries
3. Check mood patterns graph
4. Switch to weekly view
5. Read AI-generated summary
6. Explore reflection themes
7. Celebrate streak milestone

### 15.4 Goal Setting
1. Navigate to Goals tab
2. Browse goal templates
3. Tap "Modify" on template
4. Customize frequency
5. Add to active goals
6. Track progress weekly
7. Complete and celebrate

---

## 16. Success Metrics

### 16.1 User Engagement
- Daily Active Users (DAU)
- Weekly Active Users (WAU)
- Retention: D1, D7, D30
- Average session duration
- Entries per active user per week
- Streak length distribution

### 16.2 Feature Adoption
- Onboarding completion rate
- Mood check-in usage
- Voice note usage
- Photo attachment usage
- Prompts vs free writing ratio
- Goals feature adoption
- Insights screen visits

### 16.3 Business Metrics
- Free to premium conversion rate
- Premium subscriber retention
- Average revenue per user (ARPU)
- Lifetime value (LTV)
- Churn rate

### 16.4 Quality Metrics
- App crash rate < 0.1%
- Average app rating > 4.5 stars
- Support ticket volume
- Bug resolution time

---

## End of Requirements Document

**Total Screens Analyzed**: 28 pages
**Feature Areas**: 16 major sections
**Components**: 100+ unique UI components
**User Flows**: 15+ distinct flows
