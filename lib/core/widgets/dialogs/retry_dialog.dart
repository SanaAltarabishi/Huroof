import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/theme/app_colors.dart';

class RetryDialog extends StatelessWidget {
  final String title;
  final String subtitle;
  final String retryButtonText;
  final String skipButtonText;
  final VoidCallback onRetry;
  final VoidCallback? onSkip;

  const RetryDialog({
    super.key,
    this.title = 'حاول مرة أخرى',
    this.subtitle = 'أنت قريب جداً، يمكنك فعلها!',
    this.retryButtonText = 'إعادة المحاولة',
    this.skipButtonText = 'تخطي',
    required this.onRetry,
    this.onSkip,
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
          border: Border.all(color: AppColors.error, width: 2),
          boxShadow: const [
            BoxShadow(
              color: AppColors.blackWithOpacity10,
              blurRadius: 50,
              offset: Offset(0, 25),
              spreadRadius: -12,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            //  أيقونة إعادة المحاولة
            _defaultRetryIcon(),

            const SizedBox(height: 12),

            //  العنوان
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.error,
                fontSize: 32,
                fontFamily: AppFonts.readexPro,
                fontWeight: FontWeight.w700,
                height: 1.38,
              ),
            ),

            const SizedBox(height: 8),

            //  النص الفرعي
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

            // الأزرار (تخطي + إعادة المحاولة)
            Row(
              children: [
                // زر إعادة المحاولة (Primary Action Button)
                Expanded(
                  child: GestureDetector(
                    onTap: onRetry,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                            color:AppColors.gradientEnd,
                            blurRadius: 20,
                            offset: Offset(0, 12),
                          ),
                          BoxShadow(
                            color: AppColors.pinkText,
                            blurRadius: 0,
                            offset: Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Text(
                        retryButtonText,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.surfaceWhite,
                          fontSize: 16,
                          fontFamily: AppFonts.readexPro,
                          fontWeight: FontWeight.w700,
                          height: 1.50,
                        ),
                      ),
                    ),
                  ),
                ),
                // مسافة فاصلة بين الزرين
                if (onSkip != null) const SizedBox(width: 16),

                // زر التخطي (Secondary Button)
                if (onSkip != null)
                  GestureDetector(
                    onTap: onSkip,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.grey,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        skipButtonText,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontFamily: AppFonts.readexPro,
                          fontWeight: FontWeight.w700,
                          height: 1.50,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _defaultRetryIcon() {
    return Container(
      width: 128,
      height: 128,
      decoration: BoxDecoration(
        color: AppColors.pinkBg,
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.refresh_rounded,
        size: 64,
        color: AppColors.error,
      ),
    );
  }
}

//to use :
/*
void _showRetryDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false, // منع الإغلاق بالنقر خارج الحوار
    builder: (context) {
      return RetryDialog(
        title: 'حاول مرة أخرى',
        subtitle: 'أنت قريب جداً، يمكنك فعلها!',
        onRetry: () {
          Navigator.of(context).pop(); // إغلاق الحوار
          // هنا يمكنك استدعاء دالة إعادة تحميل المهمة أو إعادة الـ API
          // example: context.read<MyBloc>().add(RetryTaskEvent());
        },
        onSkip: () {
          Navigator.of(context).pop(); // إغلاق الحوار
          // هنا يمكنك التنقل للمهمة التالية أو العودة
          // example: context.go(AppRoutes.nextLevel);
        },
      );
    },
  );
}
*/
