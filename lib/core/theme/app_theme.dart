import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mini_buket/core/utils/platform_utils.dart';

class AppTheme {
  // Colors
  static const Color primaryPink = Color(0xFFF48FB1);
  static const Color primaryPinkDark = Color(0xFFE91E63);
  static const Color backgroundPink = Color(0xFFFCE4EC);
  static const Color accentPink = Color(0xFFFF4081);
  static const Color textPrimaryPink = Color(0xFFAD1457);
  static const Color textSecondaryPink = Color(0xFFC2185B);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: primaryPink,
      scaffoldBackgroundColor: backgroundPink,
      colorScheme: ColorScheme.light(
        primary: primaryPink,
        secondary: accentPink,
        surface: Colors.white,
        surfaceContainerHighest: Colors.pink[100]!,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: textPrimaryPink,
      ),
      
      // AppBar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryPink,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.dark,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shadowColor: primaryPink.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryPink,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryPinkDark,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryPink.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryPink.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryPink, width: 2),
        ),
        hintStyle: TextStyle(color: textPrimaryPink.withOpacity(0.5)),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: primaryPinkDark,
        unselectedItemColor: Colors.pink,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
      ),

      // Checkbox Theme
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return primaryPink;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),

      // Icon Theme
      iconTheme: const IconThemeData(
        color: primaryPink,
      ),

      // Text Theme
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: textPrimaryPink,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: textPrimaryPink,
        ),
        headlineSmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: textPrimaryPink,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: textPrimaryPink,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: textSecondaryPink,
        ),
      ),

      // Platform-specific configurations
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          TargetPlatform.android: PlatformUtils.pageTransition,
          TargetPlatform.iOS: PlatformUtils.pageTransition,
        },
      ),
    );
  }
}