import 'package:flutter/material.dart';
import 'package:kids_app/core/constants/app_texts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AnimatedLogo extends StatefulWidget {
  const AnimatedLogo({super.key});

  @override
  State<AnimatedLogo> createState() => _AnimatedLogoState();
}

class _AnimatedLogoState extends State<AnimatedLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat(reverse: true);

  late final Animation<double> _bounce = Tween<double>(
    begin: -6,
    end: 6,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _bounce,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _bounce.value),
          child: child,
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 128,
            width: 128,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.surfaceWhite, width: 4),
              boxShadow: [
                BoxShadow(
                  color: AppColors.dark.withOpacity(0.1),
                  blurRadius: 15,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Icon(
              Icons.face_6_rounded,
              size: 48,
              color: AppColors.surfaceWhite,
            ),
          ),

          const SizedBox(height: 16),
          Text(
            AppTexts.appTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.h2Mob.copyWith(color: AppColors.primary),
          ),

          // const SizedBox(height: 8),

          // Text(
          //   AppTexts.welcomeTitle,
          //   textAlign: TextAlign.center,
          //   style: AppTextStyles.h3.copyWith(color: AppColors.textPrimary),
          // ),
        ],
      ),
    );
  }
}
