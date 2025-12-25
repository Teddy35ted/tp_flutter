import 'package:flutter/material.dart';

class AppTheme {
  // Couleurs principales
  static const Color primaryCyan = Color(0xFF10BDE0);
  static const Color primaryGreen = Color(0xFF10E09B);

  // Variantes Cyan
  static const Color cyanLight = Color(0xFF5FD4ED);
  static const Color cyanDark = Color(0xFF0B8CA8);
  static const Color cyanExtraLight = Color(0xFFD0F2FA);

  // Variantes Green
  static const Color greenLight = Color(0xFF5FEDA3);
  static const Color greenDark = Color(0xFF0BA872);
  static const Color greenExtraLight = Color(0xFFD0FAE9);

  // Anciennes couleurs (pour compatibilité)
  static const Color primaryDeepBlue = Color(0xFF201192);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryCyan, primaryGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [cyanDark, greenDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient lightGradient = LinearGradient(
    colors: [cyanLight, greenLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryCyan,
        primary: primaryCyan,
        secondary: primaryGreen,
      ),
      appBarTheme: const AppBarTheme(centerTitle: true),
    );
  }
}
