import 'package:isar/isar.dart';

part 'walk_session.g.dart';

@collection
class WalkSession {
  Id? id;

  // Timing
  DateTime startTime = DateTime.now();
  DateTime? endTime;
  int durationInSeconds = 0;

  // Metrics
  double distanceInMeters = 0.0;
  int steps = 0;
  double calories = 0.0;
  double averagePace = 0.0; // minutes per km

  // Mood (optional)
  String? mood; // 'great', 'normal', 'tired', 'stressed', 'energetic'

  // Tracking mode
  String trackingMode = 'both'; // 'location', 'steps', 'both'

  // Elevation (optional)
  double? elevationGain;
  double? elevationLoss;

  // Pause tracking
  int totalPauseDurationInSeconds = 0;
  List<DateTime> pauseTimes = [];
  List<DateTime> resumeTimes = [];

  WalkSession();

  WalkSession.create({
    required this.startTime,
    this.trackingMode = 'both',
  });

  // Helper getters
  @ignore
  Duration get duration => Duration(seconds: durationInSeconds);

  @ignore
  double get distanceInKm => distanceInMeters / 1000;

  String get formattedDuration {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    if (hours > 0) {
      return '${hours}h ${minutes}m ${seconds}s';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }

  String get formattedDistance {
    if (distanceInKm >= 1) {
      return '${distanceInKm.toStringAsFixed(2)} km';
    } else {
      return '${distanceInMeters.toStringAsFixed(0)} m';
    }
  }

  String get formattedPace {
    if (averagePace == 0) return '--:--';
    final minutes = averagePace.floor();
    final seconds = ((averagePace - minutes) * 60).floor();
    return '$minutes:${seconds.toString().padLeft(2, '0')} /km';
  }
}
