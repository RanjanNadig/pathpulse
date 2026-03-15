import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../services/biometric_service.dart';
import '../../features/profile/providers/profile_provider.dart';
import '../../core/constants/app_constants.dart';

class BiometricLockScreen extends ConsumerStatefulWidget {
  final Widget child;
  const BiometricLockScreen({super.key, required this.child});

  @override
  ConsumerState<BiometricLockScreen> createState() => _BiometricLockScreenState();
}

class _BiometricLockScreenState extends ConsumerState<BiometricLockScreen>
    with WidgetsBindingObserver {
  bool _authenticated = false;
  bool _authenticating = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBindingObserver;
    WidgetsBinding.instance.addObserver(this);
    _tryAuthenticate();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Re-lock when app comes back from background
    if (state == AppLifecycleState.resumed && !_authenticated) {
      _tryAuthenticate();
    }
  }

  Future<void> _tryAuthenticate() async {
    if (_authenticating) return;
    setState(() {
      _authenticating = true;
      _failed = false;
    });
    final result = await BiometricService.authenticate();
    if (!mounted) return;
    setState(() {
      _authenticating = false;
      _authenticated = result;
      _failed = !result;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_authenticated) return widget.child;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accentColor = ref.watch(currentAccentColorProvider);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000000) : const Color(0xFFF5F5F5),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: accentColor, width: 2),
              ),
              child: Icon(
                Icons.fingerprint_rounded,
                size: 52,
                color: _failed ? Colors.red : accentColor,
              ),
            )
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .shimmer(duration: 2000.ms, color: accentColor.withValues(alpha: 0.3)),

            const SizedBox(height: 28),

            Text(
              AppConstants.appName,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: accentColor,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
            ),

            const SizedBox(height: 8),

            Text(
              _failed ? 'Authentication failed. Try again.' : 'Authenticate to continue',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: _failed
                        ? Colors.red
                        : (isDark ? Colors.white54 : Colors.black45),
                  ),
            ),

            const SizedBox(height: 40),

            if (_authenticating)
              SizedBox(
                width: 32,
                height: 32,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                ),
              )
            else
              FilledButton.icon(
                onPressed: _tryAuthenticate,
                icon: const Icon(Icons.fingerprint_rounded),
                label: Text(_failed ? 'Retry' : 'Authenticate'),
                style: FilledButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
