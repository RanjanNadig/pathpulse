import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_theme.dart';
import '../../../models/user_profile.dart';
import '../providers/profile_provider.dart';
import '../../dashboard/providers/goals_provider.dart';
import '../../settings/screens/settings_screen.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _nameController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  final _ageController = TextEditingController();
  String _selectedGender = 'male';
  String _selectedAccentColor = 'neonGreen';
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  void _loadProfile() {
    final profile = ref.read(userProfileProvider).profile;
    if (profile != null) {
      _loadProfileFromModel(profile);
    }
  }

  void _loadProfileFromModel(UserProfile profile) {
    _nameController.text = profile.name;
    _heightController.text = profile.height.toString();
    _weightController.text = profile.weight.toString();
    _ageController.text = profile.age.toString();
    _selectedGender = profile.gender;
    _selectedAccentColor = profile.accentColor;
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _nameController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    final profile = ref.read(userProfileProvider).profile;
    if (profile == null) return;

    final name = _nameController.text.trim();
    final height = double.tryParse(_heightController.text);
    final weight = double.tryParse(_weightController.text);
    final age = int.tryParse(_ageController.text);

    // Validate bounds
    final errors = <String>[];
    if (name.isEmpty) errors.add('Name cannot be empty');
    if (height == null || height < 50 || height > 300) {
      errors.add('Height must be between 50–300 cm');
    }
    if (weight == null || weight < 10 || weight > 500) {
      errors.add('Weight must be between 10–500 kg');
    }
    if (age == null || age < 1 || age > 120) {
      errors.add('Age must be between 1–120');
    }

    if (errors.isNotEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errors.first)),
        );
      }
      return;
    }

    profile.name = name;
    profile.height = height!;
    profile.weight = weight!;
    profile.age = age!;
    profile.gender = _selectedGender;
    profile.accentColor = _selectedAccentColor;

    await ref.read(userProfileProvider.notifier).updateProfile(profile);

    setState(() {
      _isEditing = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(userProfileProvider);
    final accentColor = ref.watch(currentAccentColorProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Sync local state when profile updates from external changes
    ref.listen(userProfileProvider, (previous, next) {
      final prevProfile = previous?.profile;
      final nextProfile = next.profile;
      if (nextProfile != null && prevProfile != nextProfile && !_isEditing) {
        _loadProfileFromModel(nextProfile);
      }
    });

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000000) : const Color(0xFFF5F5F5),
      body: SafeArea(
        child: profileState.isLoading
            ? Center(child: CircularProgressIndicator(color: accentColor))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    _buildHeader(context, accentColor, isDark),

                    const SizedBox(height: 24),

                    // Profile card
                    _buildProfileCard(context, profileState.profile, accentColor, isDark),

                    const SizedBox(height: 24),

                    // Accent color selection
                    _buildAccentColorSection(context, accentColor, isDark),

                    const SizedBox(height: 24),

                    // Goals section
                    _buildGoalsSection(context, accentColor, isDark),

                    const SizedBox(height: 24),

                    // Stats
                    if (profileState.profile != null) _buildStatsSection(context, profileState.profile!, accentColor, isDark),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, Color accentColor, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Profile',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ).animate().fadeIn().slideX(begin: -0.1, end: 0),
              const SizedBox(height: 4),
              Text(
                'Manage your personal information',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isDark ? Colors.white54 : Colors.black45,
                    ),
              ).animate().fadeIn(delay: 200.ms),
            ],
          ),
        ),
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
        ).animate().fadeIn(delay: 250.ms).scale(),
        IconButton(
          onPressed: () {
            setState(() {
              _isEditing = !_isEditing;
              if (!_isEditing) {
                _loadProfile(); // Reset changes
              }
            });
          },
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _isEditing ? accentColor : accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _isEditing ? Icons.close : Icons.edit_outlined,
              color: _isEditing ? Colors.black : accentColor,
            ),
          ),
        ).animate().fadeIn(delay: 300.ms).scale(),
      ],
    );
  }

  Widget _buildProfileCard(BuildContext context, UserProfile? profile, Color accentColor, bool isDark) {
    if (profile == null) {
      return const Center(child: Text('No profile data'));
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // Avatar and name
          Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Icon(
                  Icons.person_rounded,
                  size: 40,
                  color: accentColor,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _isEditing
                    ? TextField(
                        controller: _nameController,
                        style: Theme.of(context).textTheme.headlineSmall,
                        decoration: const InputDecoration(
                          labelText: 'Name',
                          border: OutlineInputBorder(),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            profile.name,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            profile.gender == 'male' ? 'Male' : 'Female',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Stats row
          Row(
            children: [
              Expanded(
                child: _isEditing
                    ? TextField(
                        controller: _heightController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Height (cm)',
                          border: OutlineInputBorder(),
                        ),
                      )
                    : _buildProfileStat(
                        context,
                        icon: Icons.height_rounded,
                        label: 'Height',
                        value: '${profile.height.toInt()} cm',
                        accentColor: accentColor,
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _isEditing
                    ? TextField(
                        controller: _weightController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Weight (kg)',
                          border: OutlineInputBorder(),
                        ),
                      )
                    : _buildProfileStat(
                        context,
                        icon: Icons.monitor_weight_outlined,
                        label: 'Weight',
                        value: '${profile.weight.toInt()} kg',
                        accentColor: accentColor,
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _isEditing
                    ? TextField(
                        controller: _ageController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Age',
                          border: OutlineInputBorder(),
                        ),
                      )
                    : _buildProfileStat(
                        context,
                        icon: Icons.cake_outlined,
                        label: 'Age',
                        value: '${profile.age} yrs',
                        accentColor: accentColor,
                      ),
              ),
            ],
          ),

          if (_isEditing) ...[
            const SizedBox(height: 16),
            // Gender selection
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedGender = 'male'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _selectedGender == 'male'
                            ? accentColor.withOpacity(0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedGender == 'male'
                              ? accentColor
                              : (isDark ? Colors.white24 : Colors.black12),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Male',
                          style: TextStyle(
                            color: _selectedGender == 'male' ? accentColor : null,
                            fontWeight: _selectedGender == 'male' ? FontWeight.w600 : null,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedGender = 'female'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _selectedGender == 'female'
                            ? accentColor.withOpacity(0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedGender == 'female'
                              ? accentColor
                              : (isDark ? Colors.white24 : Colors.black12),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Female',
                          style: TextStyle(
                            color: _selectedGender == 'female' ? accentColor : null,
                            fontWeight: _selectedGender == 'female' ? FontWeight.w600 : null,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Save Changes', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ],
      ),
    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildProfileStat(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color accentColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: accentColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: accentColor, size: 20),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }

  Widget _buildAccentColorSection(BuildContext context, Color accentColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Accent Color',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildColorOption('Neon Green', AccentColors.neonGreen, 'neonGreen', isDark),
              _buildColorOption('Neon Red', AccentColors.neonRed, 'neonRed', isDark),
              _buildColorOption('Neon Yellow', AccentColors.neonYellow, 'neonYellow', isDark),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildColorOption(String name, Color color, String value, bool isDark) {
    final isSelected = _selectedAccentColor == value;

    return GestureDetector(
      onTap: () async {
        setState(() {
          _selectedAccentColor = value;
        });

        final profile = ref.read(userProfileProvider).profile;
        if (profile != null) {
          profile.accentColor = value;
          await ref.read(userProfileProvider.notifier).updateProfile(profile);
        }
      },
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(18),
              border: isSelected
                  ? Border.all(color: isDark ? Colors.white : Colors.black, width: 3)
                  : null,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: isSelected
                ? Icon(
                    Icons.check,
                    color: isDark ? Colors.white : Colors.black,
                    size: 28,
                  )
                : null,
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }

  Widget _buildGoalsSection(BuildContext context, Color accentColor, bool isDark) {
    final goals = ref.watch(goalsProvider);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Daily Goals',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              Icon(Icons.flag_outlined, color: accentColor),
            ],
          ),
          const SizedBox(height: 16),
          // Step goal
          _buildGoalItem(
            context,
            icon: Icons.directions_walk_rounded,
            label: 'Step Goal',
            value: '${NumberFormat('#,###').format(goals?.dailyStepGoal ?? 10000)} steps',
            accentColor: accentColor,
            onTap: () => _showGoalDialog(
              context,
              title: 'Step Goal',
              currentValue: goals?.dailyStepGoal ?? 10000,
              onSave: (value) => ref.read(goalsProvider.notifier).setStepGoal(value),
            ),
          ),
          const Divider(height: 24),
          // Distance goal
          _buildGoalItem(
            context,
            icon: Icons.route_rounded,
            label: 'Distance Goal',
            value: '${((goals?.dailyDistanceGoal ?? 5000) / 1000).toStringAsFixed(1)} km',
            accentColor: accentColor,
            onTap: () => _showGoalDialog(
              context,
              title: 'Distance Goal (meters)',
              currentValue: goals?.dailyDistanceGoal ?? 5000,
              onSave: (value) => ref.read(goalsProvider.notifier).setDistanceGoal(value),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildGoalItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color accentColor,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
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
                  label,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: isDark(context) ? Colors.white24 : Colors.black26,
          ),
        ],
      ),
    );
  }

  bool isDark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

  Widget _buildStatsSection(BuildContext context, UserProfile profile, Color accentColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Health Metrics',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  context,
                  label: 'BMI',
                  value: profile.bmi.toStringAsFixed(1),
                  subtitle: _getBMICategory(profile.bmi),
                  accentColor: accentColor,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildMetricCard(
                  context,
                  label: 'BMR',
                  value: '${profile.bmr.toStringAsFixed(0)}',
                  subtitle: 'kcal/day',
                  accentColor: accentColor,
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildMetricCard(
    BuildContext context, {
    required String label,
    required String value,
    required String subtitle,
    required Color accentColor,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accentColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: accentColor,
                  fontWeight: FontWeight.w700,
                ),
          ),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  void _showGoalDialog(
    BuildContext context, {
    required String title,
    required int currentValue,
    required Future<void> Function(int) onSave,
  }) {
    final controller = TextEditingController(text: currentValue.toString());

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final value = int.tryParse(controller.text);
              if (value != null && value > 0) {
                final nav = Navigator.of(dialogContext);
                await onSave(value);
                ref.invalidate(goalsProvider);
                nav.pop();
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    ).then((_) => controller.dispose());
  }
}
