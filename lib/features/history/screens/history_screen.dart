import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../models/walk_session.dart';
import '../providers/sessions_provider.dart';
import '../../profile/providers/profile_provider.dart';
import 'session_detail_screen.dart';

enum _ViewMode { week, month }

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  _ViewMode _viewMode = _ViewMode.week;

  // Week mode: Monday of the displayed week
  late DateTime _selectedWeekStart;

  // Month mode: first day of the displayed month
  late DateTime _selectedMonth;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedWeekStart = _mondayOf(now);
    _selectedMonth = DateTime(now.year, now.month);
  }

  // Returns the Monday of the week containing [date]
  DateTime _mondayOf(DateTime date) {
    final diff = date.weekday - DateTime.monday;
    return DateTime(date.year, date.month, date.day - diff);
  }

  @override
  Widget build(BuildContext context) {
    final accentColor = ref.watch(currentAccentColorProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final sessionsAsync = _viewMode == _ViewMode.week
        ? ref.watch(sessionsByWeekProvider(_selectedWeekStart.millisecondsSinceEpoch))
        : ref.watch(sessionsByMonthProvider(
            _selectedMonth.year * 100 + _selectedMonth.month));

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000000) : const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, accentColor, isDark),
            _buildViewToggle(context, accentColor, isDark),
            _buildPeriodSelector(context, accentColor, isDark),
            Expanded(
              child: sessionsAsync.when(
                data: (sessions) => sessions.isEmpty
                    ? _buildEmptyState(context, accentColor, isDark)
                    : _buildSessionsList(context, sessions, accentColor, isDark),
                loading: () => Center(
                  child: CircularProgressIndicator(color: accentColor),
                ),
                error: (error, _) => Center(
                  child: Text('Error: $error'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, Color accentColor, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Activity History',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ).animate().fadeIn().slideX(begin: -0.1, end: 0),
                const SizedBox(height: 4),
                Text(
                  'Review your past walking sessions',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isDark ? Colors.white54 : Colors.black45,
                      ),
                ).animate().fadeIn(delay: 200.ms),
              ],
            ),
          ),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.history_rounded, color: accentColor),
          ).animate().fadeIn(delay: 300.ms).scale(),
        ],
      ),
    );
  }

  /// Week / Month toggle pill
  Widget _buildViewToggle(BuildContext context, Color accentColor, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            _toggleChip(context, 'Week', _ViewMode.week, accentColor, isDark),
            _toggleChip(context, 'Month', _ViewMode.month, accentColor, isDark),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 350.ms);
  }

  Widget _toggleChip(BuildContext context, String label, _ViewMode mode,
      Color accentColor, bool isDark) {
    final selected = _viewMode == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _viewMode = mode),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? accentColor : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: selected
                      ? Colors.black
                      : (isDark ? Colors.white54 : Colors.black45),
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                ),
          ),
        ),
      ),
    );
  }

  /// Navigation arrows + period label
  Widget _buildPeriodSelector(BuildContext context, Color accentColor, bool isDark) {
    final label = _viewMode == _ViewMode.week
        ? _weekLabel(_selectedWeekStart)
        : DateFormat('MMMM yyyy').format(_selectedMonth);

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: _goBack,
            icon: Icon(Icons.chevron_left, color: accentColor),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          IconButton(
            onPressed: _goForward,
            icon: Icon(Icons.chevron_right, color: accentColor),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1, end: 0);
  }

  void _goBack() {
    setState(() {
      if (_viewMode == _ViewMode.week) {
        _selectedWeekStart = _selectedWeekStart.subtract(const Duration(days: 7));
      } else {
        _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month - 1);
      }
    });
  }

  void _goForward() {
    setState(() {
      if (_viewMode == _ViewMode.week) {
        _selectedWeekStart = _selectedWeekStart.add(const Duration(days: 7));
      } else {
        _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month + 1);
      }
    });
  }

  /// "10 Mar – 16 Mar 2026"  or  "31 Mar – 6 Apr 2026" for cross-month weeks
  String _weekLabel(DateTime monday) {
    final sunday = monday.add(const Duration(days: 6));
    if (monday.month == sunday.month) {
      return '${DateFormat('d').format(monday)} – ${DateFormat('d MMM yyyy').format(sunday)}';
    }
    return '${DateFormat('d MMM').format(monday)} – ${DateFormat('d MMM yyyy').format(sunday)}';
  }

  Widget _buildEmptyState(BuildContext context, Color accentColor, bool isDark) {
    final label = _viewMode == _ViewMode.week ? 'this week' : 'this month';
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(32),
            ),
            child: Icon(
              Icons.history_rounded,
              size: 48,
              color: accentColor.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No walks $label',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start walking to see your sessions here',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white54 : Colors.black45,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildSessionsList(BuildContext context, List<WalkSession> sessions,
      Color accentColor, bool isDark) {
    // Group sessions by calendar date (descending)
    final Map<String, List<WalkSession>> grouped = {};
    for (final session in sessions) {
      final key = DateFormat('yyyy-MM-dd').format(session.startTime);
      grouped.putIfAbsent(key, () => []).add(session);
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      itemCount: grouped.length,
      itemBuilder: (context, index) {
        final dateKey = grouped.keys.elementAt(index);
        final daySessions = grouped[dateKey]!;
        final date = DateTime.parse(dateKey);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                _formatDateHeader(date),
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
            ...daySessions.map(
                (s) => _buildSessionCard(context, s, accentColor, isDark)),
            const SizedBox(height: 16),
          ],
        ).animate().fadeIn(delay: Duration(milliseconds: index * 80)).slideX(begin: 0.1, end: 0);
      },
    );
  }

  String _formatDateHeader(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final d = DateTime(date.year, date.month, date.day);
    if (d == today) return 'Today';
    if (d == yesterday) return 'Yesterday';
    return DateFormat('EEEE, d MMMM').format(date);
  }

  Widget _buildSessionCard(BuildContext context, WalkSession session,
      Color accentColor, bool isDark) {
    final duration = Duration(seconds: session.durationInSeconds);
    final distanceMeters = session.distanceInMeters;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SessionDetailScreen(sessionId: session.id!),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05),
          ),
        ),
        child: Row(
          children: [
            // Time + mood icon
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    AppConstants.moodIcons[session.mood] ??
                        Icons.directions_walk_rounded,
                    color: accentColor,
                    size: 22,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    DateFormat('hh:mm a').format(session.startTime),
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Stats
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _miniStat(context, Icons.timer_outlined,
                          _formatDuration(duration)),
                      const SizedBox(width: 16),
                      _miniStat(
                          context,
                          Icons.route_rounded,
                          distanceMeters >= 1000
                              ? '${(distanceMeters / 1000).toStringAsFixed(2)} km'
                              : '${distanceMeters.toStringAsFixed(0)} m'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _miniStat(context, Icons.directions_walk_rounded,
                          NumberFormat('#,###').format(session.steps)),
                      const SizedBox(width: 16),
                      _miniStat(
                          context,
                          Icons.local_fire_department_outlined,
                          '${session.calories.toStringAsFixed(0)} kcal'),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right,
                color: isDark ? Colors.white24 : Colors.black26),
          ],
        ),
      ),
    );
  }

  Widget _miniStat(BuildContext context, IconData icon, String value) {
    final dim = Theme.of(context).brightness == Brightness.dark
        ? Colors.white38
        : Colors.black38;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: dim),
        const SizedBox(width: 4),
        Text(value, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }

  String _formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60);
    if (h > 0) return '${h}h ${m}m';
    if (m > 0) return '${m}m ${s}s';
    return '${s}s';
  }
}
