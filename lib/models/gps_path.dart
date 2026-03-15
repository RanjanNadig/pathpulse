import 'package:isar/isar.dart';

part 'gps_path.g.dart';

@collection
class GPSPath {
  @Id()
  int? id;

  // Reference to the walk session
  final int sessionId;

  // GPS coordinates
  final double latitude;
  final double longitude;

  // Timestamp of the point
  final DateTime timestamp;

  // Accuracy in meters
  final double accuracy;

  // Altitude (optional)
  final double? altitude;

  // Speed in m/s (optional)
  final double? speed;

  GPSPath({
    required this.sessionId,
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    required this.accuracy,
    this.altitude,
    this.speed,
  });

  // Check if accuracy is acceptable (less than 30 meters)
  bool get isAccurate => accuracy < 30;
}
