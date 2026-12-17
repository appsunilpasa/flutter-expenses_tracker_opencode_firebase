import 'package:flutter/material.dart';

/// Application-wide colors used by the light and dark themes.
///
/// The brand palette is defined in AGENTS.md (section 10). Do not hard-code
/// hex values in feature UI; use these tokens instead.
class AppColors {
  const AppColors._();

  // Brand palette — keep in sync with AGENTS.md.
  static const Color aqua50 = Color(0xFFC9FDF2);
  static const Color aqua100 = Color(0xFFB3EBF2);
  static const Color aqua200 = Color(0xFFB6F2D1);
  static const Color aqua300 = Color(0xFF85D1DB);

  /// Dark ink for readable text/icons on the light aqua colors.
  static const Color onAqua = Color(0xFF12383E);

  // Semantic roles mapped to the brand palette.
  static const Color primary = aqua300;
  static const Color primaryLight = aqua100;
  static const Color secondary = aqua200;
  static const Color surfaceTint = aqua50;
  static const Color error = Color(0xFFDC2626);

  // Light theme surfaces and text.
  static const Color lightBackground = aqua50;
  static const Color lightSurface = Colors.white;
  static const Color lightText = Color(0xFF12262A);
  static const Color lightSecondaryText = Color(0xFF4F686D);
  static const Color lightBorder = Color(0xFFB8E3E1);

  // Dark theme surfaces and text reuse the palette as accents.
  static const Color darkBackground = Color(0xFF0F1518);
  static const Color darkSurface = Color(0xFF182329);
  static const Color darkText = Color(0xFFF1FBFA);
  static const Color darkSecondaryText = Color(0xFFA6C3C4);
  static const Color darkBorder = Color(0xFF2C4446);
}
