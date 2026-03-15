import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import 'core/theme/app_theme.dart';
import 'models/user_profile.dart';
import 'models/walk_session.dart';
import 'models/gps_path.dart';
import 'models/daily_summary.dart';
import 'models/goals.dart';
import 'models/streaks.dart';
import 'database/isar_provider.dart';
import 'features/onboarding/screens/splash_screen.dart';
import 'services/tracking_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize Isar database
  final dir = await getApplicationDocumentsDirectory();
  final isar = await Isar.open(
    [
      UserProfileSchema,
      WalkSessionSchema,
      GPSPathSchema,
      DailySummarySchema,
      GoalsSchema,
      StreaksSchema,
    ],
    directory: dir.path,
    inspector: true,
  );

  runApp(
    ProviderScope(
      overrides: [
        isarProvider.overrideWithValue(isar),
      ],
      child: const PathPulseApp(),
    ),
  );
}

class PathPulseApp extends ConsumerWidget {
  const PathPulseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'PathPulse',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      home: const SplashScreen(),
    );
  }
}
