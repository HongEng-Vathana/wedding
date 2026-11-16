import 'package:flutter/material.dart';
import 'app_colors.dart';


@immutable
class AppPalette {
  final Color primary, primaryLight, primaryDark, accent;
  final Color background, surface, surfaceAlt;
  final Color textPrimary, textSecondary, textHint;
  final Color border, separator;
  final Color link, error, success, warning, info, shadow;
  final Color onPrimary, onAccent, onError;

  const AppPalette({
    required this.primary,
    required this.primaryLight,
    required this.primaryDark,
    required this.accent,
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.border,
    required this.separator,
    required this.link,
    required this.error,
    required this.success,
    required this.warning,
    required this.info,
    required this.shadow,
    required this.onPrimary,
    required this.onAccent,
    required this.onError,
  });

  static const light = AppPalette(
    primary: AppColors.primary,
    primaryLight: AppColors.primaryLight,
    primaryDark: AppColors.primaryDark,
    accent: AppColors.accent,
    background: AppColors.background,
    surface: AppColors.surface,
    surfaceAlt: AppColors.surfaceAlt,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    textHint: AppColors.textHint,
    border: AppColors.border,
    separator: AppColors.separator,
    link: AppColors.link,
    error: AppColors.error,
    success: AppColors.success,
    warning: AppColors.warning,
    info: AppColors.info,
    shadow: AppColors.shadow,
    onPrimary: AppColors.onPrimary,
    onAccent: AppColors.onAccent,
    onError: AppColors.onError,
  );

  static const dark = AppPalette(
    primary: AppColorsDark.primary,
    primaryLight: AppColorsDark.primaryLight,
    primaryDark: AppColorsDark.primaryDark,
    accent: AppColorsDark.accent,
    background: AppColorsDark.background,
    surface: AppColorsDark.surface,
    surfaceAlt: AppColorsDark.surfaceAlt,
    textPrimary: AppColorsDark.textPrimary,
    textSecondary: AppColorsDark.textSecondary,
    textHint: AppColorsDark.textHint,
    border: AppColorsDark.border,
    separator: AppColorsDark.separator,
    link: AppColorsDark.link,
    error: AppColorsDark.error,
    success: AppColorsDark.success,
    warning: AppColorsDark.warning,
    info: AppColorsDark.info,
    shadow: AppColorsDark.shadow,
    onPrimary: AppColorsDark.onPrimary,
    onAccent: AppColorsDark.onAccent,
    onError: AppColorsDark.onError,
  );
}

extension AppPaletteX on BuildContext {
  AppPalette get c => Theme.of(this).brightness == Brightness.dark
      ? AppPalette.dark
      : AppPalette.light;
}
