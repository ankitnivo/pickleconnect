import 'package:flutter/material.dart';

class AppTextStyles {
  // Display Text Styles - Remove hardcoded colors
  static const TextStyle displayLarge = TextStyle(
    fontFamily: 'Inter',
    fontSize: 57,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
    height: 1.12,
    // Remove color - let theme handle it
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: 'Inter',
    fontSize: 45,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.16,
    // Remove color - let theme handle it
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: 'Inter',
    fontSize: 36,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.22,
    // Remove color - let theme handle it
  );

  // Headline Text Styles
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: 'Inter',
    fontSize: 32,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.25,
    // Remove color - let theme handle it
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: 'Inter',
    fontSize: 28,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.29,
    // Remove color - let theme handle it
  );

  static const TextStyle headlineSmall = TextStyle(
    fontFamily: 'Inter',
    fontSize: 24,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.33,
    // Remove color - let theme handle it
  );

  // Title Text Styles
  static const TextStyle titleLarge = TextStyle(
    fontFamily: 'Inter',
    fontSize: 22,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.27,
    // Remove color - let theme handle it
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: 'Inter',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
    height: 1.5,
    // Remove color - let theme handle it
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    height: 1.43,
    // Remove color - let theme handle it
  );

  // Label Text Styles
  static const TextStyle labelLarge = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    height: 1.43,
    // Remove color - let theme handle it
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: 'Inter',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.33,
    // Remove color - let theme handle it
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: 'Inter',
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.45,
    // Remove color - let theme handle it
  );

  // Body Text Styles
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: 'Inter',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
    height: 1.5,
    // Remove color - let theme handle it
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    height: 1.43,
    // Remove color - let theme handle it
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: 'Inter',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    height: 1.33,
    // Remove color - let theme handle it
  );

  // Complete TextTheme for Material Theme
  static const TextTheme textTheme = TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    displaySmall: displaySmall,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
  );

  // Helper method to get theme-aware text styles
  static TextStyle getDisplayLarge(BuildContext context) => 
      Theme.of(context).textTheme.displayLarge ?? displayLarge;

  static TextStyle getDisplayMedium(BuildContext context) => 
      Theme.of(context).textTheme.displayMedium ?? displayMedium;

  static TextStyle getDisplaySmall(BuildContext context) => 
      Theme.of(context).textTheme.displaySmall ?? displaySmall;

  static TextStyle getHeadlineLarge(BuildContext context) => 
      Theme.of(context).textTheme.headlineLarge ?? headlineLarge;

  static TextStyle getHeadlineMedium(BuildContext context) => 
      Theme.of(context).textTheme.headlineMedium ?? headlineMedium;

  static TextStyle getHeadlineSmall(BuildContext context) => 
      Theme.of(context).textTheme.headlineSmall ?? headlineSmall;

  static TextStyle getTitleLarge(BuildContext context) => 
      Theme.of(context).textTheme.titleLarge ?? titleLarge;

  static TextStyle getTitleMedium(BuildContext context) => 
      Theme.of(context).textTheme.titleMedium ?? titleMedium;

  static TextStyle getTitleSmall(BuildContext context) => 
      Theme.of(context).textTheme.titleSmall ?? titleSmall;

  static TextStyle getLabelLarge(BuildContext context) => 
      Theme.of(context).textTheme.labelLarge ?? labelLarge;

  static TextStyle getLabelMedium(BuildContext context) => 
      Theme.of(context).textTheme.labelMedium ?? labelMedium;

  static TextStyle getLabelSmall(BuildContext context) => 
      Theme.of(context).textTheme.labelSmall ?? labelSmall;

  static TextStyle getBodyLarge(BuildContext context) => 
      Theme.of(context).textTheme.bodyLarge ?? bodyLarge;

  static TextStyle getBodyMedium(BuildContext context) => 
      Theme.of(context).textTheme.bodyMedium ?? bodyMedium;

  static TextStyle getBodySmall(BuildContext context) => 
      Theme.of(context).textTheme.bodySmall ?? bodySmall;

  // Custom Text Styles - Now theme-aware
  static TextStyle ratingText(BuildContext context) => TextStyle(
    fontFamily: 'Inter',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    color: Theme.of(context).colorScheme.primary,
  );

  static TextStyle scoreText(BuildContext context) => TextStyle(
    fontFamily: 'Inter',
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: Theme.of(context).colorScheme.onBackground,
  );

  static TextStyle cardTitle(BuildContext context) => TextStyle(
    fontFamily: 'Inter',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.5,
    color: Theme.of(context).colorScheme.onSurface,
  );

  static TextStyle cardSubtitle(BuildContext context) => TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    height: 1.43,
    color: Theme.of(context).colorScheme.onSurfaceVariant,
  );

  static TextStyle buttonText(BuildContext context) => TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.43,
    color: Theme.of(context).colorScheme.onPrimary,
  );

  static TextStyle chipText(BuildContext context) => TextStyle(
    fontFamily: 'Inter',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.33,
    color: Theme.of(context).colorScheme.onSurface,
  );

  static TextStyle captionText(BuildContext context) => TextStyle(
    fontFamily: 'Inter',
    fontSize: 11,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
    height: 1.45,
    color: Theme.of(context).colorScheme.onSurfaceVariant,
  );

  static TextStyle errorText(BuildContext context) => TextStyle(
    fontFamily: 'Inter',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    height: 1.33,
    color: Theme.of(context).colorScheme.error,
  );

  static TextStyle linkText(BuildContext context) => TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    height: 1.43,
    color: Theme.of(context).colorScheme.primary,
    decoration: TextDecoration.underline,
  );
}