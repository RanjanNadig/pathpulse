import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

import '../../../models/daily_summary.dart';
import '../../../models/goals.dart';
import '../../profile/providers/profile_provider.dart';
import '../providers/goals_provider.dart';

enum MetricType { steps, distance, calories, time }

extension MetricTypeX on MetricType {
  String get label {
    switch (this) {
      case MetricType.steps:    return 'Steps';
      case MetricType.distance: return 'Distance';
      case MetricType.calories: return 'Calories';
      case MetricType.time:     return 'Active Time';
    }
  }

  String get shortLabel {
    switch (this) {
      case MetricType.steps:    return 'Steps';
      case MetricType.distance: return 'Dist';
      case MetricType.calories: return 'Cal';
      case MetricType.time:     return 'Time';
    }
  }

  IconData get icon {
    switch (this) {
      case MetricType.steps:    return Icons.directions_walk_rounded;
      case MetricType.distance: return Icons.route_rounded;
      case MetricType.calories: return Icons.local_fire_department_outlined;
      case MetricType.time:     return Icons.timer_outlined;
    }
  }

  double getValue(DailySummary s) {
    switch (this) {
      case MetricType.steps:    return s.totalSteps.toDouble();
      case MetricType.distance: return s.totalDistanceInKm;
      case MetricType.calories: return s.totalCalories;
      case MetricType.time:     return s.totalDurationInSeconds / 60.0;
    }
  }

  double getGoal(Goals? g) {
    switch (this) {
      case MetricType.steps:    return (g?.dailyStepGoal ?? 10000).toDouble();
      case MetricType.distance: return g?.dailyDistanceInKm ?? 5.0;
      case MetricType.calories: return (g?.dailyCalorieGoal ?? 500).toDouble();
      case MetricType.time:     return 30.0;
    }
  }

  String formatValue(double v) {
    switch (this) {
      case MetricType.steps:    return NumberFormat('#,###').format(v.round());
      case MetricType.distance: return '${v.toStringAsFixed(2)} km';
      case MetricType.calories: return '${v.round()} kcal';
      case MetricType.time:
        final h = v ~/ 60;
        final m = (v % 60).round();
        return h > 0 ? '${h}h ${m}m' : '${m}m';
    }
  }
}

enum _Period { week, month }

class MetricDetailScreen extends ConsumerStatefulWidget {
  final MetricType metric;
  const MetricDetailScreen({super.key, required this.metric});

  @override
  ConsumerState<MetricDetailScreen> createState() => _MetricDetailScreenState();
}

class _MetricDetailScreenState extends ConsumerState<MetricDetailScreen> {
  _Period _period = _Period.week;

  @override
  Widget build(BuildContext context) {
    final accentColor = ref.watch(currentAccentColorProvider);
    final goals = ref.watch(goalsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final now = DateTime.now();
    final monthKey = now.year * 100 + now.month;

    final chartData = _period == _Period.week
        ? ref.watch(weeklySummariesProvider)
        : ref.watch(monthlySummariesProvider(monthKey));

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000000) : const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF000000) : Colors.white,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black87),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(widget.metric.icon, color: accentColor, size: 20),
            const SizedBox(width: 8),
            Text(widget.metric.label),
          ],
        ),
      ),
      body: chartData.when(
        loading: () => Center(child: CircularProgressIndicator(color: accentColor)),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (summaries) =>
            _buildContent(context, summaries, goals, accentColor, isDark),
      ),
    );
  }

  Widget _buildContent(BuildContext context, List<DailySummary> summaries,
      Goals? goals, Color accentColor, bool isDark) {
    final values = summaries
        .map((s) => widget.metric.getValue(s))
        .where((v) => v > 0)
        .toList();
    final best = values.isEmpty ? 0.0 : values.reduce((a, b) => a > b ? a : b);
    final total = values.isEmpty ? 0.0 : values.fold(0.0, (a, b) => a + b);
    final average = values.isEmpty ? 0.0 : total / values.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPeriodSelector(accentColor, isDark),
          const SizedBox(height: 24),

          // Chart card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _period == _Period.week ? 'Last 7 Days' : 'This Month',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 220,
                  child: _period == _Period.week
                      ? _buildWeekChart(summaries, goals, accentColor, isDark)
                      : _buildMonthChart(summaries, goals, accentColor, isDark),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Stats row
          Row(
            children: [
              _buildStatCard(context, 'Best',
                  widget.metric.formatValue(best), accentColor, isDark),
              const SizedBox(width: 12),
              _buildStatCard(context, 'Daily Avg',
                  widget.metric.formatValue(average), accentColor, isDark),
              const SizedBox(width: 12),
              _buildStatCard(context, 'Total',
                  widget.metric.formatValue(total), accentColor, isDark),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector(Color accentColor, bool isDark) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: _Period.values.map((p) {
        final selected = p == _period;
        final label = p == _Period.week ? 'Week' : 'Month';
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () => setState(() => _period = p),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: selected
                    ? accentColor
                    : (isDark ? const Color(0xFF1A1A1A) : Colors.white),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: selected
                      ? Colors.black
                      : (isDark ? Colors.white70 : Colors.black54),
                  fontWeight:
                      selected ? FontWeight.w600 : FontWeight.w400,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value,
      Color accentColor, bool isDark) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isDark ? Colors.white54 : Colors.black45),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700, color: accentColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeekChart(List<DailySummary> summaries, Goals? goals,
      Color accentColor, bool isDark) {
    final goal = widget.metric.getGoal(goals);
    final now = DateTime.now();
    double maxY = goal * 1.3;
    final List<BarChartGroupData> bars = [];

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final summary = summaries.where((s) =>
          s.date.year == date.year &&
          s.date.month == date.month &&
          s.date.day == date.day).firstOrNull;
      final value = summary != null ? widget.metric.getValue(summary) : 0.0;
      if (value > maxY) maxY = value * 1.1;

      bars.add(BarChartGroupData(
        x: 6 - i,
        barRods: [
          BarChartRodData(
            toY: value,
            color: value >= goal
                ? accentColor
                : accentColor.withValues(alpha: 0.4),
            width: 22,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(6)),
          ),
        ],
      ));
    }

    final dayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final todayIndex = now.weekday % 7; // Sun=0, Mon=1..Sat=6

    return BarChart(BarChartData(
      maxY: maxY,
      barTouchData: BarTouchData(enabled: false),
      extraLinesData: ExtraLinesData(
        horizontalLines: [
          HorizontalLine(
            y: goal,
            color: accentColor.withValues(alpha: 0.5),
            strokeWidth: 1.5,
            dashArray: [6, 4],
            label: HorizontalLineLabel(
              show: true,
              alignment: Alignment.topRight,
              labelResolver: (_) => 'Goal',
              style: TextStyle(color: accentColor, fontSize: 10),
            ),
          ),
        ],
      ),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (v, _) {
              final idx = v.toInt();
              if (idx < 0 || idx >= 7) return const SizedBox();
              final dayIdx = (todayIndex - 6 + idx + 7) % 7;
              return Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  dayNames[dayIdx],
                  style: TextStyle(
                    color: idx == 6
                        ? accentColor
                        : (isDark ? Colors.white54 : Colors.black45),
                    fontSize: 11,
                    fontWeight: idx == 6 ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              );
            },
          ),
        ),
        leftTitles:
            const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles:
            const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles:
            const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: false),
      gridData: const FlGridData(show: false),
      barGroups: bars,
      alignment: BarChartAlignment.spaceAround,
    ));
  }

  Widget _buildMonthChart(List<DailySummary> summaries, Goals? goals,
      Color accentColor, bool isDark) {
    final now = DateTime.now();
    final daysInMonth = DateUtils.getDaysInMonth(now.year, now.month);
    final goal = widget.metric.getGoal(goals);
    double maxY = goal * 1.3;

    final Map<int, double> dayValues = {};
    for (final s in summaries) {
      if (s.date.year == now.year && s.date.month == now.month) {
        dayValues[s.date.day] = widget.metric.getValue(s);
      }
    }
    for (final v in dayValues.values) {
      if (v > maxY) maxY = v * 1.1;
    }

    final bars = List.generate(daysInMonth, (i) {
      final day = i + 1;
      final value = dayValues[day] ?? 0.0;
      return BarChartGroupData(
        x: day,
        barRods: [
          BarChartRodData(
            toY: value,
            color: value >= goal
                ? accentColor
                : value > 0
                    ? accentColor.withValues(alpha: 0.45)
                    : (isDark ? Colors.white12 : Colors.black12),
            width: 6,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(3)),
          ),
        ],
      );
    });

    return BarChart(BarChartData(
      maxY: maxY,
      barTouchData: BarTouchData(enabled: false),
      extraLinesData: ExtraLinesData(
        horizontalLines: [
          HorizontalLine(
            y: goal,
            color: accentColor.withValues(alpha: 0.45),
            strokeWidth: 1.0,
            dashArray: [4, 3],
          ),
        ],
      ),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (v, _) {
              final day = v.toInt();
              if (day % 5 != 0 && day != 1) return const SizedBox();
              return Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '$day',
                  style: TextStyle(
                    color: day == now.day
                        ? accentColor
                        : (isDark ? Colors.white54 : Colors.black45),
                    fontSize: 9,
                    fontWeight: day == now.day
                        ? FontWeight.w700
                        : FontWeight.w400,
                  ),
                ),
              );
            },
          ),
        ),
        leftTitles:
            const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles:
            const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles:
            const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: false),
      gridData: const FlGridData(show: false),
      barGroups: bars,
      alignment: BarChartAlignment.spaceAround,
    ));
  }
}
