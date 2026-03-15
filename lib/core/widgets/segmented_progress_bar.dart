import 'package:flutter/material.dart';

/// A progress bar that renders as a row of rounded square segments.
/// Filled segments show in [color], empty segments show as a dim tint.
class SegmentedProgressBar extends StatelessWidget {
  final double value;     // 0.0 – 1.0 (can exceed 1.0 when goal is surpassed)
  final Color color;
  final int segments;
  final double height;
  final double gap;

  const SegmentedProgressBar({
    super.key,
    required this.value,
    required this.color,
    this.segments = 8,
    this.height = 8,
    this.gap = 3,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);
    final filledCount = (clamped * segments).round().clamp(0, segments);

    return Row(
      children: List.generate(segments, (i) {
        final filled = i < filledCount;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: i < segments - 1 ? gap : 0),
            height: height,
            decoration: BoxDecoration(
              color: filled ? color : color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(height * 0.4),
            ),
          ),
        );
      }),
    );
  }
}
