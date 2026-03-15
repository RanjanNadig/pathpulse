import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/utils/helpers.dart';
import '../../../services/tracking_service.dart';
import '../../../services/location_service.dart';
import '../../profile/providers/profile_provider.dart';

class WalkScreen extends ConsumerStatefulWidget {
  const WalkScreen({super.key});

  @override
  ConsumerState<WalkScreen> createState() => _WalkScreenState();
}

class _WalkScreenState extends ConsumerState<WalkScreen> with TickerProviderStateMixin {
  MapController? _mapController;
  final TextEditingController _moodController = TextEditingController();
  String? _selectedMood;
  bool _stepsOnly = false; // tracking mode toggle
  bool _gpsPermissionGranted = false;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _checkPermissions();
  }

  @override
  void dispose() {
    _mapController?.dispose();
    _moodController.dispose();
    super.dispose();
  }

  Future<void> _checkPermissions() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enable location services')),
        );
      }
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    final granted = permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
    if (mounted) setState(() => _gpsPermissionGranted = granted);

    if (!granted && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Location permission is required for GPS tracking.'),
          action: permission == LocationPermission.deniedForever
              ? SnackBarAction(
                  label: 'Settings',
                  onPressed: Geolocator.openAppSettings,
                )
              : null,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final trackingState = ref.watch(trackingServiceProvider);
    final locationState = ref.watch(locationServiceProvider);
    final accentColor = ref.watch(currentAccentColorProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000000) : const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(context, trackingState, accentColor, isDark),

            // Map or Start prompt
            Expanded(
              child: trackingState.status == TrackingStatus.idle
                  ? _buildStartPrompt(context, accentColor, isDark)
                  : _buildTrackingView(context, trackingState, locationState, accentColor, isDark),
            ),

            // Bottom controls
            _buildControls(context, trackingState, accentColor, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, TrackingState trackingState, Color accentColor, bool isDark) {
    String statusText;
    IconData statusIcon;

    switch (trackingState.status) {
      case TrackingStatus.idle:
        statusText = 'Ready to Walk';
        statusIcon = Icons.directions_walk_rounded;
        break;
      case TrackingStatus.tracking:
        statusText = 'Recording...';
        statusIcon = Icons.circle;
        break;
      case TrackingStatus.paused:
        statusText = 'Paused';
        statusIcon = Icons.pause_circle;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(statusIcon, color: accentColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  statusText,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                if (trackingState.status != TrackingStatus.idle)
                  Text(
                    'Session started at ${_formatTime(trackingState.startTime)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ),
          if (trackingState.status == TrackingStatus.tracking)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ).animate(onPlay: (controller) => controller.repeat()).fadeIn(duration: 500.ms).then().fadeOut(duration: 500.ms),
                  const SizedBox(width: 8),
                  const Text(
                    'LIVE',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStartPrompt(BuildContext context, Color accentColor, bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: accentColor.withOpacity(0.3), width: 2),
            ),
            child: Icon(
              Icons.directions_walk_rounded,
              size: 60,
              color: accentColor,
            ),
          ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

          const SizedBox(height: 32),

          Text(
            'Ready for a walk?',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2, end: 0),

          const SizedBox(height: 12),

          Text(
            'Tap the start button below to begin\ntracking your walking session',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white54 : Colors.black45,
                ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2, end: 0),

          const SizedBox(height: 48),

          // Quick stats from previous session
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.info_outline, color: accentColor, size: 20),
                const SizedBox(width: 12),
                Text(
                  'GPS and step tracking will be enabled',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ).animate().fadeIn(delay: 700.ms),
        ],
      ),
    );
  }

  Widget _buildTrackingView(
    BuildContext context,
    TrackingState trackingState,
    LocationState locationState,
    Color accentColor,
    bool isDark,
  ) {
    return Stack(
      children: [
        // Map
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: locationState.currentPosition != null
                ? LatLng(
                    locationState.currentPosition!.latitude,
                    locationState.currentPosition!.longitude,
                  )
                : const LatLng(0, 0),
            initialZoom: AppConstants.defaultMapZoom,
            minZoom: AppConstants.minMapZoom,
            maxZoom: AppConstants.maxMapZoom,
            onMapReady: () {
              _centerMap(locationState);
            },
          ),
          children: [
            // Light mode: clean CARTO positron
            // Dark mode: neon-tinted base + sharp label overlay
            if (!isDark)
              TileLayer(
                urlTemplate: AppConstants.mapTileLightUrl,
                userAgentPackageName: 'com.pathpulse.app',
                maxZoom: AppConstants.maxMapZoom,
              )
            else ...[
              // Base map with neon green color tint
              ColorFiltered(
                colorFilter: const ColorFilter.matrix(<double>[
                  // R: strip red almost entirely
                  0.10, 0.00, 0.00, 0, 0,
                  // G: strong green channel + small offset so blacks glow faintly
                  0.15, 0.85, 0.00, 0, 10,
                  // B: derive from green for that teal neon feel
                  0.00, 0.45, 0.35, 0, 0,
                  // A: unchanged
                  0.00, 0.00, 0.00, 1, 0,
                ]),
                child: TileLayer(
                  urlTemplate: AppConstants.mapTileDarkBaseUrl,
                  userAgentPackageName: 'com.pathpulse.app',
                  maxZoom: AppConstants.maxMapZoom,
                ),
              ),
              // Sharp white labels on top, unaffected by the tint
              TileLayer(
                urlTemplate: AppConstants.mapTileDarkLabelsUrl,
                userAgentPackageName: 'com.pathpulse.app',
                maxZoom: AppConstants.maxMapZoom,
              ),
            ],
            // Route polyline — glowing neon line
            if (locationState.pathPoints.isNotEmpty)
              PolylineLayer(
                polylines: [
                  // Glow layer (wider, transparent)
                  Polyline(
                    points: locationState.pathPoints,
                    color: accentColor.withValues(alpha: 0.25),
                    strokeWidth: 12,
                    strokeCap: StrokeCap.round,
                    strokeJoin: StrokeJoin.round,
                  ),
                  // Main line
                  Polyline(
                    points: locationState.pathPoints,
                    color: accentColor,
                    strokeWidth: 4,
                    strokeCap: StrokeCap.round,
                    strokeJoin: StrokeJoin.round,
                  ),
                ],
              ),
            // Current location marker — pulsing Uber-style dot
            if (locationState.currentPosition != null)
              MarkerLayer(
                markers: [
                  Marker(
                    point: LatLng(
                      locationState.currentPosition!.latitude,
                      locationState.currentPosition!.longitude,
                    ),
                    width: 48,
                    height: 48,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Outer pulse ring
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: accentColor.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                        ).animate(onPlay: (c) => c.repeat())
                          .scale(begin: const Offset(0.6, 0.6), end: const Offset(1.0, 1.0), duration: 1500.ms, curve: Curves.easeOut)
                          .fadeOut(begin: 1.0, duration: 1500.ms, curve: Curves.easeOut),
                        // Inner dot
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: accentColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: accentColor.withValues(alpha: 0.5),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
          ],
        ),

        // Recenter button — frosted glass
        Positioned(
          right: 16,
          top: 16,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: GestureDetector(
                onTap: () => _centerMap(locationState),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.12)
                        : Colors.white.withValues(alpha: 0.75),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.15)
                          : Colors.black.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Icon(Icons.my_location, color: accentColor, size: 20),
                ),
              ),
            ),
          ),
        ),

        // Stats overlay — frosted glass card
        Positioned(
          left: 16,
          right: 16,
          bottom: 16,
          child: _buildStatsOverlay(context, trackingState, accentColor, isDark),
        ),
      ],
    );
  }

  Widget _buildStatsOverlay(BuildContext context, TrackingState trackingState, Color accentColor, bool isDark) {
    // Per-metric accent colors for visual variety
    const Color colorDistance = Color(0xFF00CFFF);  // cyan
    const Color colorCalories = Color(0xFFFF6B35);  // orange
    const Color colorPace     = Color(0xFFFFD60A);  // amber

    final Color textPrimary   = isDark ? Colors.white         : const Color(0xFF1A1A1A);
    final Color textSecondary = isDark ? Colors.white60       : Colors.black54;

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.black.withValues(alpha: 0.72)
                : Colors.white.withValues(alpha: 0.88),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.12)
                  : Colors.black.withValues(alpha: 0.08),
            ),
          ),
          child: Column(
            children: [
              // Duration row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.timer_outlined, color: accentColor, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    _formatDuration(trackingState.durationSeconds),
                    style: TextStyle(
                      fontFamily: 'Datatype',
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: accentColor,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Divider
              Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      (isDark ? Colors.white : Colors.black).withValues(alpha: 0.15),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // Stats row
              Row(
                children: [
                  _buildStatColumn(context,
                    icon: Icons.directions_walk_rounded,
                    value: NumberFormat('#,###').format(trackingState.steps),
                    label: 'Steps',
                    iconColor: accentColor,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                  _buildStatDivider(isDark),
                  _buildStatColumn(context,
                    icon: Icons.route_rounded,
                    value: trackingState.distanceMeters >= 1000
                        ? '${(trackingState.distanceMeters / 1000).toStringAsFixed(2)} km'
                        : '${trackingState.distanceMeters.toStringAsFixed(0)} m',
                    label: 'Distance',
                    iconColor: colorDistance,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                  _buildStatDivider(isDark),
                  _buildStatColumn(context,
                    icon: Icons.local_fire_department_outlined,
                    value: trackingState.calories.toStringAsFixed(0),
                    label: 'Calories',
                    iconColor: colorCalories,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                  _buildStatDivider(isDark),
                  _buildStatColumn(context,
                    icon: Icons.speed_rounded,
                    value: PaceCalculator.formatPace(trackingState.averagePace),
                    label: 'Pace',
                    iconColor: colorPace,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatDivider(bool isDark) {
    return Container(
      width: 1,
      height: 36,
      color: (isDark ? Colors.white : Colors.black).withValues(alpha: 0.12),
    );
  }

  Widget _buildStatColumn(
    BuildContext context, {
    required IconData icon,
    required String value,
    required String label,
    required Color iconColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Datatype',
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: textPrimary,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls(BuildContext context, TrackingState trackingState, Color accentColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: trackingState.status == TrackingStatus.idle
          ? _buildStartButton(context, accentColor)
          : _buildTrackingControls(context, trackingState, accentColor, isDark),
    );
  }

  Widget _buildStartButton(BuildContext context, Color accentColor) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        // Mode toggle
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              _modeChip(
                context,
                icon: Icons.route_rounded,
                label: 'GPS + Steps',
                selected: !_stepsOnly,
                accentColor: accentColor,
                isDark: isDark,
                onTap: () => setState(() => _stepsOnly = false),
              ),
              _modeChip(
                context,
                icon: Icons.directions_walk_rounded,
                label: 'Steps Only',
                selected: _stepsOnly,
                accentColor: accentColor,
                isDark: isDark,
                onTap: () => setState(() => _stepsOnly = true),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton(
            onPressed: (!_stepsOnly && !_gpsPermissionGranted)
                ? () async {
                    // Re-request permission and try again
                    final messenger = ScaffoldMessenger.of(context);
                    await _checkPermissions();
                    if (!_gpsPermissionGranted && mounted) {
                      messenger.showSnackBar(
                        const SnackBar(
                            content:
                                Text('Grant location permission to use GPS mode.')),
                      );
                    }
                  }
                : () async {
                    final trackingNotifier =
                        ref.read(trackingServiceProvider.notifier);
                    await trackingNotifier.startSession(stepsOnly: _stepsOnly);
                    if (!_stepsOnly) {
                      _centerMap(ref.read(locationServiceProvider));
                    }
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(_stepsOnly
                    ? Icons.directions_walk_rounded
                    : Icons.play_arrow_rounded,
                    size: 28),
                const SizedBox(width: 12),
                Text(
                  _stepsOnly ? 'Start Counting' : 'Start Walking',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ],
    ).animate().fadeIn().scale(duration: 300.ms, curve: Curves.elasticOut);
  }

  Widget _modeChip(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool selected,
    required Color accentColor,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? accentColor.withValues(alpha: 0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: selected ? accentColor.withValues(alpha: 0.5) : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  size: 16,
                  color: selected
                      ? accentColor
                      : (isDark ? Colors.white38 : Colors.black38)),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  color: selected
                      ? accentColor
                      : (isDark ? Colors.white54 : Colors.black45),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTrackingControls(
    BuildContext context,
    TrackingState trackingState,
    Color accentColor,
    bool isDark,
  ) {
    return Row(
      children: [
        // Stop button
        Expanded(
          child: SizedBox(
            height: 60,
            child: ElevatedButton(
              onPressed: () => _showStopDialog(context, trackingState),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.withOpacity(0.1),
                foregroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.stop_rounded, size: 24),
                  SizedBox(width: 8),
                  Text('Stop', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        // Pause/Resume button
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 60,
            child: ElevatedButton(
              onPressed: () {
                final trackingNotifier = ref.read(trackingServiceProvider.notifier);
                if (trackingState.status == TrackingStatus.tracking) {
                  trackingNotifier.pauseSession();
                } else {
                  trackingNotifier.resumeSession();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    trackingState.status == TrackingStatus.tracking
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    size: 28,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    trackingState.status == TrackingStatus.tracking ? 'Pause' : 'Resume',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _centerMap(LocationState locationState) {
    if (locationState.currentPosition != null && _mapController != null) {
      _mapController?.move(
        LatLng(
          locationState.currentPosition!.latitude,
          locationState.currentPosition!.longitude,
        ),
        AppConstants.defaultMapZoom,
      );
    } else if (locationState.pathPoints.isNotEmpty && _mapController != null) {
      // Center on route
      final bounds = _calculateBounds(locationState.pathPoints);
      _mapController!.fitCamera(
        CameraFit.bounds(
          bounds: bounds,
          padding: const EdgeInsets.all(50),
        ),
      );
    }
  }

  LatLngBounds _calculateBounds(List<LatLng> points) {
    double minLat = double.infinity;
    double maxLat = double.negativeInfinity;
    double minLng = double.infinity;
    double maxLng = double.negativeInfinity;

    for (final point in points) {
      if (point.latitude < minLat) minLat = point.latitude;
      if (point.latitude > maxLat) maxLat = point.latitude;
      if (point.longitude < minLng) minLng = point.longitude;
      if (point.longitude > maxLng) maxLng = point.longitude;
    }

    return LatLngBounds(
      LatLng(minLat, minLng),
      LatLng(maxLat, maxLng),
    );
  }

  void _showStopDialog(BuildContext context, TrackingState trackingState) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) =>
            _buildStopBottomSheet(ctx, trackingState, setSheetState),
      ),
    );
  }

  Widget _buildStopBottomSheet(
      BuildContext context, TrackingState trackingState, StateSetter setSheetState) {
    final accentColor = ref.watch(currentAccentColorProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: isDark ? Colors.white24 : Colors.black12,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),

          Text(
            'Finish Your Walk?',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'How did your walk feel?',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),

          // Mood selection
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: AppConstants.moodOptions.entries.map((entry) {
              final isSelected = _selectedMood == entry.key;
              return GestureDetector(
                onTap: () {
                  setSheetState(() {
                    _selectedMood = entry.key;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? accentColor.withOpacity(0.1) : (isDark ? Colors.white10 : Colors.black.withOpacity(0.05)),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? accentColor : Colors.transparent,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        AppConstants.moodIcons[entry.key] ??
                            Icons.directions_walk_rounded,
                        size: 20,
                        color: isSelected ? accentColor : null,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        entry.value,
                        style: TextStyle(
                          color: isSelected ? accentColor : null,
                          fontWeight: isSelected ? FontWeight.w600 : null,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 32),

          // Summary
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(
                      _formatDuration(trackingState.durationSeconds),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: accentColor,
                          ),
                    ),
                    Text('Duration', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
                Container(width: 1, height: 40, color: isDark ? Colors.white12 : Colors.black12),
                Column(
                  children: [
                    Text(
                      trackingState.distanceMeters >= 1000
                          ? '${(trackingState.distanceMeters / 1000).toStringAsFixed(2)} km'
                          : '${trackingState.distanceMeters.toStringAsFixed(0)} m',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: accentColor,
                          ),
                    ),
                    Text('Distance', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
                Container(width: 1, height: 40, color: isDark ? Colors.white12 : Colors.black12),
                Column(
                  children: [
                    Text(
                      NumberFormat('#,###').format(trackingState.steps),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: accentColor,
                          ),
                    ),
                    Text('Steps', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () async {
                    final trackingNotifier = ref.read(trackingServiceProvider.notifier);
                    await trackingNotifier.discardSession();
                    if (context.mounted) Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Discard', style: TextStyle(color: Colors.red)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () async {
                    final trackingNotifier = ref.read(trackingServiceProvider.notifier);
                    await trackingNotifier.stopSession(mood: _selectedMood);
                    if (context.mounted) Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Save Session', style: TextStyle(fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),

          SizedBox(height: MediaQuery.of(context).viewPadding.bottom),
        ],
      ),
    );
  }

  String _formatTime(DateTime? time) {
    if (time == null) return '--:--';
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }
}
