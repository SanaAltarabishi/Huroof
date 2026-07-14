import 'package:flutter/material.dart';
import 'package:kids_app/core/constants/app_images.dart';
import 'package:kids_app/core/widgets/primary_button.dart';
import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/theme/app_colors.dart';

class SuccessDialog extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onContinue;
  final String? successImagePath;

  const SuccessDialog({
    super.key,
    this.title = 'عمل رائع!',
    this.subtitle = 'لقد حصلت على وسام جديد!',
    this.buttonText = 'متابعة الرحلة',
    required this.onContinue,
    this.successImagePath = AppImages.successDialogIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(32, 48, 32, 32),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.primary, width: 2),
          boxShadow: const [
            BoxShadow(
              color: AppColors.primary,
              blurRadius: 50,
              offset: Offset(0, 0),
              spreadRadius: -12,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // صورة النجاح
            // successImagePath != null
            //     ? Image.asset(
            //         successImagePath!,
            //         fit: BoxFit.cover,
            //         errorBuilder: (_, __, ___) =>
            //          _defaultSuccessIcon(),
            //       )
            //     :
            _defaultSuccessIcon(),

            const SizedBox(height: 12),

            // العنوان
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 32,
                fontFamily: AppFonts.readexPro,
                fontWeight: FontWeight.w700,
                height: 1.38,
              ),
            ),

            const SizedBox(height: 8),

            // النص الفرعي
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontFamily: AppFonts.readexPro,
                fontWeight: FontWeight.w700,
                height: 1.50,
              ),
            ),

            const SizedBox(height: 32),

            // زر المتابعة
            PrimaryButton(label: buttonText, onPressed: onContinue),
          ],
        ),
      ),
    );
  }

  Widget _defaultSuccessIcon() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.5),
        borderRadius: BorderRadius.circular(100),
      ),
      padding: EdgeInsets.all(20),
      child: const Icon(
        Icons.emoji_events_rounded,
        size: 64,
        color: AppColors.primary,
      ),
    );
  }
}

//to use :
/*
void _showSuccessDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false, // منع الإغلاق عند النقر خارج الحوار (اختياري)
    builder: (context) {
      return SuccessDialog(
        // successImagePath: 'assets/images/badges/gold_badge.png', // فعّلي هذا السطر عند إضافة الصورة
        onContinue: () {
          Navigator.of(context).pop(); // إغلاق الحوار
        },
      );
    },
  );
}
*/
