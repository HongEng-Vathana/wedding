import 'package:flutter/material.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = 'PlayfairDisplay';

  static const FontWeight regular = FontWeight.w400;
  static const FontWeight bold = FontWeight.w700;

  // Display
  static const TextStyle displayLarge = TextStyle(
      fontFamily: fontFamily, fontSize: 40, fontWeight: bold, height: 1.2);
  static const TextStyle displayMedium = TextStyle(
      fontFamily: fontFamily, fontSize: 34, fontWeight: bold, height: 1.2);
  static const TextStyle displaySmall = TextStyle(
      fontFamily: fontFamily, fontSize: 28, fontWeight: bold, height: 1.25);

  // Headline
  static const TextStyle headlineLarge = TextStyle(
      fontFamily: fontFamily, fontSize: 26, fontWeight: bold, height: 1.25);
  static const TextStyle headlineMedium = TextStyle(
      fontFamily: fontFamily, fontSize: 22, fontWeight: bold, height: 1.3);
  static const TextStyle headlineSmall = TextStyle(
      fontFamily: fontFamily, fontSize: 20, fontWeight: bold, height: 1.3);

  // Title
  static const TextStyle titleLarge = TextStyle(
      fontFamily: fontFamily, fontSize: 18, fontWeight: bold, height: 1.3);
  static const TextStyle titleMedium = TextStyle(
      fontFamily: fontFamily, fontSize: 16, fontWeight: bold, height: 1.4);
  static const TextStyle titleSmall = TextStyle(
      fontFamily: fontFamily, fontSize: 14, fontWeight: bold, height: 1.4);

  // Body
  static const TextStyle bodyLarge = TextStyle(
      fontFamily: fontFamily, fontSize: 16, fontWeight: regular, height: 1.5);
  static const TextStyle bodyMedium = TextStyle(
      fontFamily: fontFamily, fontSize: 14, fontWeight: regular, height: 1.5);
  static const TextStyle bodySmall = TextStyle(
      fontFamily: fontFamily, fontSize: 12, fontWeight: regular, height: 1.4);

  // Label (buttons, chips, nav)
  static const TextStyle labelLarge = TextStyle(
      fontFamily: fontFamily, fontSize: 14, fontWeight: bold, height: 1.2);
  static const TextStyle labelMedium = TextStyle(
      fontFamily: fontFamily, fontSize: 12, fontWeight: regular, height: 1.2);
  static const TextStyle labelSmall = TextStyle(
      fontFamily: fontFamily, fontSize: 11, fontWeight: regular, height: 1.2);

  // Decorative (vows, quotes). Synthesized italic, since only Regular and
  // Bold files are bundled.
  static const TextStyle quote = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontStyle: FontStyle.italic,
    fontWeight: regular,
    height: 1.5,
  );

  /// Colorless TextTheme. Colors are added in AppTheme.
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
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  );
}

extension AppTextX on BuildContext {
  TextTheme get text => Theme.of(this).textTheme;
}
