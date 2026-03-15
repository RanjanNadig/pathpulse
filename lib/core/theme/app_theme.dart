import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Accent colors
class AccentColors {
  static const Color neonGreen = Color(0xFF00FF88);
  static const Color neonRed = Color(0xFFFF3366);
  static const Color neonYellow = Color(0xFFFFFF00);

  static Color fromString(String name) {
    switch (name) {
      case 'neonGreen':
        return neonGreen;
      case 'neonRed':
        return neonRed;
      case 'neonYellow':
        return neonYellow;
      default:
        return neonGreen;
    }
  }
}

// Theme mode provider
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

// Accent color provider
final accentColorProvider = StateProvider<Color>((ref) => AccentColors.neonGreen);

class AppTheme {
  // Light theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      colorScheme: ColorScheme.light(
        primary: AccentColors.neonGreen,
        secondary: AccentColors.neonGreen,
        surface: Colors.white,
        onSurface: Colors.black87,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        centerTitle: true,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AccentColors.neonGreen,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      textTheme: _buildTextTheme(Colors.black87),
    );
  }

  // Dark theme with AMOLED black
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF000000), // True AMOLED black
      colorScheme: ColorScheme.dark(
        primary: AccentColors.neonGreen,
        secondary: AccentColors.neonGreen,
        surface: const Color(0xFF1A1A1A),
        onSurface: Colors.white,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF1A1A1A),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF000000),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AccentColors.neonGreen,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      textTheme: _buildTextTheme(Colors.white),
    );
  }

  static TextTheme _buildTextTheme(Color textColor) {
    const String fontFamily = 'Datatype';
    const List<FontVariation> variations = [FontVariation('wdth', 100.0)];

    return TextTheme(
      displayLarge: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 57, fontWeight: FontWeight.w700, color: textColor),
      displayMedium: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 45, fontWeight: FontWeight.w700, color: textColor),
      displaySmall: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 36, fontWeight: FontWeight.w700, color: textColor),
      headlineLarge: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 32, fontWeight: FontWeight.w700, color: textColor),
      headlineMedium: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 28, fontWeight: FontWeight.w500, color: textColor),
      headlineSmall: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 24, fontWeight: FontWeight.w500, color: textColor),
      titleLarge: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 22, fontWeight: FontWeight.w500, color: textColor),
      titleMedium: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 16, fontWeight: FontWeight.w500, color: textColor),
      titleSmall: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 14, fontWeight: FontWeight.w500, color: textColor),
      bodyLarge: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 16, fontWeight: FontWeight.w400, color: textColor),
      bodyMedium: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 14, fontWeight: FontWeight.w400, color: textColor),
      bodySmall: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 12, fontWeight: FontWeight.w400, color: textColor.withValues(alpha: 0.7)),
      labelLarge: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 14, fontWeight: FontWeight.w500, color: textColor),
      labelMedium: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 12, fontWeight: FontWeight.w500, color: textColor),
      labelSmall: TextStyle(fontFamily: fontFamily, fontVariations: variations, fontSize: 11, fontWeight: FontWeight.w500, color: textColor.withValues(alpha: 0.7)),
    );
  }

  // Get themed accent color
  static ThemeData withAccentColor(ThemeData baseTheme, Color accentColor) {
    return baseTheme.copyWith(
      colorScheme: baseTheme.colorScheme.copyWith(
        primary: accentColor,
        secondary: accentColor,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: accentColor,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}
