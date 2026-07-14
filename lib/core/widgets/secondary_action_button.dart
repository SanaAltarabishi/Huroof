import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/constants/app_fonts.dart';

class SecondaryActionButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;

  const SecondaryActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onPressed == null || isLoading;

    return GestureDetector(
      onTap: isDisabled ? null : onPressed,
      child: AnimatedOpacity(
        opacity: isDisabled ? 0.5 : 1.0,
        duration: const Duration(milliseconds: 300),
        child: Container(
          width: 294,
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(16),
            boxShadow: isDisabled
                ? []
                : const [
                    BoxShadow(
                      color: Color(0x4C353DCF),
                      blurRadius: 20,
                      offset: Offset(0, 15),
                      spreadRadius: 0,
                    ),
                    BoxShadow(
                      color: Color(0xB2435B82),
                      blurRadius: 0,
                      offset: Offset(0, 8),
                      spreadRadius: 0,
                    ),
                  ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (isLoading)
                const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.surfaceWhite,
                    ),
                  ),
                )
              else ...[
                if (icon != null) ...[
                  Icon(icon, color: AppColors.surfaceWhite, size: 24),
                  const SizedBox(width: 12),
                ],
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.surfaceWhite,
                    fontSize: 24,
                    fontFamily: AppFonts.readexPro,
                    fontWeight: FontWeight.w700,
                    height: 1.33,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
