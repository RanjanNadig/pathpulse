import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Custom SVG loading animations for PathPulse
/// 
/// Usage:
/// ```dart
/// SvgLoadingAnimation.walkingFigure()
/// SvgLoadingAnimation.pulseRing()
/// SvgLoadingAnimation.routeDrawing()
/// SvgLoadingAnimation.spinner()
/// ```

enum LoadingAnimationType {
  walkingFigure,
  pulseRing,
  routeDrawing,
  spinner,
}

class SvgLoadingAnimation extends StatelessWidget {
  final LoadingAnimationType type;
  final double size;
  final Color? color;

  const SvgLoadingAnimation({
    super.key,
    required this.type,
    this.size = 100,
    this.color,
  });

  /// Walking figure animation - great for tracking screens
  factory SvgLoadingAnimation.walkingFigure({
    double size = 100,
    Color? color,
  }) {
    return SvgLoadingAnimation(
      type: LoadingAnimationType.walkingFigure,
      size: size,
      color: color,
    );
  }

  /// Pulse ring animation - great for loading states
  factory SvgLoadingAnimation.pulseRing({
    double size = 100,
    Color? color,
  }) {
    return SvgLoadingAnimation(
      type: LoadingAnimationType.pulseRing,
      size: size,
      color: color,
    );
  }

  /// Route drawing animation - great for history/route screens
  factory SvgLoadingAnimation.routeDrawing({
    double size = 120,
    Color? color,
  }) {
    return SvgLoadingAnimation(
      type: LoadingAnimationType.routeDrawing,
      size: size,
      color: color,
    );
  }

  /// Simple spinner animation
  factory SvgLoadingAnimation.spinner({
    double size = 50,
    Color? color,
  }) {
    return SvgLoadingAnimation(
      type: LoadingAnimationType.spinner,
      size: size,
      color: color,
    );
  }

  String get _assetPath {
    switch (type) {
      case LoadingAnimationType.walkingFigure:
        return 'assets/animations/walking_figure.svg';
      case LoadingAnimationType.pulseRing:
        return 'assets/animations/pulse_ring.svg';
      case LoadingAnimationType.routeDrawing:
        return 'assets/animations/route_drawing.svg';
      case LoadingAnimationType.spinner:
        return 'assets/animations/loading_spinner.svg';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: color != null
          ? ColorFiltered(
              colorFilter: ColorFilter.mode(
                color!,
                BlendMode.srcIn,
              ),
              child: SvgPicture.asset(
                _assetPath,
                width: size,
                height: size,
              ),
            )
          : SvgPicture.asset(
              _assetPath,
              width: size,
              height: size,
            ),
    );
  }
}

/// Full-screen loading overlay with custom animation
class LoadingOverlay extends StatelessWidget {
  final String? message;
  final LoadingAnimationType animationType;
  final Color? backgroundColor;

  const LoadingOverlay({
    super.key,
    this.message,
    this.animationType = LoadingAnimationType.pulseRing,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: backgroundColor ?? (isDark ? Colors.black87 : Colors.white70),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgLoadingAnimation(
              type: animationType,
              size: 80,
            ).animate().fadeIn().scale(),
            if (message != null) ...[
              const SizedBox(height: 24),
              Text(
                message!,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
              ).animate().fadeIn(delay: 200.ms),
            ],
          ],
        ),
      ),
    );
  }
}

/// Animated loading indicator for empty states
class EmptyStateAnimation extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onAction;
  final String? actionText;
  final LoadingAnimationType animationType;

  const EmptyStateAnimation({
    super.key,
    required this.title,
    this.subtitle,
    this.onAction,
    this.actionText,
    this.animationType = LoadingAnimationType.walkingFigure,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accentColor = Theme.of(context).primaryColor;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated SVG
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Center(
                child: SvgLoadingAnimation(
                  type: animationType,
                  size: 80,
                ),
              ),
            )
                .animate()
                .fadeIn(duration: 400.ms)
                .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),

            const SizedBox(height: 24),

            // Title
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
              textAlign: TextAlign.center,
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2, end: 0),

            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isDark ? Colors.white54 : Colors.black45,
                    ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2, end: 0),
            ],

            if (onAction != null && actionText != null) ...[
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: onAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  actionText!,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),
            ],
          ],
        ),
      ),
    );
  }
}
