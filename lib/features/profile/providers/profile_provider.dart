import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import '../../../models/user_profile.dart';
import '../../../database/isar_provider.dart';
import '../../../core/theme/app_theme.dart';

// User profile state
class ProfileState {
  final UserProfile? profile;
  final bool isLoading;
  final String? error;

  ProfileState({
    this.profile,
    this.isLoading = false,
    this.error,
  });

  ProfileState copyWith({
    UserProfile? profile,
    bool? isLoading,
    String? error,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// User profile provider
final userProfileProvider = StateNotifierProvider<UserProfileNotifier, ProfileState>((ref) {
  final isar = ref.watch(isarProvider);
  return UserProfileNotifier(isar, ref);
});

class UserProfileNotifier extends StateNotifier<ProfileState> {
  final Isar _isar;
  final Ref _ref;

  UserProfileNotifier(this._isar, this._ref) : super(ProfileState(isLoading: true)) {
    loadProfile();
  }

  Future<void> loadProfile() async {
    state = state.copyWith(isLoading: true);

    try {
      final profile = await _isar.userProfiles.get(0);
      state = ProfileState(profile: profile, isLoading: false);

      // Restore saved theme preference on cold launch
      if (profile != null) {
        _ref.read(themeModeProvider.notifier).state =
            _parseThemeMode(profile.themeMode);
      }
    } catch (e) {
      state = ProfileState(error: e.toString(), isLoading: false);
    }
  }

  static ThemeMode _parseThemeMode(String? mode) {
    switch (mode) {
      case 'dark':   return ThemeMode.dark;
      case 'light':  return ThemeMode.light;
      default:       return ThemeMode.system;
    }
  }

  Future<void> createProfile(UserProfile profile) async {
    profile.id = 0;
    profile.onboardingCompleted = true;

    await _isar.writeTxn(() async {
      await _isar.userProfiles.put(profile);
    });

    state = state.copyWith(profile: profile);
  }

  Future<void> updateProfile(UserProfile profile) async {
    await _isar.writeTxn(() async {
      await _isar.userProfiles.put(profile);
    });

    state = state.copyWith(profile: profile);
  }

  Future<void> updateAccentColor(String colorName) async {
    final profile = state.profile;
    if (profile == null) return;

    profile.accentColor = colorName;
    await updateProfile(profile);
  }

  Future<void> updateThemeMode(String themeMode) async {
    final profile = state.profile;
    if (profile == null) return;

    profile.themeMode = themeMode;
    await updateProfile(profile);
  }

  bool get isOnboardingComplete => state.profile?.onboardingCompleted ?? false;
}

// Accent color state provider
final currentAccentColorProvider = Provider<Color>((ref) {
  final profileState = ref.watch(userProfileProvider);
  final colorName = profileState.profile?.accentColor ?? 'neonGreen';
  return AccentColors.fromString(colorName);
});
