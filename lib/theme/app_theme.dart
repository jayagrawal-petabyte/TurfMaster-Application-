import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Primary Greens
  static const Color houseGreen = Color(0xFF1E3932);
  static const Color starbucksGreen = Color(0xFF006241);
  static const Color greenAccent = Color(0xFF00754A);
  static const Color greenUplift = Color(0xFF2B5148);
  static const Color greenLight = Color(0xFFD4E9E2);

  // Surfaces
  static const Color canvasCream = Color(0xFFF2F0EB);
  static const Color canvasCeramic = Color(0xFFEDEBE9);
  static const Color background = Color(0xFFF7FAF5);
  static const Color surface = Color(0xFFF7FAF5);
  static const Color surfaceContainer = Color(0xFFEBEFEA);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerHigh = Color(0xFFE6E9E4);
  static const Color surfaceContainerHighest = Color(0xFFE0E3DE);
  static const Color surfaceContainerLow = Color(0xFFF1F5EF);
  static const Color surfaceVariant = Color(0xFFE0E3DE);
  static const Color surfaceCool = Color(0xFFF9F9F9);

  // Text
  static const Color textBlack = Color(0xDE000000); // rgba(0,0,0,0.87)
  static const Color textBlackSoft = Color(0x94000000); // rgba(0,0,0,0.58)
  static const Color onSurface = Color(0xFF181D1A);
  static const Color onSurfaceVariant = Color(0xFF3F4943);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onBackground = Color(0xFF181D1A);

  // Accent & Status
  static const Color goldStatus = Color(0xFFCBA258);
  static const Color goldLight = Color(0xFFDFC49D);
  static const Color goldLightest = Color(0xFFFAF6EE);
  static const Color semanticRed = Color(0xFFC82014);
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);

  // Outline
  static const Color outline = Color(0xFF6F7A72);
  static const Color outlineVariant = Color(0xFFBEC9C0);

  // Other
  static const Color primary = Color(0xFF00482F);
  static const Color primaryContainer = Color(0xFF006241);
  static const Color onPrimaryContainer = Color(0xFF8BDBB1);
  static const Color secondary = Color(0xFF006C44);
  static const Color secondaryContainer = Color(0xFF97F6C0);
  static const Color inversePrimary = Color(0xFF87D7AD);
  static const Color inverseSurface = Color(0xFF2D312E);
  static const Color rewardsSlate = Color(0xFF33433D);
}

class AppTextStyles {
  static TextStyle get h1Heading => GoogleFonts.manrope(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.5,
        letterSpacing: -0.16,
      );

  static TextStyle get h2Heading => GoogleFonts.manrope(
        fontSize: 24,
        fontWeight: FontWeight.w400,
        height: 1.5,
        letterSpacing: -0.16,
      );

  static TextStyle get bodyBase => GoogleFonts.manrope(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        letterSpacing: -0.16,
      );

  static TextStyle get bodyLg => GoogleFonts.manrope(
        fontSize: 19,
        fontWeight: FontWeight.w400,
        height: 1.75,
        letterSpacing: -0.16,
      );

  static TextStyle get labelSmall => GoogleFonts.manrope(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.5,
        letterSpacing: -0.16,
      );

  static TextStyle get microCaption => GoogleFonts.manrope(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.5,
        letterSpacing: -0.16,
      );

  static TextStyle get jumbo => GoogleFonts.manrope(
        fontSize: 58,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: -0.16,
      );

  static TextStyle get hero => GoogleFonts.manrope(
        fontSize: 45,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: -0.16,
      );
}

class AppShadows {
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
    BoxShadow(
      color: Color(0x05000000),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> cardSubtle = [
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
    BoxShadow(
      color: Color(0x05000000),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> nav = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> fab = [
    BoxShadow(
      color: Color(0x3300754A),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
    BoxShadow(
      color: Color(0x0D000000),
      blurRadius: 8,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> bottomNav = [
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 16,
      offset: Offset(0, -4),
    ),
  ];
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.starbucksGreen,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
      error: AppColors.error,
    ),
    textTheme: GoogleFonts.manropeTextTheme(),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.starbucksGreen,
      elevation: 0,
      titleTextStyle: GoogleFonts.manrope(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.starbucksGreen,
        letterSpacing: -0.5,
      ),
    ),
  );
}
