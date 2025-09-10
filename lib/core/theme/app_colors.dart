import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Pickleball themed (Teal/Blue)
  static const Color primary = Colors.black;
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFD4E7FF);
  static const Color onPrimaryContainer = Color(0xFF001B3D);

  // Secondary Colors - Orange/Coral accents
  static const Color secondary = Color(0xFFE67E22);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFFFDCC5);
  static const Color onSecondaryContainer = Color(0xFF2A1800);

  // Tertiary Colors - Green accents for success states
  static const Color tertiary = Color(0xFF27AE60);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFD7F8D7);
  static const Color onTertiaryContainer = Color(0xFF002200);

  // Error Colors
  static const Color error = Color(0xFFE74C3C);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDADA);
  static const Color onErrorContainer = Color(0xFF410002);

  // Neutral Colors - Light Theme
  static const Color background = Color(0xFFFFFBFE);
  static const Color onBackground = Color(0xFF1A1C1E);
  static const Color surface = Color(0xFFFFFBFE);
  static const Color onSurface = Color(0xFF1A1C1E);
  static const Color surfaceVariant = Color(0xFFE1E2EC);
  static const Color onSurfaceVariant = Color(0xFF44474E);
  static const Color outline = Color(0xFF74777F);
  static const Color outlineVariant = Color(0xFFC5C6D0);
  static const Color shadow = Color(0xFF000000);
  static const Color scrim = Color(0xFF000000);
  static const Color inverseSurface = Color(0xFF2F3033);
  static const Color onInverseSurface = Color(0xFFF0F0F7);
  static const Color inversePrimary = Color(0xFFA8C8FF);

  // IMPROVED Dark Theme Colors - Better contrast and readability
  static const Color primaryDark = Color(0xFF6BB6FF);           // Brighter blue
  static const Color onPrimaryDark = Color(0xFF001F33);         // Dark blue
  static const Color primaryContainerDark = Color(0xFF1565C0);  // Medium blue
  static const Color onPrimaryContainerDark = Color(0xFFE3F2FD);

  static const Color secondaryDark = Color(0xFFFF9F40);         // Brighter orange
  static const Color onSecondaryDark = Color(0xFF2E1600);       // Dark brown
  static const Color secondaryContainerDark = Color(0xFFE65100); // Medium orange
  static const Color onSecondaryContainerDark = Color(0xFFFFF3E0);

  static const Color tertiaryDark = Color(0xFF4DD0E1);          // Bright teal-green
  static const Color onTertiaryDark = Color(0xFF002022);        // Dark teal
  static const Color tertiaryContainerDark = Color(0xFF00838F); // Medium teal
  static const Color onTertiaryContainerDark = Color(0xFFE0F2F1);

  static const Color errorDark = Color(0xFFFF6B6B);             // Softer red
  static const Color onErrorDark = Color(0xFF2C0909);           // Dark red
  static const Color errorContainerDark = Color(0xFFD32F2F);    // Medium red
  static const Color onErrorContainerDark = Color(0xFFFFEBEE);

  // Improved Dark Theme Surfaces - Lighter for better readability
  static const Color backgroundDark = Color(0xFF1A1D21);        // Lighter dark background
  static const Color onBackgroundDark = Color(0xFFE8E8E8);      // Light text
  static const Color surfaceDark = Color(0xFF212529);           // Lighter surface
  static const Color onSurfaceDark = Color(0xFFE8E8E8);         // Light text
  static const Color surfaceVariantDark = Color(0xFF343A40);    // Medium surface
  static const Color onSurfaceVariantDark = Color(0xFFBDC3C7);  // Medium light text
  static const Color outlineDark = Color(0xFF6C757D);           // Lighter outline
  static const Color outlineVariantDark = Color(0xFF495057);    // Medium outline
  static const Color shadowDark = Color(0xFF000000);
  static const Color scrimDark = Color(0xFF000000);
  static const Color inverseSurfaceDark = Color(0xFFF8F9FA);
  static const Color onInverseSurfaceDark = Color(0xFF212529);
  static const Color inversePrimaryDark = Color(0xFF2080F0);

  // Custom Colors for Pickleball App
  static const Color courtGreen = Color(0xFF1B5E20);
  static const Color courtBlue = Color(0xFF0D47A1);
  static const Color ratingGold = Color(0xFFFFB300);
  static const Color winGreen = Color(0xFF2E7D32);
  static const Color lossRed = Color(0xFFD32F2F);
  static const Color neutralGray = Color(0xFF757575);

  // Rating Colors
  static const Color beginner = Color(0xFF4CAF50); // Green
  static const Color intermediate = Color(0xFFFF9800); // Orange
  static const Color advanced = Color(0xFFF44336); // Red
  static const Color expert = Color(0xFF9C27B0); // Purple
  static const Color pro = Color(0xFF673AB7); // Deep Purple

  // Status Colors
  static const Color confirmed = Color(0xFF4CAF50);
  static const Color pending = Color(0xFFFF9800);
  static const Color disputed = Color(0xFFF44336);
  static const Color cancelled = Color(0xFF757575);

  // Social Colors
  static const Color online = Color(0xFF4CAF50);
  static const Color away = Color(0xFFFF9800);
  static const Color busy = Color(0xFFF44336);
  static const Color offline = Color(0xFF757575);

  // Dark Theme Enhanced Status Colors (brighter for dark mode)
  static const Color confirmedDark = Color(0xFF66BB6A);
  static const Color pendingDark = Color(0xFFFFB74D);
  static const Color disputedDark = Color(0xFFEF5350);
  static const Color cancelledDark = Color(0xFF9E9E9E);

  // Dark Theme Enhanced Social Colors
  static const Color onlineDark = Color(0xFF66BB6A);
  static const Color awayDark = Color(0xFFFFB74D);
  static const Color busyDark = Color(0xFFEF5350);
  static const Color offlineDark = Color(0xFF9E9E9E);
}