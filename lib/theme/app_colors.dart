import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF722F37); // Deep Burgundy
  static const Color primaryDark = Color(0xFF5A232A);
  static const Color primarySoft = Color(0xFF8A3F48);
  static const Color secondary = Color(0xFFC49A45); // Antique Gold
  static const Color secondarySoft = Color(0xFFD6B46A);
  static const Color secondaryPale = Color(0xFFE9D9AE);
  static const Color background = Color(0xFFF8F3E9); // Warm Cream
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceWarm = Color(0xFFF2EBDF);
  static const Color surfaceAlt = Color(0xFFFBF8F2);
  static const Color textPrimary = Color(0xFF252525); // Dark Charcoal
  static const Color textSecondary = Color(0xFF77716B); // Muted Brown
  static const Color textMuted = Color(0xFF5F5854);
  static const Color border = Color(0xFFE6DACA);
  static const Color borderLight = Color(0xFFEEE5D6);
  static const Color error = Color(0xFFB54A4A);
  static const Color success = Color(0xFF5E8A5A);

  static const LinearGradient heroOverlay = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x66000000),
      Color(0x33000000),
      Color(0xAA261A18),
    ],
  );

  static const LinearGradient burgundyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7D343D), Color(0xFF5A232A)],
  );
}
