# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Install dependencies
flutter pub get

# Generate code (Isar schemas + Riverpod providers) — run after changing models or providers
flutter pub run build_runner build --delete-conflicting-outputs

# Run app
flutter run

# Build APK
flutter build apk --release

# Clean rebuild (use when build fails unexpectedly)
flutter clean && flutter pub get && flutter pub run build_runner build --delete-conflicting-outputs
```

Requirements: Flutter SDK 3.2.0+, Android SDK 21+, device with GPS sensor.

## Architecture

PathPulse is an **offline-first GPS walking tracker**. All data is stored locally using Isar (NoSQL). There is no backend or network dependency except for map tile caching.

### Folder structure

```
lib/
├── main.dart                   # App entry, Isar initialization with all schema collections
├── core/
│   ├── theme/                  # Material 3 theme, 3 neon accent colors
│   ├── constants/              # GPS settings, MET values, goals config, mood list
│   ├── utils/helpers.dart      # Calorie (MET-based), pace, distance (Haversine) calculators
│   └── widgets/                # Shared widgets
├── models/                     # Isar schema classes (each has auto-generated .g.dart)
├── services/
│   ├── location_service.dart   # GPS via geolocator, route waypoints
│   ├── step_service.dart       # Pedometer integration
│   └── tracking_service.dart  # Orchestrates location + step services, session state
├── database/
│   └── isar_provider.dart      # Isar instance provider, backup/restore logic
└── features/                   # Feature modules
    ├── walk/                   # Main tracking UI with live flutter_map
    ├── dashboard/              # Daily stats, goal progress
    ├── history/                # Past sessions + session detail/replay
    ├── profile/                # User profile (BMI/BMR calculations)
    ├── settings/               # Theme and accent color preferences
    └── onboarding/             # Splash + first-run onboarding
```

### State management (Riverpod)

- `trackingServiceProvider` — active walk session state (StateNotifierProvider)
- `locationServiceProvider`, `stepServiceProvider` — sensor state (StateNotifierProvider)
- `userProfileProvider` — user profile (StateNotifierProvider in `features/profile/providers/`)
- Theme mode and accent color use `StateProvider`

### Database (Isar)

Six collections opened in `main.dart`: `UserProfile`, `WalkSession`, `GPSPath`, `DailySummary`, `Goals`, `Streaks`. Schema classes live in `lib/models/`. After changing any model, re-run `build_runner`.

### Background tracking

Uses `flutter_background_service` + `flutter_local_notifications` to keep GPS running when the app is backgrounded. Relevant permissions are declared in `AndroidManifest.xml`.

### Code generation

Any file using `@riverpod` annotations or Isar `@collection` annotations requires running `build_runner`. Generated files end in `.g.dart` and are committed to the repo.
