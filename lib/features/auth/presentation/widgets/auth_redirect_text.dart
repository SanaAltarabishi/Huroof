import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_fonts.dart';

class AuthRedirectText extends StatelessWidget {
  const AuthRedirectText({
    super.key,
    required this.normalText,
    required this.linkText,
    required this.onLinkPressed,
    this.linkColor = AppColors.secondary,
  });

  final String normalText;
  final String linkText;
  final VoidCallback onLinkPressed;
  final Color linkColor;

  @override
  Widget build(BuildContext context) {
    final baseStyle = AppTextStyles.text16.copyWith(
      fontFamily: AppFonts.readexPro,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
    );

    final linkStyle = baseStyle.copyWith(color: linkColor);

    return Center(
      child: TextButton(
        onPressed: onLinkPressed,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: RichText(
          text: TextSpan(
            style: baseStyle,
            children: [
              TextSpan(text: normalText),
              const TextSpan(text: ' '),
              TextSpan(text: linkText, style: linkStyle),
            ],
          ),
        ),
      ),
    );
  }
}
