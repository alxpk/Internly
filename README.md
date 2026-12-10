# Internly — Document Your Journey

A clean, responsive Flutter internship journal and progress tracker built with Material 3. **Internly** helps student interns log daily activities, track tasks and moods, capture work outfits (OOTD), visualize internship milestones, and prepare structured logbook reports for university submission.

---

## Features

- **Onboarding & Authentication Flow** — Minimalist landing screen with dedicated registration (`Join Internly`) and login (`Welcome Back`) screens with form validation.
- **Today Dashboard** — Track current internship day progress (`Day 12 of 70`), check in daily mood with AI feedback banner, review weekly consistency (`M–F`), attach a daily work outfit (`Today's OOTD`), and manage an interactive daily task checklist.
- **Quick Diary Entry** — Structured reflection prompts (*What did you work on?*, *What did you learn?*, *Any challenges?*), work photo attachment, 5-level emoji mood picker, 5-star day rating, and quick voice-dictation action.
- **Journal Calendar & Log Detail** — Interactive monthly calendar highlighting logged dates, quick access to recent activity, full entry detail view (duration, category, location, supervisor, completion status), and a one-tap **Export for University** PDF action.
- **Progress & Skill Analytics** — Custom-painted circular completion ring (`Day 29 / 70`), 2×2 key metrics (*Skills learned*, *Entries recorded*, *Tasks completed*, *Current streak*), skill development breakdown (*Technical*, *Communication*, *Teamwork*), and **Ask InternAI** insights.
- **Intern Profile & Preferences** — Role and status badges, internship period and supervisor details, account settings, and Dark Mode / Weekly Report toggles.
- **Adaptive Layout** — Automatically adapts between a **mobile bottom navigation bar** (`< 900px`) and a **desktop top navigation bar + multi-column bento grids** (`≥ 900px`), plus a quick-switch navigation drawer.

---

## Screenshots

### Onboarding & Authentication

| Landing | Login | Register |
| :---: | :---: | :---: |
| <img src="docs/screenshots/01_landing.png" alt="Landing Screen" width="240" /> | <img src="docs/screenshots/02_login.png" alt="Login Screen" width="240" /> | <img src="docs/screenshots/03_register.png" alt="Register Screen" width="240" /> |

### Daily Dashboard & Journal

| Today Dashboard | Journal Calendar | Journal Log Detail |
| :---: | :---: | :---: |
| <img src="docs/screenshots/04_today.png" alt="Today Dashboard" width="240" /> | <img src="docs/screenshots/05_journal_calendar.png" alt="Journal Calendar" width="240" /> | <img src="docs/screenshots/06_journal_detail.png" alt="Journal Log Detail" width="240" /> |

### Reflection, Analytics & Profile

| Today's Diary | Progress & Analytics | Profile & Settings |
| :---: | :---: | :---: |
| <img src="docs/screenshots/07_quick_diary.png" alt="Quick Diary" width="240" /> | <img src="docs/screenshots/08_progress.png" alt="Progress & Analytics" width="240" /> | <img src="docs/screenshots/09_profile.png" alt="Profile Screen" width="240" /> |

---

## Tech Stack

- **Framework:** [Flutter](https://flutter.dev/) (Material 3, cross-platform mobile, web & desktop)
- **Language:** Dart (`sdk: ^3.14.0`)
- **UI Package:** `material_ui` (`^1.1.0`), `cupertino_icons` (`^1.0.8`)
- **Design System:** Custom calm sage-and-stone theme (`InternlyColors`, `InternlyTextStyles`, `InternlyTheme`) in `lib/theme/internly_theme.dart`

---

## Project Structure

```text
lib/
├── main.dart                           # App entry point & named route table
├── theme/
│   └── internly_theme.dart             # Color tokens, typography scale, shadows & ThemeData
└── screens/
    ├── landing_screen.dart             # Welcome / entry screen
    ├── login_screen.dart               # Sign-in form
    ├── register_screen.dart            # Account creation form
    ├── home_shell.dart                 # Adaptive navigation shell (top bar, bottom nav & drawer)
    ├── today_screen.dart               # Daily status, mood, weekly tracker, OOTD & tasks
    ├── journal_calendar_screen.dart    # Monthly logbook calendar & university export
    ├── journal_detail_screen.dart      # Individual journal log details & metadata
    ├── quick_diary_screen.dart         # Structured daily diary reflection form
    ├── progress_screen.dart            # Progress ring, metrics & skill bars
    └── profile_screen.dart             # Intern profile, internship details & preferences
test/
└── widget_test.dart                    # End-to-end widget navigation flow test
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and added to `PATH`
- An emulator, connected mobile device, desktop target, or Chrome/Edge browser

### Run Locally

1. **Clone the repository**
   ```bash
   git clone https://github.com/alxpk/Internly.git
   cd Internly
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # Mobile / default connected device
   flutter run

   # Web (Chrome)
   flutter run -d chrome

   # Windows desktop (requires Visual Studio C++ desktop workload)
   flutter run -d windows
   ```

4. **Run widget tests**
   ```bash
   flutter test
   ```

---

## Current Status

This repository currently showcases the complete interactive **UI/UX prototype** with local in-memory state and sample data. Planned next steps include backend authentication, persistent cloud/local storage, real image picker integration, and PDF generation for university logbooks.
