import 'package:flutter/material.dart';

import 'package:app09/common/constants/app_colors.dart';

/// Shared light and dark themes for the whole application.
class AppTheme {
  const AppTheme._();

  static ThemeData get light => _buildTheme(
        brightness: Brightness.light,
        background: AppColors.lightBackground,
        surface: AppColors.lightSurface,
        text: AppColors.lightText,
        secondaryText: AppColors.lightSecondaryText,
        border: AppColors.lightBorder,
      );

  static ThemeData get dark => _buildTheme(
        brightness: Brightness.dark,
        background: AppColors.darkBackground,
        surface: AppColors.darkSurface,
        text: AppColors.darkText,
        secondaryText: AppColors.darkSecondaryText,
        border: AppColors.darkBorder,
      );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color text,
    required Color secondaryText,
    required Color border,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.aqua300,
      brightness: brightness,
      primary: brightness == Brightness.dark
          ? AppColors.aqua100
          : AppColors.aqua300,
      onPrimary: AppColors.onAqua,
      primaryContainer: brightness == Brightness.dark
          ? AppColors.aqua300
          : AppColors.aqua100,
      onPrimaryContainer: AppColors.onAqua,
      secondary: AppColors.aqua200,
      onSecondary: AppColors.onAqua,
      secondaryContainer: AppColors.aqua50,
      onSecondaryContainer: AppColors.onAqua,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: TextTheme(
        displayLarge: TextStyle(
          color: text,
          fontSize: 30,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        bodyLarge: TextStyle(color: text, fontSize: 16),
        bodyMedium: TextStyle(color: text, fontSize: 14),
        bodySmall: TextStyle(color: secondaryText, fontSize: 13),
        labelLarge: TextStyle(
          color: text,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: TextStyle(color: secondaryText, fontSize: 14),
        prefixIconColor: secondaryText,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: _border(border),
        enabledBorder: _border(border),
        focusedBorder: _border(colorScheme.primary, width: 2),
        errorBorder: _border(AppColors.error),
        focusedErrorBorder: _border(AppColors.error, width: 2),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          // Light aqua links need dark ink to stay readable on aqua surfaces.
          foregroundColor: AppColors.onAqua,
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }

  static OutlineInputBorder _border(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
