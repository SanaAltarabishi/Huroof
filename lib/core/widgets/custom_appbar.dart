import 'package:flutter/material.dart';
import 'package:kids_app/core/constants/app_texts.dart';
import '../../../../../core/constants/app_fonts.dart';
import '../../../../../core/theme/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget leadingWidget; // صورة أو أيقونة
  final bool isMusicOn;
  final VoidCallback? onMusicToggle;
  final VoidCallback? onLeadingTap;

  const CustomAppBar({
    super.key,
    this.title = AppTexts.appTitle,
    required this.leadingWidget,
    this.isMusicOn = false,
    this.onMusicToggle,
    this.onLeadingTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.blackWithOpacity10,
            blurRadius: 4,
            offset: Offset(0, 2),
            spreadRadius: -2,
          ),
          BoxShadow(
            color: AppColors.blackWithOpacity10,
            blurRadius: 6,
            offset: Offset(0, 4),
            spreadRadius: -1,
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.secondary,
                        width: 2,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.blackWithOpacity10,
                          blurRadius: 2,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: ClipOval(child: leadingWidget),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    title,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 20,
                      fontFamily: AppFonts.readexPro,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              GestureDetector(
                onTap: onMusicToggle,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isMusicOn
                        ? AppColors.primary
                        : AppColors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isMusicOn
                        ? Icons.volume_up_rounded
                        : Icons.volume_up_rounded,
                    color: isMusicOn
                        ? AppColors.surfaceWhite
                        : AppColors.secondary,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
