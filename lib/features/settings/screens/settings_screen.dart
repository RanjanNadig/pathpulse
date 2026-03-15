import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:file_picker/file_picker.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/app_prefs.dart';
import '../../../database/isar_provider.dart';
import '../../../services/biometric_service.dart';
import '../../profile/providers/profile_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _isExporting = false;
  bool _isImporting = false;

  @override
  Widget build(BuildContext context) {
    final accentColor = ref.watch(currentAccentColorProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000000) : const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.w600)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Appearance section
            _buildSectionHeader(context, 'Appearance', isDark),
            const SizedBox(height: 12),
            _buildThemeSection(context, accentColor, isDark),

            const SizedBox(height: 24),

            // Tracking section
            _buildSectionHeader(context, 'Tracking', isDark),
            const SizedBox(height: 12),
            _buildTrackingSection(context, accentColor, isDark),

            const SizedBox(height: 24),

            // Security section
            _buildSectionHeader(context, 'Security', isDark),
            const SizedBox(height: 12),
            _buildSecuritySection(context, accentColor, isDark),

            const SizedBox(height: 24),

            // Data section
            _buildSectionHeader(context, 'Data & Backup', isDark),
            const SizedBox(height: 12),
            _buildDataSection(context, accentColor, isDark),
            _buildBackupWarning(context, isDark),

            const SizedBox(height: 24),

            // About section
            _buildSectionHeader(context, 'About', isDark),
            const SizedBox(height: 12),
            _buildAboutSection(context, accentColor, isDark),

            const SizedBox(height: 24),

            // Danger zone
            _buildSectionHeader(context, 'Danger Zone', isDark, isDanger: true),
            const SizedBox(height: 12),
            _buildDangerZone(context, accentColor, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, bool isDark, {bool isDanger = false}) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: isDanger ? Colors.red : null,
          ),
    ).animate().fadeIn().slideX(begin: -0.1, end: 0);
  }

  Widget _buildTrackingSection(BuildContext context, Color accentColor, bool isDark) {
    final prefs = ref.watch(appPrefsProvider);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: SwitchListTile(
        title: const Text('Background Step Counting',
            style: TextStyle(fontWeight: FontWeight.w600)),
        subtitle: const Text(
            'Count steps all day without starting a walk. Location stays off.'),
        value: prefs.passiveStepTrackingEnabled,
        activeColor: accentColor,
        onChanged: (val) =>
            ref.read(appPrefsProvider.notifier).setPassiveStepTracking(val),
        secondary: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(Icons.directions_walk_rounded,
              color: accentColor, size: 18),
        ),
      ),
    );
  }

  Widget _buildSecuritySection(BuildContext context, Color accentColor, bool isDark) {
    final prefs = ref.watch(appPrefsProvider);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: SwitchListTile(
        title: const Text('Biometric Lock',
            style: TextStyle(fontWeight: FontWeight.w600)),
        subtitle: const Text('Require fingerprint or face unlock to open the app.'),
        value: prefs.biometricEnabled,
        activeColor: accentColor,
        onChanged: (val) async {
          if (val) {
            // Capture messenger before async gap
            final messenger = ScaffoldMessenger.of(context);
            // Verify biometrics work before enabling
            final available = await BiometricService.isAvailable();
            if (!available) {
              messenger.showSnackBar(
                const SnackBar(
                  content: Text('No biometrics enrolled on this device.'),
                ),
              );
              return;
            }
            final ok = await BiometricService.authenticate();
            if (!ok) return;
          }
          await ref.read(appPrefsProvider.notifier).setBiometric(val);
        },
        secondary: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(Icons.fingerprint_rounded, color: accentColor, size: 18),
        ),
      ),
    );
  }

  Widget _buildThemeSection(BuildContext context, Color accentColor, bool isDark) {
    final themeMode = ref.watch(themeModeProvider);
    final profile = ref.watch(userProfileProvider).profile;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildSettingsTile(
            context,
            icon: Icons.dark_mode_outlined,
            title: 'Theme Mode',
            subtitle: _getThemeModeName(themeMode),
            accentColor: accentColor,
            isDark: isDark,
            onTap: () => _showThemeDialog(context),
          ),
          const Divider(height: 1, indent: 56),
          _buildSettingsTile(
            context,
            icon: Icons.palette_outlined,
            title: 'Accent Color',
            subtitle: AppConstants.accentColorNames[profile?.accentColor ?? 'neonGreen'] ?? 'Neon Green',
            accentColor: accentColor,
            isDark: isDark,
            trailing: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1, end: 0);
  }

  String _getThemeModeName(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.system:
        return 'System';
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
    }
  }

  Widget _buildDataSection(BuildContext context, Color accentColor, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildSettingsTile(
            context,
            icon: Icons.file_upload_outlined,
            title: 'Export Database',
            subtitle: 'Backup all your data to a file',
            accentColor: accentColor,
            isDark: isDark,
            isLoading: _isExporting,
            onTap: _exportDatabase,
          ),
          const Divider(height: 1, indent: 56),
          _buildSettingsTile(
            context,
            icon: Icons.file_download_outlined,
            title: 'Import Database',
            subtitle: 'Restore data from a backup file',
            accentColor: accentColor,
            isDark: isDark,
            isLoading: _isImporting,
            onTap: _importDatabase,
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildBackupWarning(BuildContext context, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.orange.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Your walks, routes, and progress are stored only on this device. '
              'Export a backup before uninstalling the app — your data cannot be recovered otherwise.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isDark ? Colors.orange.shade200 : Colors.orange.shade900,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection(BuildContext context, Color accentColor, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildSettingsTile(
            context,
            icon: Icons.info_outline,
            title: 'App Version',
            subtitle: AppConstants.appVersion,
            accentColor: accentColor,
            isDark: isDark,
          ),
          const Divider(height: 1, indent: 56),
          _buildSettingsTile(
            context,
            icon: Icons.description_outlined,
            title: 'License',
            subtitle: 'Open source licenses',
            accentColor: accentColor,
            isDark: isDark,
            onTap: () => showLicensePage(
              context: context,
              applicationName: AppConstants.appName,
              applicationVersion: AppConstants.appVersion,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildDangerZone(BuildContext context, Color accentColor, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: _buildSettingsTile(
        context,
        icon: Icons.delete_forever_outlined,
        title: 'Clear All Data',
        subtitle: 'Delete all your walking history and profile',
        accentColor: Colors.red,
        isDark: isDark,
        onTap: () => _showClearDataDialog(context),
      ),
    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color accentColor,
    required bool isDark,
    Widget? trailing,
    bool isLoading = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: isLoading
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                      ),
                    )
                  : Icon(icon, color: accentColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            if (trailing != null) trailing,
            if (onTap != null && !isLoading)
              Icon(
                Icons.chevron_right,
                color: isDark ? Colors.white24 : Colors.black26,
              ),
          ],
        ),
      ),
    );
  }

  void _showThemeDialog(BuildContext context) {
    final currentTheme = ref.read(themeModeProvider);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Theme Mode'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildThemeOption(ThemeMode.system, 'System', currentTheme),
            _buildThemeOption(ThemeMode.light, 'Light', currentTheme),
            _buildThemeOption(ThemeMode.dark, 'Dark', currentTheme),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeOption(ThemeMode mode, String name, ThemeMode currentMode) {
    final isSelected = mode == currentMode;
    final accentColor = ref.watch(currentAccentColorProvider);

    return ListTile(
      title: Text(name),
      trailing: isSelected ? Icon(Icons.check, color: accentColor) : null,
      onTap: () {
        ref.read(themeModeProvider.notifier).state = mode;

        // Update profile
        final profile = ref.read(userProfileProvider).profile;
        if (profile != null) {
          String themeString;
          switch (mode) {
            case ThemeMode.system:
              themeString = 'system';
              break;
            case ThemeMode.light:
              themeString = 'light';
              break;
            case ThemeMode.dark:
              themeString = 'dark';
              break;
          }
          profile.themeMode = themeString;
          ref.read(userProfileProvider.notifier).updateProfile(profile);
        }

        Navigator.pop(context);
      },
    );
  }

  Future<void> _exportDatabase() async {
    // Ask the user for a filename before starting
    final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final nameController =
        TextEditingController(text: 'pathpulse_backup_$timestamp');

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Export Backup'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Choose a filename for your backup:'),
            const SizedBox(height: 12),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                suffixText: '.db',
                border: OutlineInputBorder(),
                hintText: 'pathpulse_backup',
              ),
              autofocus: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Export'),
          ),
        ],
      ),
    );

    nameController.dispose();
    if (confirmed != true) return;

    // Validate filename
    var fileName = nameController.text.trim();
    if (fileName.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Filename cannot be empty.')),
        );
      }
      return;
    }
    // Strip any user-typed extension then enforce .db
    if (fileName.toLowerCase().endsWith('.db')) {
      fileName = fileName.substring(0, fileName.length - 3);
    }
    if (fileName.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Filename cannot be empty.')),
        );
      }
      return;
    }

    setState(() => _isExporting = true);

    try {
      final dbService = ref.read(databaseServiceProvider);
      final directory = await getApplicationDocumentsDirectory();
      final backupPath = '${directory.path}/$fileName.db';

      await dbService.backupDatabase(backupPath);

      if (mounted) {
        final messenger = ScaffoldMessenger.of(context);
        messenger.showSnackBar(
          SnackBar(
            content: Text('Exported: $fileName.db'),
            duration: const Duration(seconds: 6),
            action: SnackBarAction(
              label: 'Share',
              onPressed: () => Share.shareXFiles(
                [XFile(backupPath)],
                text: 'PathPulse Database Backup',
              ),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Export failed: $e')),
        );
      }
    } finally {
      setState(() => _isExporting = false);
    }
  }

  Future<void> _importDatabase() async {
    setState(() => _isImporting = true);

    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['db'],
      );

      if (result == null || result.files.isEmpty) {
        setState(() => _isImporting = false);
        return;
      }

      final filePath = result.files.first.path;
      if (filePath == null) {
        setState(() => _isImporting = false);
        return;
      }

      // Validate extension before proceeding
      if (!filePath.toLowerCase().endsWith('.db')) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Invalid file. Only .db backup files can be imported.'),
            ),
          );
        }
        setState(() => _isImporting = false);
        return;
      }

      // Show confirmation dialog
      if (!mounted) {
        setState(() => _isImporting = false);
        return;
      }
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Import Database'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'This will replace ALL your current data with the backup file.',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Text(
                'File: ${filePath.split('/').last}',
                style: const TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 8),
              const Text('This cannot be undone. Continue?'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Replace & Import'),
            ),
          ],
        ),
      );

      if (confirmed != true) {
        setState(() => _isImporting = false);
        return;
      }

      final dbService = ref.read(databaseServiceProvider);
      await dbService.restoreDatabase(filePath);

      if (mounted) {
        await showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) => AlertDialog(
            title: const Text('Import Successful'),
            content: const Text(
              'Your data has been restored. Please restart the app to apply the changes.',
            ),
            actions: [
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('OK'),
              ),
            ],
          ),
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Restart the app to finish importing.')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Import failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isImporting = false);
    }
  }

  void _showClearDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text(
          'This will permanently delete all your walking sessions, GPS paths, profile, and settings. This action cannot be undone.\n\nAre you sure you want to continue?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final dbService = ref.read(databaseServiceProvider);
              await dbService.clearAllData();

              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('All data has been cleared. Please restart the app.')),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }
}
