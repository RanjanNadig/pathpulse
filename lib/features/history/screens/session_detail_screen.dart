import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../providers/sessions_provider.dart';
import '../../profile/providers/profile_provider.dart';
import '../../../core/utils/helpers.dart';

class SessionDetailScreen extends ConsumerStatefulWidget {
  final int sessionId;

  const SessionDetailScreen({super.key, required this.sessionId});

  @override
  ConsumerState<SessionDetailScreen> createState() => _SessionDetailScreenState();
}

class _SessionDetailScreenState extends ConsumerState<SessionDetailScreen> with TickerProviderStateMixin {
  MapController? _mapController;
  AnimationController? _replayController;
  bool _isReplaying = false;
  int _replayIndex = 0;
  List<LatLng> _routePoints = [];

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _replayController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );

    _replayController!.addListener(() {
      if (_routePoints.isNotEmpty) {
        setState(() {
          _replayIndex = (_replayController!.value * _routePoints.length).floor();
          if (_replayIndex >= _routePoints.length) {
            _replayIndex = _routePoints.length - 1;
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _mapController?.dispose();
    _replayController?.dispose();
    super.dispose();
  }

  void _startReplay() {
    setState(() {
      _isReplaying = true;
      _replayIndex = 0;
    });
    _replayController!.forward(from: 0).then((_) {
      setState(() {
        _isReplaying = false;
      });
    });
  }

  void _stopReplay() {
    _replayController!.stop();
    setState(() {
      _isReplaying = false;
      _replayIndex = _routePoints.length - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final sessionAsync = ref.watch(sessionProvider(widget.sessionId));
    final pathAsync = ref.watch(sessionPathProvider(widget.sessionId));
    final accentColor = ref.watch(currentAccentColorProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return sessionAsync.when(
      data: (session) {
        if (session == null) {
          return Scaffold(
            body: Center(child: Text('Session not found', style: TextStyle(color: accentColor))),
          );
        }

        return Scaffold(
          backgroundColor: isDark ? const Color(0xFF000000) : const Color(0xFFF5F5F5),
          appBar: AppBar(
            title: Text(
              DateFormat('MMM d, yyyy').format(session.startTime as DateTime),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            actions: [
              IconButton(
                onPressed: () => _showDeleteDialog(context, session.id as int),
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
          body: pathAsync.when(
            data: (pathPoints) {
              // Store route points for replay
              if (_routePoints.isEmpty && pathPoints.isNotEmpty) {
                _routePoints = pathPoints.map((p) => LatLng(p.latitude, p.longitude)).toList();
              }

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Map
                    SizedBox(
                      height: 300,
                      child: _buildMap(pathPoints, accentColor, isDark),
                    ),

                    // Replay controls
                    if (pathPoints.isNotEmpty) _buildReplayControls(accentColor, isDark),

                    // Stats
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Main stats
                          _buildMainStats(context, session, accentColor, isDark),
                          const SizedBox(height: 24),

                          // Time details
                          _buildTimeDetails(context, session, accentColor, isDark),
                          const SizedBox(height: 24),

                          // Mood
                          if (session.mood != null) _buildMoodSection(context, session, accentColor, isDark),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
            loading: () => Center(child: CircularProgressIndicator(color: accentColor)),
            error: (error, _) => Center(child: Text('Error loading path: $error')),
          ),
        );
      },
      loading: () => Scaffold(
        body: Center(child: CircularProgressIndicator(color: accentColor)),
      ),
      error: (error, _) => Scaffold(
        body: Center(child: Text('Error: $error')),
      ),
    );
  }

  Widget _buildMap(List pathPoints, Color accentColor, bool isDark) {
    if (pathPoints.isEmpty) {
      return Container(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.grey[200],
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.map_outlined, size: 48, color: accentColor.withOpacity(0.3)),
              const SizedBox(height: 12),
              Text(
                'No route data available',
                style: TextStyle(color: isDark ? Colors.white38 : Colors.black38),
              ),
            ],
          ),
        ),
      );
    }

    final allPoints = pathPoints.map((p) => LatLng(p.latitude, p.longitude)).toList();
    final displayPoints = _isReplaying && _routePoints.isNotEmpty
        ? allPoints.take(_replayIndex + 1).toList()
        : allPoints;

    // Calculate bounds
    double minLat = double.infinity;
    double maxLat = double.negativeInfinity;
    double minLng = double.infinity;
    double maxLng = double.negativeInfinity;

    for (final point in allPoints) {
      if (point.latitude < minLat) minLat = point.latitude;
      if (point.latitude > maxLat) maxLat = point.latitude;
      if (point.longitude < minLng) minLng = point.longitude;
      if (point.longitude > maxLng) maxLng = point.longitude;
    }

    final bounds = LatLngBounds(
      LatLng(minLat, minLng),
      LatLng(maxLat, maxLng),
    );

    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCameraFit: CameraFit.bounds(
          bounds: bounds,
          padding: const EdgeInsets.all(50),
        ),
        maxZoom: AppConstants.maxMapZoom,
        minZoom: AppConstants.minMapZoom,
      ),
      children: [
        TileLayer(
          urlTemplate: isDark
              ? AppConstants.mapTileDarkUrl
              : AppConstants.mapTileLightUrl,
          userAgentPackageName: 'com.pathpulse.app',
        ),
        if (displayPoints.isNotEmpty)
          PolylineLayer(
            polylines: [
              Polyline(
                points: displayPoints,
                color: accentColor,
                strokeWidth: 4,
              ),
            ],
          ),
        // Start marker
        if (allPoints.isNotEmpty)
          MarkerLayer(
            markers: [
              Marker(
                point: allPoints.first,
                width: 24,
                height: 24,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.play_arrow, color: Colors.white, size: 14),
                ),
              ),
              // End marker (or current replay position)
              Marker(
                point: displayPoints.isNotEmpty ? displayPoints.last : allPoints.last,
                width: 24,
                height: 24,
                child: Container(
                  decoration: BoxDecoration(
                    color: _isReplaying ? accentColor : Colors.red,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: (_isReplaying ? accentColor : Colors.red).withOpacity(0.4),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Icon(
                    _isReplaying ? Icons.circle : Icons.flag,
                    color: Colors.white,
                    size: 12,
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildReplayControls(Color accentColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton.icon(
            onPressed: _isReplaying ? _stopReplay : _startReplay,
            icon: Icon(
              _isReplaying ? Icons.stop : Icons.play_arrow,
              color: Colors.black,
            ),
            label: Text(
              _isReplaying ? 'Stop' : 'Replay Route',
              style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          if (_isReplaying) ...[
            const SizedBox(width: 16),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: _replayController?.value ?? 0,
                  backgroundColor: accentColor.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                  minHeight: 8,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMainStats(BuildContext context, dynamic session, Color accentColor, bool isDark) {
    final duration = Duration(seconds: session.durationInSeconds as int);
    final distanceMeters = session.distanceInMeters as double;
    final steps = session.steps as int;
    final calories = session.calories as double;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Session Summary',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ).animate().fadeIn().slideX(begin: -0.1, end: 0),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                context,
                icon: Icons.timer_outlined,
                label: 'Duration',
                value: _formatDuration(duration),
                accentColor: accentColor,
                isDark: isDark,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                context,
                icon: Icons.route_rounded,
                label: 'Distance',
                value: distanceMeters >= 1000
                    ? '${(distanceMeters / 1000).toStringAsFixed(2)} km'
                    : '${distanceMeters.toStringAsFixed(0)} m',
                accentColor: accentColor,
                isDark: isDark,
              ),
            ),
          ],
        ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1, end: 0),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                context,
                icon: Icons.directions_walk_rounded,
                label: 'Steps',
                value: NumberFormat('#,###').format(steps),
                accentColor: accentColor,
                isDark: isDark,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                context,
                icon: Icons.local_fire_department_outlined,
                label: 'Calories',
                value: '${calories.toStringAsFixed(0)} kcal',
                accentColor: accentColor,
                isDark: isDark,
              ),
            ),
          ],
        ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1, end: 0),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color accentColor,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: accentColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: accentColor,
                      ),
                ),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeDetails(BuildContext context, dynamic session, Color accentColor, bool isDark) {
    final startTime = session.startTime as DateTime;
    final endTime = session.endTime as DateTime?;
    final avgPace = session.averagePace as double;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildDetailRow(
            context,
            icon: Icons.play_circle_outline,
            label: 'Start Time',
            value: DateFormat.jm().format(startTime),
            accentColor: accentColor,
          ),
          const Divider(height: 24),
          if (endTime != null)
            _buildDetailRow(
              context,
              icon: Icons.stop_circle_outlined,
              label: 'End Time',
              value: DateFormat.jm().format(endTime),
              accentColor: accentColor,
            ),
          if (endTime != null) const Divider(height: 24),
          _buildDetailRow(
            context,
            icon: Icons.speed_outlined,
            label: 'Average Pace',
            value: avgPace > 0 ? PaceCalculator.formatPace(avgPace) : '--:--',
            accentColor: accentColor,
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color accentColor,
  }) {
    return Row(
      children: [
        Icon(icon, color: accentColor, size: 20),
        const SizedBox(width: 12),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const Spacer(),
        Text(
          value,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }

  Widget _buildMoodSection(BuildContext context, dynamic session, Color accentColor, bool isDark) {
    final mood = session.mood as String;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Text(
            AppConstants.moodIcons[mood] ?? '🚶',
            style: const TextStyle(fontSize: 32),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'How you felt',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                AppConstants.moodOptions[mood] ?? 'Normal Walk',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1, end: 0);
  }

  void _showDeleteDialog(BuildContext context, int sessionId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Session'),
        content: const Text('Are you sure you want to delete this session? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await ref.read(sessionsNotifierProvider.notifier).deleteSession(sessionId);
              if (context.mounted) {
                Navigator.pop(context);
                Navigator.pop(context);
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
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
}
