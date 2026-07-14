import 'package:flutter/material.dart';
import '../constants/app_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  // ==================== Headings  ====================
  static const TextStyle h1 = TextStyle(
    fontSize: 60,
    fontWeight: FontWeight.w500,
    fontFamily: AppFonts.spaceGrotesk,
    height: 72 / 60, // 1.2
    color: AppColors.dark,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w500,
    fontFamily: AppFonts.spaceGrotesk,
    height: 48 / 40, // 1.2
    color: AppColors.dark,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w500,
    fontFamily: AppFonts.spaceGrotesk,
    height: 36 / 30, // 1.2
    color: AppColors.dark,
  );

  static const TextStyle h4 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    fontFamily: AppFonts.spaceGrotesk,
    height: 24 / 20, // 1.2
    color: AppColors.dark,
  );

  // ==================== Headings (Mobile) ====================
  static const TextStyle h1Mob = TextStyle(
    fontSize: 43,
    fontWeight: FontWeight.w500,
    fontFamily: AppFonts.spaceGrotesk,
    height: 51.6 / 43, // 1.2
    color: AppColors.dark,
  );

  static const TextStyle h2Mob = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    fontFamily: AppFonts.readexPro,
    height: 44 / 32, // 1.375
    color: AppColors.dark,
  );

  static const TextStyle h3Mob = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    fontFamily: AppFonts.readexPro,
    height: 32 / 24, // 1.333
    color: AppColors.dark,
  );

  static const TextStyle h4Mob = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    fontFamily: AppFonts.spaceGrotesk,
    height: 21.6 / 18, // 1.2
    color: AppColors.dark,
  );

  // ==================== Body Text ====================
  static const TextStyle p = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    fontFamily: AppFonts.spaceGrotesk,
    height: 21.6 / 18, // 1.2
    color: AppColors.textPrimary,
  );

  static const TextStyle pMob = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    fontFamily: AppFonts.readexPro,
    height: 24 / 16, // 1.5
    color: AppColors.textPrimary,
  );

  static const TextStyle text16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    fontFamily: AppFonts.readexPro,
    height: 24 / 16, // 1.5
    color: AppColors.textPrimary,
  );

  static const TextStyle string15 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    fontFamily: AppFonts.readexPro,
    height: 68 / 14, // 4.85 (كما هو محدد في الـ Tokens)
    color: AppColors.textPrimary,
  );
}
