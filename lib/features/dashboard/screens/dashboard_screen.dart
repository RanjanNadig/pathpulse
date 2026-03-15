import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/segmented_progress_bar.dart';
import '../../../core/utils/helpers.dart';
import '../../../models/daily_summary.dart';
import '../../../models/goals.dart';
import '../../../models/streaks.dart';
import '../../profile/providers/profile_provider.dart';
import '../providers/goals_provider.dart';
import '../../../services/passive_step_service.dart';
import '../../../core/utils/app_prefs.dart';
import 'metric_detail_screen.dart';
import '../../walk/screens/walk_screen.dart';
import '../../history/screens/history_screen.dart';
import '../../profile/screens/profile_screen.dart';


class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardContent(),
    const WalkScreen(),
    const HistoryScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.dashboard_outlined, Icons.dashboard, 'Dashboard'),
              _buildNavItem(1, Icons.directions_walk_outlined, Icons.directions_walk, 'Walk'),
              _buildNavItem(2, Icons.history_outlined, Icons.history, 'History'),
              _buildNavItem(3, Icons.person_outline, Icons.person, 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData outlinedIcon, IconData filledIcon, String label) {
    final accentColor = ref.watch(currentAccentColorProvider);
    final isSelected = _currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? accentColor.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? filledIcon : outlinedIcon,
              color: isSelected ? accentColor : null,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? accentColor : null,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardContent extends ConsumerWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(userProfileProvider);
    final dailySummary = ref.watch(dailySummaryProvider);
    final goals = ref.watch(goalsProvider);
    final streaks = ref.watch(streaksProvider);
    final accentColor = ref.watch(currentAccentColorProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final weeklyData = ref.watch(weeklySummariesProvider);
    final lastWeekData = ref.watch(lastWeekSummariesProvider);
    final comparisons = _computeComparisons(weeklyData, lastWeekData);
    // Passive step count — only used if the setting is enabled
    final passiveEnabled = ref.watch(
        appPrefsProvider.select((p) => p.passiveStepTrackingEnabled));
    final passiveSteps = passiveEnabled
        ? ref.watch(passiveStepServiceProvider.select((s) => s.todaySteps))
        : 0;
    final displaySteps = passiveSteps > (dailySummary?.totalSteps ?? 0)
        ? passiveSteps
        : null; // null = use dailySummary value as-is

    final greeting = GreetingHelper.getGreetingWithName(profileState.profile?.name ?? 'Walker');

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000000) : const Color(0xFFF5F5F5),
      body: SafeArea(
        child: RefreshIndicator(
          color: accentColor,
          onRefresh: () async {
            ref.invalidate(dailySummaryProvider);
            ref.invalidate(weeklySummariesProvider);
            ref.invalidate(streaksProvider);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            greeting,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1, end: 0),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('EEEE, d MMMM').format(DateTime.now()),
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: isDark ? Colors.white54 : Colors.black45,
                                ),
                          ).animate().fadeIn(delay: 200.ms),
                        ],
                      ),
                    ),
                    // Streak badge
                    if (streaks != null && streaks.currentStreak > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: accentColor.withValues(alpha: 0.35)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.electric_bolt_rounded,
                                color: accentColor, size: 13),
                            const SizedBox(width: 4),
                            Text(
                              '${streaks.currentStreak}',
                              style: TextStyle(
                                color: accentColor,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 300.ms),
                  ],
                ),

                const SizedBox(height: 20),

                // Streak card — always visible
                _buildStreakCard(
                  context,
                  streaks,
                  weeklyData.valueOrNull ?? [],
                  accentColor,
                  isDark,
                ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1, end: 0),

                const SizedBox(height: 16),

                // Main metrics grid
                _buildMetricsGrid(context, dailySummary, goals, accentColor, isDark, comparisons, displaySteps)
                    .animate()
                    .fadeIn(delay: 500.ms),

                const SizedBox(height: 24),

                // Weekly goals donut (moved above Analytics)
                _WeeklyGoalsCard(accentColor: accentColor, isDark: isDark)
                    .animate().fadeIn(delay: 600.ms),

                const SizedBox(height: 24),

                // Analytics card
                _AnalyticsCard(accentColor: accentColor, isDark: isDark)
                    .animate().fadeIn(delay: 700.ms),

                const SizedBox(height: 24),

                // Weekly backup reminder banner
                if (ref.watch(appPrefsProvider.select((p) => p.backupReminderDue)))
                  _BackupReminderBanner(accentColor: accentColor, isDark: isDark)
                      .animate().fadeIn(delay: 850.ms),

                // Quick stats
                _buildQuickStats(context, dailySummary, accentColor, isDark).animate().fadeIn(delay: 800.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStreakCard(
    BuildContext context,
    Streaks? streaks,
    List<DailySummary> weeklySummaries,
    Color accentColor,
    bool isDark,
  ) {
    final currentStreak = streaks?.currentStreak ?? 0;
    final longestStreak = streaks?.longestStreak ?? 0;
    final hasStreak = currentStreak > 0;

    // Build 7-day goal achievement markers
    final now = DateTime.now();
    final dots = List.generate(7, (i) {
      final date = now.subtract(Duration(days: 6 - i));
      final s = weeklySummaries.where((s) =>
          s.date.year == date.year &&
          s.date.month == date.month &&
          s.date.day == date.day).firstOrNull;
      return s?.stepGoalAchieved == true || s?.distanceGoalAchieved == true;
    });

    final dimColor = isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: hasStreak
            ? LinearGradient(
                colors: [
                  accentColor.withValues(alpha: 0.15),
                  accentColor.withValues(alpha: 0.03),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: hasStreak ? null : (isDark ? const Color(0xFF1A1A1A) : Colors.white),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: hasStreak
              ? accentColor.withValues(alpha: 0.3)
              : (isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05)),
        ),
      ),
      child: Row(
        children: [
          // Icon block
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: hasStreak ? accentColor : dimColor,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              Icons.electric_bolt_rounded,
              color: hasStreak
                  ? Colors.black
                  : (isDark ? Colors.white30 : Colors.black26),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),

          // Text + dots
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hasStreak ? '$currentStreak Day Streak' : 'No Active Streak',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: hasStreak
                            ? null
                            : (isDark ? Colors.white38 : Colors.black38),
                      ),
                ),
                Text(
                  hasStreak
                      ? 'Best: $longestStreak days'
                      : 'Hit a goal today to start one',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isDark ? Colors.white38 : Colors.black38,
                      ),
                ),
                const SizedBox(height: 8),
                // 7-day goal dots
                Row(
                  children: List.generate(7, (i) {
                    final achieved = dots[i];
                    final isToday = i == 6;
                    return Container(
                      margin: EdgeInsets.only(right: i < 6 ? 5 : 0),
                      width: isToday ? 11 : 9,
                      height: isToday ? 11 : 9,
                      decoration: BoxDecoration(
                        color: achieved ? accentColor : dimColor,
                        borderRadius: BorderRadius.circular(3),
                        border: isToday && !achieved
                            ? Border.all(
                                color: accentColor.withValues(alpha: 0.5),
                                width: 1.5)
                            : null,
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          // Big streak number
          if (hasStreak) ...[
            const SizedBox(width: 12),
            Text(
              '$currentStreak',
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: accentColor,
                    fontWeight: FontWeight.w800,
                    height: 1.0,
                  ),
            ),
          ],
        ],
      ),
    );
  }

  Map<String, String?> _computeComparisons(
    AsyncValue<List<DailySummary>> thisWeek,
    AsyncValue<List<DailySummary>> lastWeek,
  ) {
    if (thisWeek is! AsyncData || lastWeek is! AsyncData) return {};
    final tw = thisWeek.value!;
    final lw = lastWeek.value!;

    final twSteps    = tw.fold(0.0, (s, d) => s + d.totalSteps);
    final lwSteps    = lw.fold(0.0, (s, d) => s + d.totalSteps);
    final twDist     = tw.fold(0.0, (s, d) => s + d.totalDistanceInKm);
    final lwDist     = lw.fold(0.0, (s, d) => s + d.totalDistanceInKm);
    final twCal      = tw.fold(0.0, (s, d) => s + d.totalCalories);
    final lwCal      = lw.fold(0.0, (s, d) => s + d.totalCalories);
    final twTime     = tw.fold(0.0, (s, d) => s + d.totalDurationInSeconds);
    final lwTime     = lw.fold(0.0, (s, d) => s + d.totalDurationInSeconds);

    return {
      'steps':    _pctChange(twSteps, lwSteps),
      'distance': _pctChange(twDist, lwDist),
      'calories': _pctChange(twCal, lwCal),
      'time':     _pctChange(twTime, lwTime),
    };
  }

  String? _pctChange(double current, double previous) {
    if (previous <= 0) return null;
    final pct = ((current - previous) / previous * 100).round();
    if (pct == 0) return null;
    return pct > 0 ? '↑ $pct% vs last week' : '↓ ${pct.abs()}% vs last week';
  }

  Widget _buildMetricsGrid(BuildContext context, dailySummary, goals,
      Color accentColor, bool isDark, Map<String, String?> comparisons,
      [int? passiveStepOverride]) {
    final steps = passiveStepOverride ?? dailySummary?.totalSteps ?? 0;
    final distance = dailySummary?.totalDistanceInKm ?? 0.0;
    final calories = dailySummary?.totalCalories ?? 0.0;
    final duration = dailySummary?.totalDuration ?? Duration.zero;

    final stepGoal     = goals?.dailyStepGoal ?? AppConstants.defaultStepGoal;
    final distanceGoal = (goals?.dailyDistanceGoal ?? AppConstants.defaultDistanceGoal) / 1000.0;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildMetricCard(
                context,
                icon: Icons.directions_walk_rounded,
                title: 'Steps',
                value: NumberFormat('#,###').format(steps),
                subtitle: 'Goal: ${NumberFormat('#,###').format(stepGoal)}',
                progress: (steps / stepGoal).clamp(0.0, 1.0),
                accentColor: accentColor,
                isDark: isDark,
                comparison: comparisons['steps'],
                floatDelay: 0.ms,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const MetricDetailScreen(metric: MetricType.steps))),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildMetricCard(
                context,
                icon: Icons.route_rounded,
                title: 'Distance',
                value: distance.toStringAsFixed(2),
                unit: 'km',
                subtitle: 'Goal: ${distanceGoal.toStringAsFixed(1)} km',
                progress: (distance / distanceGoal).clamp(0.0, 1.0),
                accentColor: accentColor,
                isDark: isDark,
                comparison: comparisons['distance'],
                floatDelay: 600.ms,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const MetricDetailScreen(metric: MetricType.distance))),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildMetricCard(
                context,
                icon: Icons.local_fire_department_outlined,
                title: 'Calories',
                value: calories.toStringAsFixed(0),
                unit: 'kcal',
                accentColor: accentColor,
                isDark: isDark,
                comparison: comparisons['calories'],
                floatDelay: 300.ms,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const MetricDetailScreen(metric: MetricType.calories))),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildMetricCard(
                context,
                icon: Icons.timer_outlined,
                title: 'Active Time',
                value: '${duration.inHours}h ${duration.inMinutes.remainder(60)}m',
                accentColor: accentColor,
                isDark: isDark,
                comparison: comparisons['time'],
                floatDelay: 900.ms,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const MetricDetailScreen(metric: MetricType.time))),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMetricCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
    String? unit,
    String? subtitle,
    double? progress,
    required Color accentColor,
    required bool isDark,
    String? comparison,
    Duration floatDelay = Duration.zero,
    VoidCallback? onTap,
  }) {
    final up = comparison?.startsWith('↑') ?? false;

    final card = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark
              ? Colors.white10
              : Colors.black.withValues(alpha: 0.05),
        ),
        boxShadow: [
          // Base shadow (light: crisp drop, dark: faint glow)
          BoxShadow(
            color: isDark
                ? accentColor.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.07),
            blurRadius: isDark ? 14 : 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, color: accentColor, size: 16),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: accentColor,
                        fontWeight: FontWeight.w800,
                        height: 1.0,
                      ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (unit != null) ...[
                const SizedBox(width: 3),
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    unit,
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 3),
            Text(subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 10,
                    color: isDark ? Colors.white38 : Colors.black38)),
          ],
          if (progress != null) ...[
            const SizedBox(height: 8),
            SegmentedProgressBar(
                value: progress, color: accentColor, height: 6, gap: 2),
          ],
          if (comparison != null) ...[
            const SizedBox(height: 4),
            Text(
              comparison,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: up ? Colors.green : Colors.redAccent,
              ),
            ),
          ],
        ],
      ),
    );

    final tappable =
        onTap == null ? card : GestureDetector(onTap: onTap, child: card);

    // Continuous gentle float — staggered so cards move independently
    return tappable
        .animate(
          delay: floatDelay,
          onPlay: (c) => c.repeat(reverse: true),
        )
        .moveY(
          begin: 0,
          end: -5,
          duration: 2400.ms,
          curve: Curves.easeInOut,
        );
  }


  Widget _buildQuickStats(BuildContext context, dailySummary, Color accentColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Today\'s Summary',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildQuickStatItem(
                context,
                icon: Icons.event_available_rounded,
                label: 'Sessions',
                value: '${dailySummary?.sessionCount ?? 0}',
                accentColor: accentColor,
                isDark: isDark,
              ),
              _buildQuickStatItem(
                context,
                icon: Icons.speed_rounded,
                label: 'Avg Pace',
                value: dailySummary?.totalDuration != null && dailySummary!.totalDuration.inMinutes > 0
                    ? '${(dailySummary.totalDuration.inMinutes / (dailySummary.totalDistanceInKm > 0 ? dailySummary.totalDistanceInKm : 1)).toStringAsFixed(1)} min/km'
                    : '-- min/km',
                accentColor: accentColor,
                isDark: isDark,
              ),
              _buildQuickStatItem(
                context,
                icon: Icons.emoji_events_outlined,
                label: 'Goals',
                value: '${(dailySummary?.stepGoalAchieved == true ? 1 : 0) + (dailySummary?.distanceGoalAchieved == true ? 1 : 0)}/2',
                accentColor: accentColor,
                isDark: isDark,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStatItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color accentColor,
    required bool isDark,
  }) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: accentColor, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

// ─── Analytics Card ──────────────────────────────────────────────────────────

class _AnalyticsCard extends ConsumerStatefulWidget {
  final Color accentColor;
  final bool isDark;

  const _AnalyticsCard({required this.accentColor, required this.isDark});

  @override
  ConsumerState<_AnalyticsCard> createState() => _AnalyticsCardState();
}

class _AnalyticsCardState extends ConsumerState<_AnalyticsCard> {
  MetricType _metric = MetricType.steps;
  bool _isMonth = false;

  double _getValue(DailySummary s) => _metric.getValue(s);
  double _getGoal(Goals? g) => _metric.getGoal(g);

  @override
  Widget build(BuildContext context) {
    final accentColor = widget.accentColor;
    final isDark = widget.isDark;
    final now = DateTime.now();
    final monthKey = now.year * 100 + now.month;
    final goals = ref.watch(goalsProvider);
    final weekData = ref.watch(weeklySummariesProvider);
    final monthData = ref.watch(monthlySummariesProvider(monthKey));

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Analytics',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w600)),
              // Week / Month toggle
              Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.08)
                      : Colors.black.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _periodBtn('Week', !_isMonth, accentColor, isDark),
                    _periodBtn('Month', _isMonth, accentColor, isDark),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Metric selector row
          Row(
            children: MetricType.values.map((m) {
              final sel = m == _metric;
              final isLast = m == MetricType.values.last;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _metric = m),
                  child: Container(
                    margin: EdgeInsets.only(right: isLast ? 0 : 6),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: sel
                          ? accentColor.withValues(alpha: 0.15)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: sel
                            ? accentColor.withValues(alpha: 0.5)
                            : Colors.transparent,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(m.icon,
                            size: 16,
                            color: sel
                                ? accentColor
                                : (isDark
                                    ? Colors.white38
                                    : Colors.black38)),
                        const SizedBox(height: 2),
                        Text(
                          m.shortLabel,
                          style: TextStyle(
                            fontSize: 10,
                            color: sel
                                ? accentColor
                                : (isDark
                                    ? Colors.white54
                                    : Colors.black45),
                            fontWeight: sel
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // Chart
          SizedBox(
            height: 180,
            child: _isMonth
                ? monthData.when(
                    data: (s) =>
                        _buildHeatmap(s, goals, accentColor, isDark),
                    loading: () => Center(
                        child: CircularProgressIndicator(
                            color: accentColor, strokeWidth: 2)),
                    error: (_, __) => const SizedBox(),
                  )
                : weekData.when(
                    data: (s) =>
                        _buildWeekChart(s, goals, accentColor, isDark),
                    loading: () => Center(
                        child: CircularProgressIndicator(
                            color: accentColor, strokeWidth: 2)),
                    error: (_, __) => const SizedBox(),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _periodBtn(
      String label, bool selected, Color accentColor, bool isDark) {
    return GestureDetector(
      onTap: () => setState(() => _isMonth = label == 'Month'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? accentColor : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected
                ? Colors.black
                : (isDark ? Colors.white54 : Colors.black45),
          ),
        ),
      ),
    );
  }

  Widget _buildWeekChart(List<DailySummary> summaries, Goals? goals,
      Color accentColor, bool isDark) {
    final goal = _getGoal(goals);
    final now = DateTime.now();
    double maxY = goal * 1.3;
    final List<BarChartGroupData> bars = [];

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final s = summaries.where((s) =>
          s.date.year == date.year &&
          s.date.month == date.month &&
          s.date.day == date.day).firstOrNull;
      final value = s != null ? _getValue(s) : 0.0;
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
    // weekday: Mon=1..Sun=7 → Sun-based: Sun=0, Mon=1..Sat=6
    final todayIdx = now.weekday % 7;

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
              final dayIdx = (todayIdx - 6 + idx + 7) % 7;
              return Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  dayNames[dayIdx],
                  style: TextStyle(
                    color: idx == 6
                        ? accentColor
                        : (isDark ? Colors.white54 : Colors.black45),
                    fontSize: 11,
                    fontWeight:
                        idx == 6 ? FontWeight.w600 : FontWeight.w400,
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

  Widget _buildHeatmap(List<DailySummary> summaries, Goals? goals,
      Color accentColor, bool isDark) {
    final now = DateTime.now();
    final daysInMonth = DateUtils.getDaysInMonth(now.year, now.month);
    final firstDay = DateTime(now.year, now.month, 1);
    final startOffset = firstDay.weekday % 7; // 0=Sun start
    final goal = _getGoal(goals);

    final Map<int, double> dayValues = {};
    for (final s in summaries) {
      if (s.date.year == now.year && s.date.month == now.month) {
        dayValues[s.date.day] = _getValue(s);
      }
    }

    return Column(
      children: [
        // Day-of-week headers
        Row(
          children: ['S', 'M', 'T', 'W', 'T', 'F', 'S']
              .map((l) => Expanded(
                    child: Center(
                      child: Text(l,
                          style: TextStyle(
                              fontSize: 10,
                              color: isDark
                                  ? Colors.white38
                                  : Colors.black38)),
                    ),
                  ))
              .toList(),
        ),
        const SizedBox(height: 4),
        Expanded(
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 3,
              crossAxisSpacing: 3,
            ),
            itemCount: startOffset + daysInMonth,
            itemBuilder: (context, index) {
              if (index < startOffset) return const SizedBox();
              final day = index - startOffset + 1;
              final value = dayValues[day];
              final isToday = day == now.day;
              final isFuture = day > now.day;

              double intensity = 0;
              if (value != null && value > 0 && goal > 0) {
                intensity = (value / goal).clamp(0.0, 1.0);
              }

              final Color cellColor = isFuture
                  ? (isDark
                      ? Colors.white.withValues(alpha: 0.04)
                      : Colors.black.withValues(alpha: 0.03))
                  : value == null || value == 0
                      ? (isDark
                          ? Colors.white.withValues(alpha: 0.07)
                          : Colors.black.withValues(alpha: 0.06))
                      : accentColor.withValues(alpha: 0.15 + intensity * 0.85);

              return Container(
                decoration: BoxDecoration(
                  color: cellColor,
                  borderRadius: BorderRadius.circular(4),
                  border: isToday
                      ? Border.all(color: accentColor, width: 1.5)
                      : null,
                ),
                child: Center(
                  child: Text(
                    '$day',
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight: isToday
                          ? FontWeight.w700
                          : FontWeight.w400,
                      color: isToday
                          ? accentColor
                          : intensity > 0.6
                              ? Colors.black87
                              : (isDark
                                  ? Colors.white38
                                  : Colors.black38),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ─── Weekly Goals Donut Card ──────────────────────────────────────────────────

// Fixed second-donut color — contrasts with all three accent options
const Color _distColor = Color(0xFF00CFFF); // electric cyan

class _WeeklyGoalsCard extends ConsumerStatefulWidget {
  final Color accentColor;
  final bool isDark;
  const _WeeklyGoalsCard({required this.accentColor, required this.isDark});

  @override
  ConsumerState<_WeeklyGoalsCard> createState() => _WeeklyGoalsCardState();
}

class _WeeklyGoalsCardState extends ConsumerState<_WeeklyGoalsCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1400));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    Future.delayed(const Duration(milliseconds: 350), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accentColor = widget.accentColor;
    final isDark = widget.isDark;
    final goals = ref.watch(goalsProvider);
    final weeklyData = ref.watch(weeklySummariesProvider);
    final streaks = ref.watch(streaksProvider);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05),
        ),
      ),
      child: weeklyData.when(
        loading: () => SizedBox(
          height: 200,
          child: Center(
              child: CircularProgressIndicator(
                  color: accentColor, strokeWidth: 2)),
        ),
        error: (_, __) => const SizedBox(),
        data: (summaries) {
          final stepGoal = (goals?.dailyStepGoal ?? 10000).toDouble();
          final distGoal = goals?.dailyDistanceInKm ?? 5.0;

          int stepDays = 0, distDays = 0, activeDays = 0;
          final now = DateTime.now();
          for (int i = 6; i >= 0; i--) {
            final date = now.subtract(Duration(days: i));
            final s = summaries.where((s) =>
                s.date.year == date.year &&
                s.date.month == date.month &&
                s.date.day == date.day).firstOrNull;
            if (s != null && s.totalSteps > 0) activeDays++;
            if (s != null && s.totalSteps >= stepGoal) stepDays++;
            if (s != null && s.totalDistanceInKm >= distGoal) distDays++;
          }

          return AnimatedBuilder(
            animation: _anim,
            builder: (context, _) {
              final t = _anim.value;
              const spare = 0.001;

              return Column(
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Weekly Goals',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      // Days active pill
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (streaks != null && streaks.currentStreak > 0) ...[
                              Icon(Icons.electric_bolt_rounded,
                                  color: accentColor, size: 12),
                              const SizedBox(width: 3),
                            ],
                            Text(
                              '$activeDays days active',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: accentColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Two donuts side by side
                  Row(
                    children: [
                      // Steps donut
                      Expanded(
                        child: _buildSingleDonut(
                          context: context,
                          t: t,
                          spare: spare,
                          days: stepDays,
                          color: accentColor,
                          emptyColor: accentColor.withValues(alpha: 0.12),
                          label: 'Steps Goal',
                          centerColor: accentColor,
                          isDark: isDark,
                        ),
                      ),

                      // Divider
                      Container(
                        width: 1,
                        height: 120,
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        color: isDark
                            ? Colors.white10
                            : Colors.black.withValues(alpha: 0.07),
                      ),

                      // Distance donut
                      Expanded(
                        child: _buildSingleDonut(
                          context: context,
                          t: t,
                          spare: spare,
                          days: distDays,
                          color: _distColor,
                          emptyColor: _distColor.withValues(alpha: 0.12),
                          label: 'Distance Goal',
                          centerColor: _distColor,
                          isDark: isDark,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildSingleDonut({
    required BuildContext context,
    required double t,
    required double spare,
    required int days,
    required Color color,
    required Color emptyColor,
    required String label,
    required Color centerColor,
    required bool isDark,
  }) {
    final animated = (days * t).clamp(spare, 7.0);
    final remaining = (7 - days * t).clamp(spare, 7.0);

    return Column(
      children: [
        SizedBox(
          width: 120,
          height: 120,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  startDegreeOffset: -90,
                  centerSpaceRadius: 38,
                  sectionsSpace: days == 0 ? 0 : 3,
                  pieTouchData: PieTouchData(enabled: false),
                  sections: [
                    PieChartSectionData(
                      value: animated,
                      color: color,
                      radius: 14,
                      title: '',
                      borderSide: BorderSide.none,
                    ),
                    PieChartSectionData(
                      value: remaining,
                      color: emptyColor,
                      radius: 14,
                      title: '',
                      borderSide: BorderSide.none,
                    ),
                  ],
                ),
              ),
              // Center text
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$days',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: centerColor,
                          fontWeight: FontWeight.w800,
                          height: 1.0,
                        ),
                  ),
                  Text(
                    '/ 7',
                    style: TextStyle(
                      fontSize: 10,
                      color: isDark ? Colors.white38 : Colors.black38,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─── Backup Reminder Banner ───────────────────────────────────────────────────

class _BackupReminderBanner extends ConsumerWidget {
  final Color accentColor;
  final bool isDark;
  const _BackupReminderBanner(
      {required this.accentColor, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.backup_rounded,
                color: Colors.orange, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Back up your data',
                    style: TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 13)),
                Text(
                  'Your walks are stored locally. Tap Settings → Data & Backup.',
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? Colors.white54 : Colors.black45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => ref
                .read(appPrefsProvider.notifier)
                .markBackupReminderSent(),
            child: Icon(Icons.close_rounded,
                size: 18,
                color: isDark ? Colors.white38 : Colors.black38),
          ),
        ],
      ),
    );
  }
}

