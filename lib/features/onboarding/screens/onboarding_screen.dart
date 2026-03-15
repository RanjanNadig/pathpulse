import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../models/user_profile.dart';
import '../../../models/goals.dart';
import '../../../core/utils/app_prefs.dart';
import '../../../services/biometric_service.dart';
import '../../profile/providers/profile_provider.dart';
import '../../dashboard/providers/goals_provider.dart';
import '../../dashboard/screens/dashboard_screen.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _heightController = TextEditingController(text: '170');
  final _weightController = TextEditingController(text: '70');
  final _ageController = TextEditingController(text: '25');
  String _selectedGender = 'male';
  String _selectedAccentColor = 'neonGreen';
  int _dailyStepGoal = 10000;
  int _dailyDistanceKm = 5;
  int _dailyCalorieGoal = 500;

  // Security page state
  bool _biometricAvailable = false;
  bool _biometricEnabled = false;
  bool _biometricCheckDone = false;

  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _ageController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    // Validate the profile form before leaving page 1
    if (_currentPage == 1 && !(_formKey.currentState?.validate() ?? true)) {
      return;
    }
    if (_currentPage < 4) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _completeOnboarding() async {
    final profile = UserProfile.create(
      name: _nameController.text.trim(),
      height: double.tryParse(_heightController.text) ?? 170,
      weight: double.tryParse(_weightController.text) ?? 70,
      age: int.tryParse(_ageController.text) ?? 25,
      gender: _selectedGender,
      accentColor: _selectedAccentColor,
    );

    await ref.read(userProfileProvider.notifier).createProfile(profile);

    // Save goals chosen during onboarding
    final goals = Goals.create(
      dailyStepGoal: _dailyStepGoal,
      dailyDistanceGoal: _dailyDistanceKm * 1000,
      dailyCalorieGoal: _dailyCalorieGoal,
    );
    await ref.read(goalsProvider.notifier).updateGoals(goals);

    // Save biometric preference chosen during onboarding
    if (_biometricEnabled) {
      await ref.read(appPrefsProvider.notifier).setBiometric(true);
    }

    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accentColor = AccentColors.fromString(_selectedAccentColor);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000000) : const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            _buildProgressIndicator(accentColor),

            // Page content
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: [
                  _buildWelcomePage(accentColor, isDark),
                  _buildProfilePage(accentColor, isDark),
                  _buildGoalsPage(accentColor, isDark),
                  _buildPreferencesPage(accentColor, isDark),
                  _buildSecurityPage(accentColor, isDark),
                ],
              ),
            ),

            // Navigation buttons
            _buildNavigationButtons(accentColor, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(Color accentColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: List.generate(5, (index) {
          final isActive = index <= _currentPage;
          return Expanded(
            child: Container(
              height: 4,
              margin: index < 4 ? const EdgeInsets.only(right: 8) : EdgeInsets.zero,
              decoration: BoxDecoration(
                color: isActive ? accentColor : accentColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildWelcomePage(Color accentColor, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Logo
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: accentColor, width: 2),
            ),
            child: Icon(
              Icons.directions_walk_rounded,
              size: 60,
              color: accentColor,
            ),
          ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

          const SizedBox(height: 32),

          Text(
            'Welcome to ${AppConstants.appName}',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.3, end: 0),

          const SizedBox(height: 16),

          Text(
            'Your personal offline walking tracker.\nTrack your steps, routes, and achieve your fitness goals.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: isDark ? Colors.white54 : Colors.black45,
                ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.3, end: 0),

          const SizedBox(height: 48),

          // Features
          _buildFeatureItem(
            Icons.route_rounded,
            'GPS Route Tracking',
            'Track your walking routes with precision',
            accentColor,
            isDark,
          ).animate().fadeIn(delay: 700.ms).slideX(begin: 0.3, end: 0),

          const SizedBox(height: 16),

          _buildFeatureItem(
            Icons.directions_walk_rounded,
            'Step Counter',
            'Count every step you take throughout the day',
            accentColor,
            isDark,
          ).animate().fadeIn(delay: 800.ms).slideX(begin: 0.3, end: 0),

          const SizedBox(height: 16),

          _buildFeatureItem(
            Icons.analytics_rounded,
            'Analytics Dashboard',
            'View detailed statistics and track your progress',
            accentColor,
            isDark,
          ).animate().fadeIn(delay: 900.ms).slideX(begin: 0.3, end: 0),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String subtitle, Color accentColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: accentColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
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
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfilePage(Color accentColor, bool isDark) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Create Your Profile',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'This helps us calculate calories and personalize your experience',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isDark ? Colors.white54 : Colors.black45,
                  ),
            ),
            const SizedBox(height: 32),

            // Name field
            _buildTextField(
              controller: _nameController,
              label: 'Your Name',
              icon: Icons.person_outline,
              accentColor: accentColor,
              isDark: isDark,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Gender selection
            Text(
              'Gender',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _buildGenderOption(
                    'Male',
                    Icons.male_rounded,
                    'male',
                    accentColor,
                    isDark,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildGenderOption(
                    'Female',
                    Icons.female_rounded,
                    'female',
                    accentColor,
                    isDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Height, Weight, Age row
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _heightController,
                    label: 'Height (cm)',
                    icon: Icons.height_rounded,
                    accentColor: accentColor,
                    isDark: isDark,
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      final n = double.tryParse(v ?? '');
                      if (n == null || n < 50 || n > 300) return '50–300';
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTextField(
                    controller: _weightController,
                    label: 'Weight (kg)',
                    icon: Icons.monitor_weight_outlined,
                    accentColor: accentColor,
                    isDark: isDark,
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      final n = double.tryParse(v ?? '');
                      if (n == null || n < 10 || n > 500) return '10–500';
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTextField(
                    controller: _ageController,
                    label: 'Age',
                    icon: Icons.cake_outlined,
                    accentColor: accentColor,
                    isDark: isDark,
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      final n = int.tryParse(v ?? '');
                      if (n == null || n < 1 || n > 120) return '1–120';
                      return null;
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGenderOption(String label, IconData icon, String value, Color accentColor, bool isDark) {
    final isSelected = _selectedGender == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedGender = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? accentColor.withOpacity(0.1) : (isDark ? const Color(0xFF1A1A1A) : Colors.white),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? accentColor : (isDark ? Colors.white12 : Colors.black12),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? accentColor : null, size: 32),
            const SizedBox(height: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: isSelected ? accentColor : null,
                    fontWeight: isSelected ? FontWeight.w600 : null,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required Color accentColor,
    required bool isDark,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: accentColor),
        filled: true,
        fillColor: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: isDark ? Colors.white12 : Colors.black12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: accentColor, width: 2),
        ),
      ),
    );
  }

  Widget _buildGoalsPage(Color accentColor, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Set Your Daily Goals',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'These targets help you stay on track. You can change them anytime in the app.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white54 : Colors.black45,
                ),
          ),
          const SizedBox(height: 36),

          // Step goal
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
              borderRadius: BorderRadius.circular(20),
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
                        color: accentColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.directions_walk_rounded,
                          color: accentColor, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Daily Step Goal',
                              style: TextStyle(fontWeight: FontWeight.w600)),
                          Text(
                            '${_dailyStepGoal >= 1000 ? '${(_dailyStepGoal / 1000).toStringAsFixed(1)}k' : _dailyStepGoal} steps',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  color: accentColor,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: accentColor,
                    inactiveTrackColor: accentColor.withValues(alpha: 0.2),
                    thumbColor: accentColor,
                    overlayColor: accentColor.withValues(alpha: 0.12),
                    trackHeight: 4,
                  ),
                  child: Slider(
                    value: _dailyStepGoal.toDouble(),
                    min: 2000,
                    max: 25000,
                    divisions: 23,
                    onChanged: (v) =>
                        setState(() => _dailyStepGoal = v.round()),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('2,000',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: isDark ? Colors.white38 : Colors.black38)),
                    Text('25,000',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: isDark ? Colors.white38 : Colors.black38)),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Distance goal
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
              borderRadius: BorderRadius.circular(20),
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
                        color: const Color(0xFF00CFFF).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.route_rounded,
                          color: Color(0xFF00CFFF), size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Daily Distance Goal',
                              style: TextStyle(fontWeight: FontWeight.w600)),
                          Text(
                            '$_dailyDistanceKm km',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  color: const Color(0xFF00CFFF),
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: const Color(0xFF00CFFF),
                    inactiveTrackColor:
                        const Color(0xFF00CFFF).withValues(alpha: 0.2),
                    thumbColor: const Color(0xFF00CFFF),
                    overlayColor:
                        const Color(0xFF00CFFF).withValues(alpha: 0.12),
                    trackHeight: 4,
                  ),
                  child: Slider(
                    value: _dailyDistanceKm.toDouble(),
                    min: 1,
                    max: 20,
                    divisions: 19,
                    onChanged: (v) =>
                        setState(() => _dailyDistanceKm = v.round()),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('1 km',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: isDark ? Colors.white38 : Colors.black38)),
                    Text('20 km',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: isDark ? Colors.white38 : Colors.black38)),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Calorie goal
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
              borderRadius: BorderRadius.circular(20),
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
                        color: Colors.orange.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.local_fire_department_outlined,
                          color: Colors.orange, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Daily Calorie Goal',
                              style: TextStyle(fontWeight: FontWeight.w600)),
                          Text(
                            '$_dailyCalorieGoal kcal',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: Colors.orange,
                    inactiveTrackColor: Colors.orange.withValues(alpha: 0.2),
                    thumbColor: Colors.orange,
                    overlayColor: Colors.orange.withValues(alpha: 0.12),
                    trackHeight: 4,
                  ),
                  child: Slider(
                    value: _dailyCalorieGoal.toDouble(),
                    min: 100,
                    max: 1500,
                    divisions: 28,
                    onChanged: (v) =>
                        setState(() => _dailyCalorieGoal = v.round()),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('100 kcal',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: isDark ? Colors.white38 : Colors.black38)),
                    Text('1,500 kcal',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: isDark ? Colors.white38 : Colors.black38)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferencesPage(Color accentColor, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Personalize Your Experience',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Choose your accent color for the app',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white54 : Colors.black45,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // Accent color selection
          Text(
            'Accent Color',
            style: Theme.of(context).textTheme.titleSmall,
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

          const SizedBox(height: 48),

          // Preview card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: accentColor.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Preview',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: accentColor,
                      ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.directions_walk_rounded,
                        color: accentColor,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '10,000',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: accentColor,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          Text(
                            'steps today',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    // Progress indicator
                    SizedBox(
                      width: 50,
                      height: 50,
                      child: CircularProgressIndicator(
                        value: 0.75,
                        strokeWidth: 4,
                        backgroundColor: accentColor.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Spacer(),

          // Ready message
          Center(
            child: Column(
              children: [
                Icon(
                  Icons.check_circle_outline,
                  color: accentColor,
                  size: 48,
                ),
                const SizedBox(height: 16),
                Text(
                  'You\'re all set!',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  'Let\'s start tracking your walks',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorOption(String name, Color color, String value, bool isDark) {
    final isSelected = _selectedAccentColor == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedAccentColor = value;
        });
      },
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
              border: isSelected
                  ? Border.all(color: isDark ? Colors.white : Colors.black, width: 3)
                  : null,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: isSelected
                ? Icon(
                    Icons.check,
                    color: isDark ? Colors.white : Colors.black,
                    size: 32,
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

  Future<void> _checkBiometricAvailability() async {
    if (_biometricCheckDone) return;
    final available = await BiometricService.isAvailable();
    if (mounted) {
      setState(() {
        _biometricAvailable = available;
        _biometricCheckDone = true;
      });
    }
  }

  Future<void> _toggleBiometric(bool val) async {
    if (!val) {
      setState(() => _biometricEnabled = false);
      return;
    }
    // Prompt to verify it works right here in onboarding
    final ok = await BiometricService.authenticate();
    if (mounted) setState(() => _biometricEnabled = ok);
  }

  Widget _buildSecurityPage(Color accentColor, bool isDark) {
    // Kick off availability check when page is built
    _checkBiometricAvailability();

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Secure Your Data',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'PathPulse stores all your data locally on this device. Enable biometric lock for an extra layer of privacy.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white54 : Colors.black45,
                ),
          ),
          const SizedBox(height: 36),

          // Biometric toggle card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: _biometricEnabled
                  ? Border.all(color: accentColor, width: 1.5)
                  : null,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: (_biometricEnabled
                                ? accentColor
                                : (isDark ? Colors.white12 : Colors.black12))
                            .withValues(alpha: _biometricEnabled ? 0.15 : 1.0),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.fingerprint_rounded,
                        size: 28,
                        color: _biometricEnabled
                            ? accentColor
                            : (isDark ? Colors.white38 : Colors.black38),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Biometric Lock',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 15),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _biometricAvailable
                                ? 'Fingerprint or Face ID to unlock the app'
                                : 'No biometrics enrolled on this device',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: isDark
                                      ? Colors.white54
                                      : Colors.black45,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _biometricEnabled,
                      activeThumbColor: accentColor,
                      activeTrackColor: accentColor.withValues(alpha: 0.4),
                      onChanged: _biometricAvailable ? _toggleBiometric : null,
                    ),
                  ],
                ),
                if (_biometricEnabled) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle_rounded,
                            color: accentColor, size: 16),
                        const SizedBox(width: 8),
                        Text(
                          'Biometric verified — lock is active',
                          style: TextStyle(
                              color: accentColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Skip note
          Center(
            child: Text(
              'You can change this anytime in Settings → Security.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isDark ? Colors.white38 : Colors.black38,
                  ),
              textAlign: TextAlign.center,
            ),
          ),

          const Spacer(),

          // Ready message at bottom
          Center(
            child: Column(
              children: [
                Icon(Icons.check_circle_outline,
                    color: accentColor, size: 48),
                const SizedBox(height: 12),
                Text(
                  'You\'re all set!',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Let\'s start tracking your walks',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isDark ? Colors.white54 : Colors.black45,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons(Color accentColor, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          if (_currentPage > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: _previousPage,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: BorderSide(color: accentColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Back',
                  style: TextStyle(color: accentColor),
                ),
              ),
            ),
          if (_currentPage > 0) const SizedBox(width: 16),
          Expanded(
            flex: _currentPage > 0 ? 1 : 2,
            child: ElevatedButton(
              onPressed: () {
                if (_currentPage == 1 && _formKey.currentState != null) {
                  if (!_formKey.currentState!.validate()) {
                    return;
                  }
                }
                _nextPage();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                _currentPage == 4 ? 'Get Started' : 'Continue',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
