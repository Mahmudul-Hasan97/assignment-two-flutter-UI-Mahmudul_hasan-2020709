# Assignment 2: Flutter UI

A 4-page student study app built from the course Figma design.

**Pages:** Home · Tasks · Profile · Progress

**Navigation:** a `PageView` controlled by a `PageController`, connected to a bottom `NavigationBar`.
Tapping a tab calls `animateToPage()`; swiping updates the selected tab via `onPageChanged`.

## Project structure

```
lib/
├── main.dart            # App + PageView/PageController + bottom navigation
├── student_info.dart    # Student's personal details (used on Home & Profile)
├── theme.dart           # Colors
├── widgets/common.dart  # Reusable cards, chips, headers, progress bars
└── pages/
    ├── home_page.dart
    ├── tasks_page.dart
    ├── profile_page.dart
    └── progress_page.dart
```

## Run

```bash
flutter pub get
flutter run
```
