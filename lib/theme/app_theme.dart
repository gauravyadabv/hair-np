import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const oliveBar = Color(0xFF92B165);
  static const onOliveBar = Color(0xFF111F00);
  static const oliveTint = Color(0xFFD5DFC3);
  static const onOliveTint = Color(0xFF191D13);
  static const limeCta = Color(0xFFC6D849);
  static const onLimeCta = Color(0xFF1A1E00);
  static const forestGreen = Color(0xFF2D5E43);
  static const onForestGreen = Color(0xFFFFFFFF);
  static const forestDeep = Color(0xFF1E4D36);
  static const onForestDeep = Color(0xFFFFFFFF);
  static const charcoal = Color(0xFF3F3F3F);
  static const onCharcoal = Color(0xFFFFFFFF);
  static const charcoalMuted = Color(0xFF757575);
  static const onCharcoalMuted = Color(0xFFFFFFFF);
  static const warmCream = Color(0xFFFDF7EC);
  static const onWarmCream = Color(0xFF1B1C1C);
  static const peachTint = Color(0xFFFDEEE0);
  static const onPeachTint = Color(0xFF1B1C1C);
  static const mintTint = Color(0xFFE8F3EC);
  static const onMintTint = Color(0xFF191D13);
  static const stepInactive = Color(0xFFECEFF1);
  static const onStepInactive = Color(0xFF303030);
  static const infoAmber = Color(0xFFD97706);
  static const success = Color(0xFF2D5E43);
  static const onSuccess = Color(0xFFFFFFFF);
  static const error = Color(0xFFBA1A1A);
  static const onError = Color(0xFFFFFFFF);
  static const lightPrimary = Color(0xFF4B6724);
  static const lightOnPrimary = Color(0xFFFFFFFF);
  static const lightPrimaryContainer = Color(0xFFD5DFC3);
  static const lightOnPrimaryContainer = Color(0xFF111F00);
  static const lightSecondary = Color(0xFF2D5E43);
  static const lightOnSecondary = Color(0xFFFFFFFF);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightOnSurface = Color(0xFF1B1C1C);
  static const lightSurfaceVariant = Color(0xFFF5F6F7);
  static const lightOnSurfaceVariant = Color(0xFF5F5E5E);
  static const lightOutline = Color(0xFFE0E2E5);
  static const lightOutlineVariant = Color(0xFFC8C6C6);
}

class AppTextStyles {
  static TextStyle displayLgMobile(BuildContext context) =>
      GoogleFonts.rubik(fontSize: 28, height: 34 / 28, letterSpacing: -0.25, fontWeight: FontWeight.w700);

  static TextStyle headlineLg(BuildContext context) =>
      GoogleFonts.rubik(fontSize: 24, height: 30 / 24, letterSpacing: -0.2, fontWeight: FontWeight.w600);

  static TextStyle headlineMd(BuildContext context) =>
      GoogleFonts.rubik(fontSize: 20, height: 26 / 20, fontWeight: FontWeight.w600);

  static TextStyle titleLg(BuildContext context) =>
      GoogleFonts.plusJakartaSans(fontSize: 18, height: 24 / 18, fontWeight: FontWeight.w600);

  static TextStyle titleMd(BuildContext context) =>
      GoogleFonts.plusJakartaSans(fontSize: 16, height: 22 / 16, fontWeight: FontWeight.w600);

  static TextStyle bodyLg(BuildContext context) =>
      GoogleFonts.plusJakartaSans(fontSize: 16, height: 24 / 16, fontWeight: FontWeight.w400);

  static TextStyle bodyMd(BuildContext context) =>
      GoogleFonts.plusJakartaSans(fontSize: 14, height: 20 / 14, fontWeight: FontWeight.w400);

  static TextStyle bodySm(BuildContext context) =>
      GoogleFonts.plusJakartaSans(fontSize: 12, height: 16 / 12, fontWeight: FontWeight.w400);

  static TextStyle labelLg(BuildContext context) =>
      GoogleFonts.plusJakartaSans(fontSize: 14, height: 20 / 14, fontWeight: FontWeight.w600);

  static TextStyle labelMd(BuildContext context) =>
      GoogleFonts.plusJakartaSans(fontSize: 12, height: 16 / 12, fontWeight: FontWeight.w600);

  static TextStyle labelSm(BuildContext context) =>
      GoogleFonts.plusJakartaSans(fontSize: 11, height: 14 / 11, fontWeight: FontWeight.w500);

  static TextStyle monoSm(BuildContext context) =>
      GoogleFonts.getFont('Geist Mono', fontSize: 12, height: 16 / 12, fontWeight: FontWeight.w500).copyWith(
        fontFeatures: [const FontFeature.tabularFigures()],
      );
}

ThemeData appTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.lightSurface,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.lightPrimary,
      onPrimary: AppColors.lightOnPrimary,
      primaryContainer: AppColors.lightPrimaryContainer,
      onPrimaryContainer: AppColors.lightOnPrimaryContainer,
      secondary: AppColors.lightSecondary,
      onSecondary: AppColors.lightOnSecondary,
      secondaryContainer: AppColors.oliveTint,
      onSecondaryContainer: AppColors.onOliveTint,
      tertiary: AppColors.forestGreen,
      onTertiary: AppColors.onForestGreen,
      tertiaryContainer: AppColors.mintTint,
      onTertiaryContainer: AppColors.onMintTint,
      error: AppColors.error,
      onError: AppColors.onError,
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightOnSurface,
      surfaceContainerHighest: AppColors.lightSurfaceVariant,
      onSurfaceVariant: AppColors.lightOnSurfaceVariant,
      outline: AppColors.lightOutline,
      outlineVariant: AppColors.lightOutlineVariant,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: AppColors.charcoal,
      onInverseSurface: AppColors.onCharcoal,
      inversePrimary: AppColors.oliveTint,
    ),
  );
}

