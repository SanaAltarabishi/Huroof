// import 'package:flutter/material.dart';
// import '../theme/app_colors.dart';
// import '../theme/app_text_styles.dart';

// class CustomTextField extends StatelessWidget {
//   const CustomTextField({
//     super.key,
//     this.label,
//     required this.controller,
//     this.obscureText = false,
//     this.keyboardType,
//     this.prefixIcon,
//     this.validator,
//     this.suffixIcon,
//     this.onSuffixIconPressed,
//     this.fontSize = 25,
//     this.hintText,
//   });

//   final String? label;
//   final TextEditingController controller;
//   final bool obscureText;
//   final TextInputType? keyboardType;
//   final IconData? prefixIcon;
//   final String? Function(String?)? validator;
//   final Widget? suffixIcon;
//   final VoidCallback? onSuffixIconPressed;
//   final double? fontSize;
//   final String? hintText;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (label != null)
//           Text(
//             label!,
//             style: AppTextStyles.bodyBold.copyWith(
//               color: AppColors.textPrimary,
//               fontSize: fontSize,
//             ),
//           ),
//         const SizedBox(height: 8),
//         TextFormField(
//           controller: controller,
//           obscureText: obscureText,
//           keyboardType: keyboardType,
//           style: AppTextStyles.bodyBold, //.copyWith(),
//           validator: validator,
//           decoration: InputDecoration(
//             hintText: hintText,
//             hintStyle: AppTextStyles.bodyRegular.copyWith(
//               color: AppColors.hintText,
//              // fontSize: 16,
//             ),
//             prefixIcon: prefixIcon != null
//                 ? Icon(prefixIcon, color: AppColors.secondary)
//                 : null,
//             suffixIcon: onSuffixIconPressed != null
//                 ? IconButton(
//                     icon: suffixIcon ?? const Icon(Icons.visibility),
//                     onPressed: onSuffixIconPressed,
//                     color: AppColors.secondary,
//                   )
//                 : null,
//             errorStyle: AppTextStyles.bodyRegular.copyWith(
//               color: AppColors.error,
//               fontSize: 14,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.label,
    required this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.prefixIcon,
    this.validator,
    this.suffixIcon,
    this.onSuffixIconPressed,
    this.hintText,
    this.isPassword = false,
  });

  final String? label;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final IconData? prefixIcon;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final VoidCallback? onSuffixIconPressed;
  final String? hintText;
  final bool isPassword;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        if (label != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              label!,
              style: AppTextStyles.pMob.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

        // TextField
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: AppTextStyles.pMob.copyWith(color: AppColors.textPrimary),
          validator: validator,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyles.pMob.copyWith(color: AppColors.hintText),
            filled: true,
            fillColor: AppColors.surfaceWhite,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 22,
            ),
            prefixIcon: prefixIcon != null
                ? Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Icon(
                      prefixIcon,
                      color: AppColors.secondary,
                      size: 20,
                    ),
                  )
                : null,
            suffixIcon: onSuffixIconPressed != null
                ? IconButton(
                    icon: Icon(
                      suffixIcon != null
                          ? (suffixIcon is Icon
                                ? (suffixIcon as Icon).icon
                                : Icons.visibility)
                          : Icons.visibility,
                      color: AppColors.secondary,
                    ),
                    onPressed: onSuffixIconPressed,
                    padding: const EdgeInsets.only(left: 12),
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.hintText, width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.hintText, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error, width: 2),
            ),
            errorStyle: AppTextStyles.pMob.copyWith(
              color: AppColors.error,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
