import 'package:flutter/material.dart';

import 'colors.dart';

abstract final class AppText {
  static const serifFamily = 'Fraunces';
  static const sansFamily = 'Inter';

  static TextStyle serif(
    double size, {
    double? lineHeight,
    double tracking = -0.01,
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w500,
  }) => TextStyle(
    fontFamily: serifFamily,
    fontSize: size,
    height: lineHeight == null ? null : lineHeight / size,
    letterSpacing: tracking * size,
    color: color,
    fontWeight: weight,
    fontVariations: [
      FontVariation('wght', weight.value.toDouble()),
      FontVariation('opsz', size.clamp(9, 144).toDouble()),
    ],
  );

  static TextStyle sans(
    double size, {
    double? lineHeight,
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w400,
    double tracking = 0,
  }) => TextStyle(
    fontFamily: sansFamily,
    fontSize: size,
    height: lineHeight == null ? null : lineHeight / size,
    letterSpacing: tracking * size,
    color: color,
    fontWeight: weight,
    fontVariations: [FontVariation('wght', weight.value.toDouble())],
  );

  static TextStyle label({Color color = AppColors.inkSoft}) =>
      sans(13, weight: FontWeight.w600, color: color);
}

abstract final class AppRadius {
  static const block = 12.0;
  static const card = 16.0;
  static const chip = 20.0;
  static const trainingCard = 28.0;
}

abstract final class AppShadows {
  static const soft = [
    BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0, 2)),
  ];
}

abstract final class AppTheme {
  static ThemeData light() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.deepGreen,
          surface: AppColors.panel,
        ).copyWith(
          primary: AppColors.deepGreen,
          onPrimary: AppColors.lightText,
          secondary: AppColors.confirm,
          onSecondary: AppColors.lightText,
          error: AppColors.alert,
          onSurface: AppColors.ink,
          onSurfaceVariant: AppColors.inkSoft,
          outline: AppColors.line,
          outlineVariant: AppColors.line,
          surfaceTint: Colors.transparent,
        );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: AppText.sansFamily,
      scaffoldBackgroundColor: AppColors.background,
      dividerColor: AppColors.line,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.panel,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: AppText.serif(20),
        shape: const Border(bottom: BorderSide(color: AppColors.line)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.panel,
        indicatorColor: AppColors.confirmBackground,
        elevation: 0,
        height: 64,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => AppText.sans(
            12,
            weight: FontWeight.w600,
            color: states.contains(WidgetState.selected)
                ? AppColors.ink
                : AppColors.inkSoft,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.deepGreen
                : AppColors.inkSoft,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.deepGreen,
        foregroundColor: AppColors.lightText,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        extendedTextStyle: AppText.sans(15, weight: FontWeight.w700),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.deepGreen,
      ),
    );
  }
}
