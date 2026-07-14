import 'package:flutter/material.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/theme/app_colors.dart';

class ChildAvatarWidget extends StatelessWidget {
  final String avatarCode;
  final double size;

  const ChildAvatarWidget({
    super.key,
    required this.avatarCode,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    final avatarPath = AppImages.getAvatarPath(avatarCode);
    return Image.asset(
      avatarPath,
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppColors.divider,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.child_care,
          size: size * 0.6,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
