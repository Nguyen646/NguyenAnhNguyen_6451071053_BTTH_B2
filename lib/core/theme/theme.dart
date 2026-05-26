import 'package:flutter/material.dart';

class JobspotTheme {
  // Colors
  static const Color primaryDark = Color(0xFF0D0140);
  static const Color primaryAccent = Color(0xFFFCA34D);
  static const Color accentLight = Color(0xFFFFF1E6);
  static const Color buttonLightBg = Color(0xFFE6E1FF);
  static const Color buttonLightText = Color(0xFF524B6E);
  static const Color textDark = Color(0xFF150B3D);
  static const Color textGrey = Color(0xFF524B6E);
  static const Color textLight = Color(0xFF7C82A1);
  static const Color bgLight = Color(0xFFF9F9F9);
  static const Color borderLight = Color(0xFFE6E6E6);

  // Box Shadows
  static List<BoxShadow> get premiumShadow => [
        BoxShadow(
          color: primaryDark.withOpacity(0.06),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ];

  static List<BoxShadow> get buttonShadow => [
        BoxShadow(
          color: primaryDark.withOpacity(0.12),
          blurRadius: 15,
          offset: const Offset(0, 6),
        ),
      ];

  // ThemeData
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: bgLight,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryDark,
        primary: primaryDark,
        secondary: primaryAccent,
        surface: bgLight,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: textDark,
          height: 1.25,
        ),
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: textDark,
          height: 1.3,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: textDark,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: textGrey,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: textLight,
          height: 1.5,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: textDark,
        ),
      ),
    );
  }
}
