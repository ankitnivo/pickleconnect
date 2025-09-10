import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: _lightColorScheme,
      textTheme: _lightTextTheme,
      fontFamily: 'Inter',
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: _appBarTheme,
      elevatedButtonTheme: _elevatedButtonTheme,
      outlinedButtonTheme: _outlinedButtonTheme,
      textButtonTheme: _textButtonTheme,
      inputDecorationTheme: _inputDecorationTheme,
      cardTheme: _cardTheme,
      chipTheme: _chipTheme,
      bottomNavigationBarTheme: _bottomNavigationBarTheme,
      navigationBarTheme: _navigationBarTheme,
      floatingActionButtonTheme: _floatingActionButtonTheme,
      dividerTheme: _dividerTheme,
      snackBarTheme: _snackBarTheme,
      dialogTheme: _dialogTheme,
      bottomSheetTheme: _bottomSheetTheme,
    );
  }
  
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: _darkColorScheme,
      textTheme: _darkTextTheme,
      fontFamily: 'Inter',
      scaffoldBackgroundColor: AppColors.backgroundDark,
      appBarTheme: _appBarThemeDark,
      elevatedButtonTheme: _elevatedButtonThemeDark,
      outlinedButtonTheme: _outlinedButtonThemeDark,
      textButtonTheme: _textButtonThemeDark,
      inputDecorationTheme: _inputDecorationThemeDark,
      cardTheme: _cardThemeDark,
      chipTheme: _chipThemeDark,
      bottomNavigationBarTheme: _bottomNavigationBarThemeDark,
      navigationBarTheme: _navigationBarThemeDark,
      floatingActionButtonTheme: _floatingActionButtonThemeDark,
      dividerTheme: _dividerThemeDark,
      snackBarTheme: _snackBarThemeDark,
      dialogTheme: _dialogThemeDark,
      bottomSheetTheme: _bottomSheetThemeDark,
    );
  }

  // Light Theme Text Theme
  static TextTheme get _lightTextTheme => AppTextStyles.textTheme.copyWith(
    displayLarge: AppTextStyles.displayLarge.copyWith(color: AppColors.onBackground),
    displayMedium: AppTextStyles.displayMedium.copyWith(color: AppColors.onBackground),
    displaySmall: AppTextStyles.displaySmall.copyWith(color: AppColors.onBackground),
    headlineLarge: AppTextStyles.headlineLarge.copyWith(color: AppColors.onBackground),
    headlineMedium: AppTextStyles.headlineMedium.copyWith(color: AppColors.onBackground),
    headlineSmall: AppTextStyles.headlineSmall.copyWith(color: AppColors.onBackground),
    titleLarge: AppTextStyles.titleLarge.copyWith(color: AppColors.onSurface),
    titleMedium: AppTextStyles.titleMedium.copyWith(color: AppColors.onSurface),
    titleSmall: AppTextStyles.titleSmall.copyWith(color: AppColors.onSurface),
    bodyLarge: AppTextStyles.bodyLarge.copyWith(color: AppColors.onSurface),
    bodyMedium: AppTextStyles.bodyMedium.copyWith(color: AppColors.onSurface),
    bodySmall: AppTextStyles.bodySmall.copyWith(color: AppColors.onSurfaceVariant),
    labelLarge: AppTextStyles.labelLarge.copyWith(color: AppColors.onSurface),
    labelMedium: AppTextStyles.labelMedium.copyWith(color: AppColors.onSurfaceVariant),
    labelSmall: AppTextStyles.labelSmall.copyWith(color: AppColors.onSurfaceVariant),
  );

  // Dark Theme Text Theme - WITH WHITE TEXT
  static TextTheme get _darkTextTheme => AppTextStyles.textTheme.copyWith(
    displayLarge: AppTextStyles.displayLarge.copyWith(color: AppColors.onBackgroundDark),
    displayMedium: AppTextStyles.displayMedium.copyWith(color: AppColors.onBackgroundDark),
    displaySmall: AppTextStyles.displaySmall.copyWith(color: AppColors.onBackgroundDark),
    headlineLarge: AppTextStyles.headlineLarge.copyWith(color: AppColors.onBackgroundDark),
    headlineMedium: AppTextStyles.headlineMedium.copyWith(color: AppColors.onBackgroundDark),
    headlineSmall: AppTextStyles.headlineSmall.copyWith(color: AppColors.onBackgroundDark),
    titleLarge: AppTextStyles.titleLarge.copyWith(color: AppColors.onSurfaceDark),
    titleMedium: AppTextStyles.titleMedium.copyWith(color: AppColors.onSurfaceDark),
    titleSmall: AppTextStyles.titleSmall.copyWith(color: AppColors.onSurfaceDark),
    bodyLarge: AppTextStyles.bodyLarge.copyWith(color: AppColors.onSurfaceDark),
    bodyMedium: AppTextStyles.bodyMedium.copyWith(color: AppColors.onSurfaceDark),
    bodySmall: AppTextStyles.bodySmall.copyWith(color: AppColors.onSurfaceVariantDark),
    labelLarge: AppTextStyles.labelLarge.copyWith(color: AppColors.onSurfaceDark),
    labelMedium: AppTextStyles.labelMedium.copyWith(color: AppColors.onSurfaceVariantDark),
    labelSmall: AppTextStyles.labelSmall.copyWith(color: AppColors.onSurfaceVariantDark),
  );

  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    secondary: AppColors.secondary,
    onSecondary: AppColors.onSecondary,
    tertiary: AppColors.tertiary,
    onTertiary: AppColors.onTertiary,
    error: AppColors.error,
    onError: AppColors.onError,
    surface: AppColors.surface,
    onSurface: AppColors.onSurface,
    background: AppColors.background,
    onBackground: AppColors.onBackground,
    outline: AppColors.outline,
    outlineVariant: AppColors.outlineVariant,
    shadow: AppColors.shadow,
    scrim: AppColors.scrim,
    inverseSurface: AppColors.inverseSurface,
    onInverseSurface: AppColors.onInverseSurface,
    inversePrimary: AppColors.inversePrimary,
    primaryContainer: AppColors.primaryContainer,
    onPrimaryContainer: AppColors.onPrimaryContainer,
    secondaryContainer: AppColors.secondaryContainer,
    onSecondaryContainer: AppColors.onSecondaryContainer,
    tertiaryContainer: AppColors.tertiaryContainer,
    onTertiaryContainer: AppColors.onTertiaryContainer,
    errorContainer: AppColors.errorContainer,
    onErrorContainer: AppColors.onErrorContainer,
    surfaceVariant: AppColors.surfaceVariant,
    onSurfaceVariant: AppColors.onSurfaceVariant,
  );

  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.primaryDark,
    onPrimary: AppColors.onPrimaryDark,
    secondary: AppColors.secondaryDark,
    onSecondary: AppColors.onSecondaryDark,
    tertiary: AppColors.tertiaryDark,
    onTertiary: AppColors.onTertiaryDark,
    error: AppColors.errorDark,
    onError: AppColors.onErrorDark,
    surface: AppColors.surfaceDark,
    onSurface: AppColors.onSurfaceDark,
    background: AppColors.backgroundDark,
    onBackground: AppColors.onBackgroundDark,
    outline: AppColors.outlineDark,
    outlineVariant: AppColors.outlineVariantDark,
    shadow: AppColors.shadowDark,
    scrim: AppColors.scrimDark,
    inverseSurface: AppColors.inverseSurfaceDark,
    onInverseSurface: AppColors.onInverseSurfaceDark,
    inversePrimary: AppColors.inversePrimaryDark,
    primaryContainer: AppColors.primaryContainerDark,
    onPrimaryContainer: AppColors.onPrimaryContainerDark,
    secondaryContainer: AppColors.secondaryContainerDark,
    onSecondaryContainer: AppColors.onSecondaryContainerDark,
    tertiaryContainer: AppColors.tertiaryContainerDark,
    onTertiaryContainer: AppColors.onTertiaryContainerDark,
    errorContainer: AppColors.errorContainerDark,
    onErrorContainer: AppColors.onErrorContainerDark,
    surfaceVariant: AppColors.surfaceVariantDark,
    onSurfaceVariant: AppColors.onSurfaceVariantDark,
  );

  static AppBarTheme get _appBarTheme => AppBarTheme(
    elevation: 0,
    scrolledUnderElevation: 1,
    backgroundColor: AppColors.surface,
    foregroundColor: AppColors.onSurface,
    titleTextStyle: AppTextStyles.titleLarge.copyWith(
      color: AppColors.onSurface,
      fontWeight: FontWeight.w600,
    ),
    systemOverlayStyle: const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  static AppBarTheme get _appBarThemeDark => AppBarTheme(
    elevation: 0,
    scrolledUnderElevation: 1,
    backgroundColor: AppColors.surfaceDark,
    foregroundColor: AppColors.onSurfaceDark,
    titleTextStyle: AppTextStyles.titleLarge.copyWith(
      color: AppColors.onSurfaceDark,
      fontWeight: FontWeight.w600,
    ),
    systemOverlayStyle: const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );

  // Button Themes
  static ElevatedButtonThemeData get _elevatedButtonTheme => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.onPrimary,
      elevation: 2,
      shadowColor: AppColors.shadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: AppTextStyles.labelLarge.copyWith(
        fontWeight: FontWeight.w600,
      ),
      minimumSize: const Size(0, 48),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
  );

  static ElevatedButtonThemeData get _elevatedButtonThemeDark => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primaryDark,
      foregroundColor: AppColors.onPrimaryDark,
      elevation: 3,
      shadowColor: AppColors.shadowDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: AppTextStyles.labelLarge.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.onPrimaryDark,
      ),
      minimumSize: const Size(0, 48),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
  );

  static OutlinedButtonThemeData get _outlinedButtonTheme => OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.primary,
      side: const BorderSide(color: AppColors.outline, width: 1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: AppTextStyles.labelLarge.copyWith(
        fontWeight: FontWeight.w600,
      ),
      minimumSize: const Size(0, 48),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
  );

  static OutlinedButtonThemeData get _outlinedButtonThemeDark => OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.primaryDark,
      side: const BorderSide(color: AppColors.outlineDark, width: 1),
      backgroundColor: AppColors.surfaceVariantDark.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: AppTextStyles.labelLarge.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.primaryDark,
      ),
      minimumSize: const Size(0, 48),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
  );

  static TextButtonThemeData get _textButtonTheme => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: AppTextStyles.labelLarge.copyWith(
        fontWeight: FontWeight.w600,
      ),
      minimumSize: const Size(0, 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
  );

  static TextButtonThemeData get _textButtonThemeDark => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.primaryDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: AppTextStyles.labelLarge.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.primaryDark,
      ),
      minimumSize: const Size(0, 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
  );

  // Input Decoration Theme
  static InputDecorationTheme get _inputDecorationTheme => InputDecorationTheme(
    filled: true,
    fillColor: AppColors.surfaceVariant.withOpacity(0.3),
    hintStyle: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.onSurfaceVariant,
    ),
    labelStyle: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.onSurfaceVariant,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.outline),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.outline),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.primary, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.error, width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  );

  static InputDecorationTheme get _inputDecorationThemeDark => InputDecorationTheme(
    filled: true,
    fillColor: AppColors.surfaceVariantDark.withOpacity(0.6),
    hintStyle: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.onSurfaceVariantDark,
    ),
    labelStyle: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.onSurfaceVariantDark,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.outlineDark),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.outlineDark),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.primaryDark, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.errorDark),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.errorDark, width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  );

  // Card Theme
  static CardThemeData get _cardTheme => CardThemeData(
    color: AppColors.surface,
    shadowColor: AppColors.shadow,
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  );

  static CardThemeData get _cardThemeDark => CardThemeData(
    color: AppColors.surfaceDark,
    shadowColor: AppColors.shadowDark,
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(
        color: AppColors.outlineVariantDark.withOpacity(0.5),
        width: 0.5,
      ),
    ),
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  );

  static ChipThemeData get _chipTheme => ChipThemeData(
    backgroundColor: AppColors.surfaceVariant,
    selectedColor: AppColors.primaryContainer,
    labelStyle: AppTextStyles.labelMedium.copyWith(
      color: AppColors.onSurface,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
  );

  static ChipThemeData get _chipThemeDark => ChipThemeData(
    backgroundColor: AppColors.surfaceVariantDark,
    selectedColor: AppColors.primaryContainerDark,
    labelStyle: AppTextStyles.labelMedium.copyWith(
      color: AppColors.onSurfaceVariantDark,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
  );

  static BottomNavigationBarThemeData get _bottomNavigationBarTheme => BottomNavigationBarThemeData(
    backgroundColor: AppColors.surface,
    selectedItemColor: AppColors.primary,
    unselectedItemColor: AppColors.onSurfaceVariant,
    type: BottomNavigationBarType.fixed,
    elevation: 8,
    selectedLabelStyle: AppTextStyles.labelSmall.copyWith(
      fontWeight: FontWeight.w600,
    ),
    unselectedLabelStyle: AppTextStyles.labelSmall,
  );

  static BottomNavigationBarThemeData get _bottomNavigationBarThemeDark => BottomNavigationBarThemeData(
    backgroundColor: AppColors.surfaceDark,
    selectedItemColor: AppColors.primaryDark,
    unselectedItemColor: AppColors.onSurfaceVariantDark,
    type: BottomNavigationBarType.fixed,
    elevation: 8,
    selectedLabelStyle: AppTextStyles.labelSmall.copyWith(
      fontWeight: FontWeight.w600,
      color: AppColors.primaryDark,
    ),
    unselectedLabelStyle: AppTextStyles.labelSmall.copyWith(
      color: AppColors.onSurfaceVariantDark,
    ),
  );

  static NavigationBarThemeData get _navigationBarTheme => NavigationBarThemeData(
    backgroundColor: AppColors.surface,
    indicatorColor: AppColors.primaryContainer,
    labelTextStyle: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return AppTextStyles.labelSmall.copyWith(
          color: AppColors.onPrimaryContainer,
          fontWeight: FontWeight.w600,
        );
      }
      return AppTextStyles.labelSmall.copyWith(
        color: AppColors.onSurfaceVariant,
      );
    }),
    iconTheme: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return const IconThemeData(
          color: AppColors.onPrimaryContainer,
          size: 24,
        );
      }
      return const IconThemeData(
        color: AppColors.onSurfaceVariant,
        size: 24,
      );
    }),
  );

  static NavigationBarThemeData get _navigationBarThemeDark => NavigationBarThemeData(
    backgroundColor: AppColors.surfaceDark,
    indicatorColor: AppColors.primaryContainerDark,
    elevation: 4,
    labelTextStyle: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return AppTextStyles.labelSmall.copyWith(
          color: AppColors.onPrimaryContainerDark,
          fontWeight: FontWeight.w600,
        );
      }
      return AppTextStyles.labelSmall.copyWith(
        color: AppColors.onSurfaceVariantDark,
      );
    }),
    iconTheme: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return const IconThemeData(
          color: AppColors.onPrimaryContainerDark,
          size: 24,
        );
      }
      return const IconThemeData(
        color: AppColors.onSurfaceVariantDark,
        size: 24,
      );
    }),
  );

  static FloatingActionButtonThemeData get _floatingActionButtonTheme => FloatingActionButtonThemeData(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.onPrimary,
    elevation: 6,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  );

  static FloatingActionButtonThemeData get _floatingActionButtonThemeDark => FloatingActionButtonThemeData(
    backgroundColor: AppColors.primaryDark,
    foregroundColor: AppColors.onPrimaryDark,
    elevation: 8,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  );

  static DividerThemeData get _dividerTheme => const DividerThemeData(
    color: AppColors.outlineVariant,
    thickness: 1,
    space: 1,
  );

  static DividerThemeData get _dividerThemeDark => const DividerThemeData(
    color: AppColors.outlineVariantDark,
    thickness: 1,
    space: 1,
  );

  static SnackBarThemeData get _snackBarTheme => SnackBarThemeData(
    backgroundColor: AppColors.inverseSurface,
    contentTextStyle: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.onInverseSurface,
    ),
    actionTextColor: AppColors.inversePrimary,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    behavior: SnackBarBehavior.floating,
    elevation: 6,
  );

  static SnackBarThemeData get _snackBarThemeDark => SnackBarThemeData(
    backgroundColor: AppColors.surfaceVariantDark,
    contentTextStyle: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.onSurfaceDark,
    ),
    actionTextColor: AppColors.primaryDark,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    behavior: SnackBarBehavior.floating,
    elevation: 8,
  );

  static DialogThemeData get _dialogTheme => DialogThemeData(
    backgroundColor: AppColors.surface,
    elevation: 24,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
    titleTextStyle: AppTextStyles.titleLarge.copyWith(
      color: AppColors.onSurface,
      fontWeight: FontWeight.w600,
    ),
    contentTextStyle: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.onSurfaceVariant,
    ),
  );

  static DialogThemeData get _dialogThemeDark => DialogThemeData(
    backgroundColor: AppColors.surfaceDark,
    elevation: 24,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: BorderSide(
        color: AppColors.outlineVariantDark.withOpacity(0.5),
        width: 1,
      ),
    ),
    titleTextStyle: AppTextStyles.titleLarge.copyWith(
      color: AppColors.onSurfaceDark,
      fontWeight: FontWeight.w600,
    ),
    contentTextStyle: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.onSurfaceVariantDark,
    ),
  );

  static BottomSheetThemeData get _bottomSheetTheme => BottomSheetThemeData(
    backgroundColor: AppColors.surface,
    elevation: 8,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(20),
      ),
    ),
    clipBehavior: Clip.antiAliasWithSaveLayer,
  );

  static BottomSheetThemeData get _bottomSheetThemeDark => BottomSheetThemeData(
    backgroundColor: AppColors.surfaceDark,
    elevation: 16,
    shape: RoundedRectangleBorder(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(20),
      ),
      side: BorderSide(
        color: AppColors.outlineVariantDark.withOpacity(0.5),
        width: 1,
      ),
    ),
    clipBehavior: Clip.antiAliasWithSaveLayer,
  );
}