import 'package:flutter/material.dart';

/// Raw color values for the light theme.
class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF8E5A6B); // mauve
  static const Color primaryLight = Color(0xFFF3E8EC);
  static const Color primaryDark = Color(0xFF70404F);
  static const Color accent = Color(0xFFB89B72); // champagne

  // Surfaces
  static const Color background = Color(0xFFFAF7F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF4EFEC);

  // Text
  static const Color textPrimary = Color(0xFF2B2528);
  static const Color textSecondary = Color(0xFF6B6064);
  static const Color textHint = Color(0xFFA89CA0);

  // Lines
  static const Color border = Color(0xFFE7E0DE);
  static const Color separator = Color(0xFFEFE9E7);

  // Status
  static const Color link = Color(0xFF7A4A8B);
  static const Color error = Color(0xFFB83A2E);
  static const Color success = Color(0xFF4F7F5F);
  static const Color warning = Color(0xFFB07A14);
  static const Color info = Color(0xFF3F6FA3);

  // Text/icons placed on top of colors
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onAccent = Color(0xFF2B2528);
  static const Color onError = Color(0xFFFFFFFF);

  static const Color shadow = Color(0x148E5A6B);
}

/// Raw color values for the dark theme.
class AppColorsDark {
  AppColorsDark._();

  // Brand
  static const Color primary = Color(0xFFD6A3B1);
  static const Color primaryLight = Color(0xFF33262C);
  static const Color primaryDark = Color(0xFF8E5A6B);
  static const Color accent = Color(0xFFD4B88A);

  // Surfaces
  static const Color background = Color(0xFF151214);
  static const Color surface = Color(0xFF211C1F);
  static const Color surfaceAlt = Color(0xFF2A2427);

  // Text
  static const Color textPrimary = Color(0xFFF4ECEE);
  static const Color textSecondary = Color(0xFFB7AAAE);
  static const Color textHint = Color(0xFF7B6E73);

  // Lines
  static const Color border = Color(0xFF3D3438);
  static const Color separator = Color(0xFF302A2D);

  // Status
  static const Color link = Color(0xFFC9A3D6);
  static const Color error = Color(0xFFEF7B6E);
  static const Color success = Color(0xFF7DBE95);
  static const Color warning = Color(0xFFE5B04F);
  static const Color info = Color(0xFF8DB6E0);

  // Text/icons placed on top of colors
  static const Color onPrimary = Color(0xFF151214);
  static const Color onAccent = Color(0xFF151214);
  static const Color onError = Color(0xFF151214);

  static const Color shadow = Color(0x33000000);
}
