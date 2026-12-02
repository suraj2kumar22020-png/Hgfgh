# Raasta — Career Roadmap App

Raasta helps students decide what to do after Class 10: step-by-step roadmaps for 250+ career fields — what to study, which exams to take, how long each step takes, and what comes next.

This repository contains the Flutter app code. The roadmap data itself is published as open data in [raasta-roadmaps](https://github.com/suraj2kumar22020-png/raasta-roadmaps).

## Features

- **Step-by-step roadmaps for 250+ fields** — Medical, Engineering, ITI, Law, Design, Media, Defence, Government, Commerce, Science, Arts, Agriculture, Education, Sports and more, drawn as a winding light path from the first step up to the goal.
- **Fully offline** — no internet connection and no account needed; all data ships inside the app.
- **Hindi and English** — the whole app, roadmaps included, works in the language chosen on the first screen.
- **My Path** — save a field as your goal and track your progress step by step.
- **Padhai Plan** — a study plan attached to your chosen roadmap.
- **Aaj (Today) page** — exam countdown, daily streak, routine and tasks, plus a Field of the Week.
- **Compare fields** — side-by-side comparison of total duration, time to first job, cost band, number of steps and career directions.
- **Scholarships and success stories** — real scholarship schemes and real achievers per field, shown right on the roadmap.
- **Monthly progress card** — a shareable summary of completed steps, streak and goal progress.
- **Data backup** — export and import goals, plans, progress and settings as a single file, fully offline.
- **Home-screen widget and reminders** — a home widget plus daily notifications and exam-countdown alerts (30, 15, 7 and 1 days before).

## Screenshots

![Raasta home screen](screenshots/13_home_compact_top.png)

## Tech stack

- **Flutter** (Dart SDK ^3.5.4), Material Design
- **State management:** Riverpod (`flutter_riverpod`)
- **Navigation:** `go_router`
- **Local database:** Drift (SQLite) via `drift` and `sqlite3_flutter_libs`
- **Notifications and widget:** `flutter_local_notifications`, `home_widget`
- **Fonts (bundled):** Nunito, Noto Sans, Noto Sans Devanagari

## Building and running

Requirements: Flutter SDK (Dart ^3.5.4) and an Android device or emulator (minSdk 24).

```bash
flutter pub get
flutter run          # debug build on a connected device or emulator
flutter test         # run the test suite
flutter analyze      # static analysis
```

Release APKs are built by GitHub Actions and published under [Releases](https://github.com/suraj2kumar22020-png/Hgfgh/releases) (`apk-latest`).

- Full build history and decisions: [BUILD_NOTES.md](BUILD_NOTES.md)
- APK build guide (Hindi): [APK_KAISE_BANEGA.md](APK_KAISE_BANEGA.md)

## Data

The roadmap graph — 1,614 nodes across 250 fields, with Hindi and English text, step durations, 22 scholarships and success stories for 68 fields — is maintained as open data in [raasta-roadmaps](https://github.com/suraj2kumar22020-png/raasta-roadmaps) and bundled with the app under `assets/data/`.

## Contributing

Bug reports and feature suggestions are welcome as GitHub issues in this repository. Contributions to the roadmap data itself — new fields, corrections, Hindi names — belong in the [raasta-roadmaps](https://github.com/suraj2kumar22020-png/raasta-roadmaps) repository.

## Related

- Open roadmap data: [raasta-roadmaps](https://github.com/suraj2kumar22020-png/raasta-roadmaps)

Built by **Shivaluck** — Video Creator · Web Developer · App Developer.
