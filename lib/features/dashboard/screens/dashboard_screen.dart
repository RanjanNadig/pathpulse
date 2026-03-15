import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/helpers.dart';
import '../../profile/providers/profile_provider.dart';
import '../providers/goals_provider.dart';
import '../../../services/tracking_service.dart';
import '../../walk/screens/walk_screen.dart';
import '../../history/screens/history_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../settings/screens/settings_screen.dart';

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
    final accentColor = ref.watch(currentAccentColorProvider);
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            DateFormat('EEEE, MMMM d').format(DateTime.now()),
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: isDark ? Colors.white54 : Colors.black45,
                                ),
                          ).animate().fadeIn(delay: 200.ms),
                        ],
                      ),
                    ),
                    // Settings button
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const SettingsScreen()),
                        );
                      },
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: accentColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.settings_outlined, color: accentColor),
                      ),
                    ).animate().fadeIn(delay: 300.ms).scale(),
                  ],
                ),

                const SizedBox(height: 24),

                // Streak card
                if (streaks != null && streaks.currentStreak > 0)
                  _buildStreakCard(context, streaks.currentStreak, streaks.longestStreak, accentColor, isDark)
                      .animate()
                      .fadeIn(delay: 400.ms)
                      .slideY(begin: 0.1, end: 0),

                const SizedBox(height: 20),

                // Main metrics grid
                _buildMetricsGrid(context, dailySummary, goals, accentColor, isDark)
                    .animate()
                    .fadeIn(delay: 500.ms),

                const SizedBox(height: 24),

                // Weekly chart
                _buildWeeklyChart(context, accentColor, isDark).animate().fadeIn(delay: 600.ms),

                const SizedBox(height: 24),

                // Quick stats
                _buildQuickStats(context, dailySummary, accentColor, isDark).animate().fadeIn(delay: 700.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStreakCard(BuildContext context, int currentStreak, int longestStreak, Color accentColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            accentColor.withOpacity(0.2),
            accentColor.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accentColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.local_fire_department_rounded,
              color: Colors.black,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$currentStreak Day Streak!',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                Text(
                  'Longest: $longestStreak days',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          // Streak animation
          ...List.generate(3, (index) {
            return Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ).animate(delay: Duration(milliseconds: 800 + (index * 100))).scale(
                    begin: const Offset(0, 0),
                    end: const Offset(1, 1),
                    curve: Curves.elasticOut,
                  ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid(BuildContext context, dailySummary, goals, Color accentColor, bool isDark) {
    final steps = dailySummary?.totalSteps ?? 0;
    final distance = dailySummary?.totalDistanceInKm ?? 0.0;
    final calories = dailySummary?.totalCalories ?? 0.0;
    final duration = dailySummary?.totalDuration ?? Duration.zero;

    final stepGoal = goals?.dailyStepGoal ?? AppConstants.defaultStepGoal;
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
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildMetricCard(
                context,
                icon: Icons.route_rounded,
                title: 'Distance',
                value: '${distance.toStringAsFixed(2)}',
                unit: 'km',
                subtitle: 'Goal: ${distanceGoal.toStringAsFixed(1)} km',
                progress: (distance / distanceGoal).clamp(0.0, 1.0),
                accentColor: accentColor,
                isDark: isDark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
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
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildMetricCard(
                context,
                icon: Icons.timer_outlined,
                title: 'Active Time',
                value: '${duration.inHours}h ${duration.inMinutes.remainder(60)}m',
                accentColor: accentColor,
                isDark: isDark,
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
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05),
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
              Text(
                title,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              if (unit != null) ...[
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    unit,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ],
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          if (progress != null) ...[
            const SizedBox(height: 12),
            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: accentColor.withOpacity(0.1),
                valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                minHeight: 6,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildWeeklyChart(BuildContext context, Color accentColor, bool isDark) {
    final weeklyData = ref.watch(weeklySummariesProvider);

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Weekly Progress',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'This Week',
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: weeklyData.when(
              data: (summaries) => _buildBarChart(summaries, accentColor, isDark),
              loading: () => Center(
                child: CircularProgressIndicator(color: accentColor),
              ),
              error: (_, __) => Center(
                child: Text('Error loading data', style: TextStyle(color: accentColor)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart(List summaries, Color accentColor, bool isDark) {
    // Generate data for the last 7 days
    final now = DateTime.now();
    final List<BarChartGroupData> barGroups = [];

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final daySummaries = summaries.where((s) {
        final summaryDate = s.date as DateTime;
        return summaryDate.year == date.year &&
            summaryDate.month == date.month &&
            summaryDate.day == date.day;
      }).toList();

      final steps = daySummaries.isEmpty
          ? 0.0
          : daySummaries.fold<double>(0, (sum, s) => sum + (s.totalSteps as num).toDouble());

      // Normalize to 0-1 range (assuming max 20000 steps)
      final normalizedValue = (steps / 20000).clamp(0.0, 1.0);

      barGroups.add(
        BarChartGroupData(
          x: 6 - i,
          barRods: [
            BarChartRodData(
              toY: normalizedValue * 5, // Max height is 5
              color: i == 0 ? accentColor : accentColor.withOpacity(0.4),
              width: 20,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
          ],
        ),
      );
    }

    final dayLabels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final todayIndex = now.weekday - 1;

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 5,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              show: true,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                final dayIndex = (todayIndex - 6 + index) % 7;
                if (index < 0 || index >= 7) return const SizedBox();
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    dayLabels[(dayIndex + 7) % 7],
                    style: TextStyle(
                      color: index == 6 ? accentColor : (isDark ? Colors.white54 : Colors.black45),
                      fontSize: 12,
                      fontWeight: index == 6 ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                );
              },
            ),
          ),
          leftTitles: const AxisTitles(sideTitles: SideTitles(show: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(show: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(show: false)),
        ),
        borderData: FlBorderData(show: false),
        gridData: const FlGridData(show: false),
        barGroups: barGroups,
      ),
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
