import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class PrimaryButton extends StatefulWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  double _scale = 1;

  void _setPressed(bool pressed) {
    setState(() => _scale = pressed ? 0.96 : 1);
  }

  void _handleTap() {
    if (widget.onPressed != null && !widget.isLoading) {
      widget.onPressed!();
    }
  }

  @override
  Widget build(BuildContext context) {
    final disabled = widget.onPressed == null || widget.isLoading;
    final backgroundColor = disabled
        ? AppColors.primary.withOpacity(0.3)
        : AppColors.primary;

    return GestureDetector(
      onTapDown: disabled ? null : (_) => _setPressed(true),
      onTapUp: disabled ? null : (_) => _setPressed(false),
      onTapCancel: disabled ? null : () => _setPressed(false),
      onTap: disabled ? null : _handleTap,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 100),
        child: AnimatedContainer(
          alignment: Alignment.center,
          width: double.infinity,

          height: 64,

          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: disabled
                ? []
                : [
                    const BoxShadow(
                      color: AppColors.buttonShadowLight,
                      blurRadius: 20,
                      offset: Offset(0, 15),
                      spreadRadius: 0,
                    ),
                    const BoxShadow(
                      color: AppColors.buttonShadowDark,
                      blurRadius: 0,
                      offset: Offset(0, 8),
                      spreadRadius: 0,
                    ),
                  ],
          ),
          child: widget.isLoading
              ? const SizedBox(
                  height: 24, // حجم متناسق مع ارتفاع الزر 64
                  width: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation(AppColors.surfaceWhite),
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.label,
                      style: AppTextStyles.h3Mob.copyWith(
                        color: AppColors.surfaceWhite,
                      ),
                    ),
                    if (widget.icon != null) ...[
                      const SizedBox(width: 12),
                      Icon(
                        widget.icon,
                        size: 24,
                        color: AppColors.surfaceWhite,
                      ),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
