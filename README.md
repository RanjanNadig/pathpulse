# PathPulse - Offline Walking Tracker

A premium offline-first Flutter Android application for personal walking and activity tracking.

## Features

### Core Functionality
- **GPS Route Tracking** - Record your walking routes with precision GPS tracking
- **Step Counter** - Track steps using the device pedometer sensor
- **Distance & Pace Calculation** - Real-time distance and pace metrics
- **Calorie Estimation** - MET-based calorie burn calculation using your profile data
- **Offline Maps** - OpenStreetMap tiles with local caching for offline use
- **Background Tracking** - Continue tracking when screen is locked or app is backgrounded

### Data Management
- **Local Database** - All data stored locally using Isar database
- **Backup & Restore** - Export/import database files for data backup
- **No Cloud Required** - Fully functional without internet connection

### User Experience
- **Modern UI** - Clean, card-based design with geometric visual language
- **Dark Mode** - True AMOLED black dark theme
- **Accent Colors** - Choose from Neon Green, Neon Red, or Neon Yellow
- **Animated Charts** - Weekly progress visualization with fl_chart
- **Route Replay** - Animate your walking routes on the map

### Tracking Features
- **Activity Goals** - Daily step and distance goals
- **Streak Tracking** - Track consecutive days of activity
- **Mood Logging** - Record how you felt during each walk
- **Session History** - Browse and review past walking sessions

## Requirements

- Flutter SDK 3.2.0 or higher
- Dart SDK 3.2.0 or higher
- Android SDK 21+ (Android 5.0 Lollipop or higher)
- Device with GPS sensor
- Device with step counter sensor (optional, steps can be estimated from GPS)

## Getting Started

### 1. Install Flutter

Follow the official Flutter installation guide:
https://docs.flutter.dev/get-started/install

### 2. Clone or Download the Project

```bash
cd pathpulse
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Generate Isar Database Code

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 5. Run the App

```bash
# Debug mode
flutter run

# Release mode
flutter run --release
```

### 6. Build APK

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release
```

The APK will be located at:
- Debug: `build/app/outputs/flutter-apk/app-debug.apk`
- Release: `build/app/outputs/flutter-apk/app-release.apk`

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── core/
│   ├── theme/
│   │   └── app_theme.dart    # Theme configuration
│   ├── constants/
│   │   └── app_constants.dart # App constants
│   └── utils/
│       └── helpers.dart      # Utility functions
├── models/
│   ├── user_profile.dart     # User profile model
│   ├── walk_session.dart     # Walking session model
│   ├── gps_path.dart         # GPS coordinate model
│   ├── daily_summary.dart    # Daily summary model
│   ├── goals.dart            # Goals model
│   └── streaks.dart          # Streaks model
├── services/
│   ├── location_service.dart # GPS tracking service
│   ├── step_service.dart     # Step counting service
│   └── tracking_service.dart # Main tracking coordinator
├── database/
│   └── isar_provider.dart    # Database configuration
└── features/
    ├── dashboard/
    │   └── screens/
    │       └── dashboard_screen.dart
    ├── walk/
    │   └── screens/
    │       └── walk_screen.dart
    ├── history/
    │   └── screens/
    │       ├── history_screen.dart
    │       └── session_detail_screen.dart
    ├── profile/
    │   ├── screens/
    │   │   └── profile_screen.dart
    │   └── providers/
    │       └── profile_provider.dart
    ├── settings/
    │   └── screens/
    │       └── settings_screen.dart
    └── onboarding/
        └── screens/
            ├── splash_screen.dart
            └── onboarding_screen.dart
```

## Permissions

The app requires the following Android permissions:

| Permission | Purpose |
|------------|---------|
| `ACCESS_FINE_LOCATION` | GPS tracking |
| `ACCESS_COARSE_LOCATION` | Fallback location |
| `ACCESS_BACKGROUND_LOCATION` | Background tracking |
| `ACTIVITY_RECOGNITION` | Step counting |
| `FOREGROUND_SERVICE` | Background tracking service |
| `FOREGROUND_SERVICE_LOCATION` | Location foreground service |
| `FOREGROUND_SERVICE_HEALTH` | Health foreground service (Android 14+) |
| `POST_NOTIFICATIONS` | Notification for tracking (Android 13+) |
| `WAKE_LOCK` | Keep tracking active |
| `READ_EXTERNAL_STORAGE` | Import database backup |
| `WRITE_EXTERNAL_STORAGE` | Export database backup |
| `INTERNET` | Download map tiles |

## Troubleshooting

### Build Issues

If you encounter build issues, try:

```bash
# Clean the project
flutter clean

# Get dependencies again
flutter pub get

# Run build_runner
flutter pub run build_runner build --delete-conflicting-outputs
```

### Location Not Working

1. Make sure location permissions are granted
2. Enable location services in device settings
3. For Android 10+, grant "Allow all the time" location permission for background tracking

### Step Counter Not Working

1. Some devices don't have a step counter sensor
2. The app will estimate steps from distance in this case
3. Make sure ACTIVITY_RECOGNITION permission is granted (Android 10+)

### Map Tiles Not Loading

1. First-time use requires internet to download map tiles
2. Tiles are cached locally for offline use
3. Clear app data to re-download tiles if needed

## Technology Stack

- **Flutter** - Cross-platform UI framework
- **Riverpod** - State management
- **Isar Database** - Local NoSQL database
- **flutter_map** - Map rendering with OpenStreetMap
- **geolocator** - GPS location services
- **pedometer** - Step counting sensor
- **fl_chart** - Charts and graphs
- **flutter_animate** - UI animations

## License

This project is for personal use.

---

Built with ❤️ using Flutter
