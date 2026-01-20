import 'package:flutter/material.dart';

/// App Colors - DARK GRAY THEME with TEAL/MINT accent (matching screenshot)
class AppColors {
  AppColors._();

  // Primary Accent - TEAL/MINT (from screenshot)
  static const Color primaryTeal = Color(0xFF00CEC9);
  static const Color primaryTealLight = Color(0xFF55EFC4);
  static const Color primaryTealDark = Color(0xFF00B894);

  // Secondary - CORAL/RED (for buttons like Edit Profile)
  static const Color accentRed = Color(0xFFE74C3C);
  static const Color accentRedLight = Color(0xFFFF6B6B);

  // Background - DARK GRAY (from screenshot)
  static const Color backgroundDark = Color(0xFF2D3436);
  static const Color backgroundDarker = Color(0xFF1E272E);
  static const Color surfaceDark = Color(0xFF3D4447);

  // Cards - WHITE with slight transparency
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color cardBackgroundDark = Color(0xFF3D4447);
  static const Color cardShadow = Color(0x1A000000);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB2BEC3);
  static const Color textDark = Color(0xFF2D3436);
  static const Color textLight = Color(0xFF636E72);

  // Status Colors
  static const Color successGreen = Color(0xFF00B894);
  static const Color favoriteRed = accentRed;
  static const Color ratingYellow = Color(0xFFFDCB6E);
  static const Color warningOrange = Color(0xFFE17055);

  // Border Colors
  static const Color borderLight = Color(0xFF636E72);
  static const Color borderMedium = Color(0xFF4A5568);

  // Input Colors
  static const Color inputBackground = Color(0xFFFFFFFF);
  static const Color inputBorder = Color(0xFFDFE6E9);

  // Navigation
  static const Color navBackground = Color(0xFF2D3436);
  static const Color navActive = primaryTeal;
  static const Color navInactive = Color(0xFF636E72);

  // Legacy aliases for compatibility
  static const Color primaryBlue = primaryTeal;
  static const Color primaryPurple = primaryTeal;
  static const Color backgroundWhite = backgroundDark;
  static const Color surfaceWhite = surfaceDark;
  static const Color surfaceGray = surfaceDark;
  static const Color surfaceLight = surfaceDark;
  static const Color buttonDisabled = Color(0xFF636E72);
  static const Color darkSurface = surfaceDark;
  static const Color mapBackground = Color(0xFF2D3436);
  static const Color backgroundLightBlue = Color(0xFF2D3436);
  static const Color backgroundGray = backgroundDark;
}
