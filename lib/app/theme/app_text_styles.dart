import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract final class AppTextStyles {
  static const _base = TextStyle(
    fontFamily: 'SF Pro Display',
    color: AppColors.textPrimary,
    letterSpacing: -0.3,
  );

  static final displayLarge = _base.copyWith(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
  );

  static final displayMedium = _base.copyWith(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );

  static final headlineLarge = _base.copyWith(
    fontSize: 22,
    fontWeight: FontWeight.w700,
  );

  static final headlineMedium = _base.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static final headlineSmall = _base.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static final bodyLarge = _base.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.1,
  );

  static final bodyMedium = _base.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  static final bodySmall = _base.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  static final labelLarge = _base.copyWith(
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  static final labelMedium = _base.copyWith(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  static final caption = _base.copyWith(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.textHint,
    letterSpacing: 0.2,
  );
}
