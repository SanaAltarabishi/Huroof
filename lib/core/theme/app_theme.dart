import 'package:flutter/material.dart';
import 'package:kids_app/core/theme/app_colors.dart';
import 'package:kids_app/core/theme/app_text_styles.dart';

// class AppTheme {
//   AppTheme._();

//   static ThemeData light = ThemeData(
//     useMaterial3: true,
//     scaffoldBackgroundColor: AppColors.surfaceWhite,

//     fontFamily: GoogleFonts.lateef().fontFamily,
//     textTheme: TextTheme(
//       displayLarge: AppTextStyles.headingH1,
//       titleLarge: AppTextStyles.headingSectionTitle,
//       titleMedium: AppTextStyles.headingCardTitleBold,
//       titleSmall: AppTextStyles.headingCardTitle,
//       bodyLarge: AppTextStyles.bodyLargeMultiline,
//       bodyMedium: AppTextStyles.bodyRegular,
//       bodySmall: AppTextStyles.bodyComfortable,
//     ),

//     colorScheme: ColorScheme.fromSeed(
//       seedColor: AppColors.primary,
//       primary: AppColors.primary,
//       surface: AppColors.surfaceWhite,
//       error: AppColors.error,
//     ),

//     appBarTheme: AppBarTheme(
//       backgroundColor: AppColors.surfaceWhite,
//       elevation: 0,
//       centerTitle: true,
//       // تم التحديث إلى الخط المناسب للـ AppBar (مثلاً Section Title)
//       titleTextStyle: AppTextStyles.headingSectionTitle,
//       iconTheme: const IconThemeData(color: AppColors.textPrimary),
//     ),

//     elevatedButtonTheme: ElevatedButtonThemeData(
//       style: ElevatedButton.styleFrom(
//         backgroundColor: AppColors.primary,
//         foregroundColor: AppColors.surfaceWhite,
//         minimumSize: const Size.fromHeight(52),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         // تم التحديث إلى خط الزر الجديد من Figma
//         textStyle: AppTextStyles.buttonLabel,
//       ),
//     ),

//     inputDecorationTheme: InputDecorationTheme(
//       filled: true,
//       fillColor: AppColors.surfaceWhite,
//       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: BorderSide(color: AppColors.divider),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: BorderSide(color: AppColors.divider),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: const BorderSide(color: AppColors.primary, width: 1.6),
//       ),
//       // تم التحديث لخط الـ Hint ليعتمد على خط البودي العادي
//       hintStyle: AppTextStyles.bodyRegular.copyWith(
//         color: AppColors.textSecondary,
//       ),
//     ),
//   );
// }

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      // 1. Colors
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.surfaceWhite,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surfaceWhite,
        onSurface: AppColors.textPrimary,
        onPrimary: AppColors.dark,
      ),

      // 2. Text Theme
      textTheme: const TextTheme(
        // Headings (Desktop)
        headlineLarge: AppTextStyles.h1,
        headlineMedium: AppTextStyles.h2,
        headlineSmall: AppTextStyles.h3,
        titleLarge: AppTextStyles.h4,

        // Headings (Mobile)
        displayLarge: AppTextStyles.h1Mob,
        displayMedium: AppTextStyles.h2Mob,
        displaySmall: AppTextStyles.h3Mob,
        titleMedium: AppTextStyles.h4Mob,

        // Body Text
        bodyLarge: AppTextStyles.p,
        bodyMedium: AppTextStyles.pMob,
        bodySmall: AppTextStyles.text16,
        labelLarge: AppTextStyles.string15,
      ),

      // 3. AppBar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.dark,
        elevation: 0,
        centerTitle: true, // إضافة جميلة لجعل العنوان في المنتصف
      ),

      // 4. Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.dark,
          // ملاحظة: إذا أردتِ نص الزر عريضاً (Bold) كما في تصميمات الأزرار الشائعة،
          // يمكنك تغيير AppTextStyles.p إلى AppTextStyles.h4Mob أو إنشاء style مخصص للأزرار
          textStyle: AppTextStyles.p,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),

      // 5. Input Decoration Theme (حقول الإدخال)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.grey,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        hintStyle: AppTextStyles.pMob.copyWith(
          color: AppColors.textPrimary.withOpacity(0.5),
        ),
      ),
    );
  }

  // static ThemeData get darkTheme {
  //   return ThemeData(
  //     useMaterial3: true,
  //     brightness: Brightness.dark,
  //     primaryColor: AppColors.primary,
  //     scaffoldBackgroundColor: AppColors.dark,
  //     colorScheme: const ColorScheme.dark(
  //       primary: AppColors.primary,
  //       secondary: AppColors.secondary,
  //       surface: AppColors.dark,
  //       onSurface: AppColors.grey,
  //     ),
  //     textTheme: const TextTheme(
  //       headlineLarge: AppTextStyles.h1,
  //       bodyLarge: AppTextStyles.p,
  //     ).apply(bodyColor: AppColors.grey),

  //   );
  // }
}
