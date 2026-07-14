import 'package:flutter/material.dart';
import 'package:kids_app/core/widgets/child_avatar_widget.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../domain/entities/child.dart';

class ChildProfileCard extends StatelessWidget {
  final Child child;
  final bool isSelected;
  final bool isLocked;
  final VoidCallback onTap;
  final VoidCallback? onLockedTap;

  const ChildProfileCard({
    super.key,
    required this.child,
    required this.isSelected,
    required this.isLocked,
    required this.onTap,
    this.onLockedTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: isLocked ? 0.5 : 1.0,
      duration: const Duration(milliseconds: 300),
      child: InkWell(
        onTap: isLocked
            ? onLockedTap
            : onTap, // Different callback based on state
        borderRadius: BorderRadius.circular(40),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(40),
            border: Border.all(
              color: isSelected ? AppColors.secondary : AppColors.transparent,
              width: isSelected ? 4 : 0,
            ),
            boxShadow: const [
              BoxShadow(
                color: AppColors.blackWithOpacity10,
                blurRadius: 40,
                offset: Offset(0, 20),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 128,
                height: 128,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.surfaceWhite, width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x19424BDB),
                      blurRadius: 40,
                      offset: Offset(0, 20),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: ChildAvatarWidget(avatarCode: child.avatarCode),
                  //  Image.asset(
                  //   avatarPath,
                  //   fit: BoxFit.cover,
                  //   errorBuilder: (_, __, ___) => Container(
                  //     color: AppColors.divider,
                  //     child: const Icon(
                  //       Icons.child_care,
                  //       size: 48,
                  //       color: AppColors.primary,
                  //     ),
                  //   ),
                  // ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                child.name,
                textAlign: TextAlign.center,
                style: AppTextStyles.h3Mob.copyWith(color: AppColors.secondary),
              ),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(9999),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.blackWithOpacity10,
                      blurRadius: 16,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Text(
                  'مستوى الوعي الصوتي 🌟', //todo:
                  textAlign: TextAlign.center,
                  style: AppTextStyles.pMob.copyWith(
                    color: AppColors.surfaceWhite,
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
