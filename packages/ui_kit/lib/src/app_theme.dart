import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_utils/shared_utils.dart';

import 'app_colors.dart';

ThemeData themeFor(AppThemeVariant variant) {
  final (primary, secondary, tertiary, bg) = switch (variant) {
    AppThemeVariant.crystal => (
      AppColors.teal,
      AppColors.sapphire,
      AppColors.iris,
      AppColors.bg,
    ),
    AppThemeVariant.ocean => (
      AppColors.sapphire,
      AppColors.aqua,
      AppColors.teal,
      const Color(0xFFF7FCFF),
    ),
    AppThemeVariant.emerald => (
      AppColors.green,
      AppColors.teal,
      AppColors.sapphire,
      const Color(0xFFF5FFFB),
    ),
  };
  final bodyTextTheme = GoogleFonts.manropeTextTheme();
  final heading = GoogleFonts.plusJakartaSans;
  final textTheme = bodyTextTheme.copyWith(
    displayLarge: heading(
      color: AppColors.ink,
      fontWeight: FontWeight.w900,
      letterSpacing: 0,
      height: 1.08,
    ),
    displayMedium: heading(
      color: AppColors.ink,
      fontWeight: FontWeight.w900,
      letterSpacing: 0,
      height: 1.1,
    ),
    headlineLarge: heading(
      color: AppColors.ink,
      fontWeight: FontWeight.w900,
      letterSpacing: 0,
      height: 1.15,
    ),
    headlineMedium: heading(
      color: AppColors.ink,
      fontWeight: FontWeight.w900,
      letterSpacing: 0,
      height: 1.18,
    ),
    titleLarge: heading(
      color: AppColors.ink,
      fontWeight: FontWeight.w900,
      letterSpacing: 0,
      height: 1.2,
    ),
    titleMedium: heading(
      color: AppColors.ink,
      fontWeight: FontWeight.w800,
      letterSpacing: 0,
      height: 1.25,
    ),
    bodyLarge: GoogleFonts.manrope(
      color: AppColors.muted,
      fontWeight: FontWeight.w500,
      height: 1.55,
    ),
    bodyMedium: GoogleFonts.manrope(
      color: AppColors.muted,
      fontWeight: FontWeight.w500,
      height: 1.5,
    ),
    labelLarge: heading(
      color: AppColors.ink,
      fontWeight: FontWeight.w800,
      letterSpacing: 0,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    visualDensity: VisualDensity.compact,
    fontFamily: GoogleFonts.manrope().fontFamily,
    fontFamilyFallback: const ['Inter', 'Segoe UI', 'Roboto', 'Arial'],
    scaffoldBackgroundColor: bg,
    textTheme: textTheme,
    primaryTextTheme: textTheme,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
      primary: primary,
      secondary: secondary,
      tertiary: tertiary,
      surface: AppColors.surface,
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      shadowColor: AppColors.shadow,
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: AppColors.border),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        textStyle: heading(fontWeight: FontWeight.w800, letterSpacing: 0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primary,
        side: const BorderSide(color: AppColors.borderStrong),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        textStyle: heading(fontWeight: FontWeight.w800, letterSpacing: 0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.ink,
        textStyle: heading(fontWeight: FontWeight.w800, letterSpacing: 0),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surfaceWarm,
      selectedColor: AppColors.mint,
      side: const BorderSide(color: AppColors.border),
      labelStyle: heading(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.surface,
      indicatorColor: AppColors.mint,
      labelTextStyle: WidgetStateProperty.all(
        heading(fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 0),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? AppColors.tealDark
              : AppColors.muted,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.soft,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: secondary, width: 1.5),
      ),
    ),
  );
}
