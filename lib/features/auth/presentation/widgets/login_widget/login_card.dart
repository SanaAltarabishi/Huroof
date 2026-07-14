import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_texts.dart';
import '../../../../../core/routes/app_routes.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../../core/widgets/primary_button.dart';
import '../auth_redirect_text.dart';

class LoginCard extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isPasswordVisible;
  final VoidCallback onPasswordVisibilityChanged;
  final String? Function(String?) validateEmail;
  final String? Function(String?) validatePassword;
  final VoidCallback onSubmit;
  final bool isLoading;
  const LoginCard({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.isPasswordVisible,
    required this.onPasswordVisibilityChanged,
    required this.validateEmail,
    required this.validatePassword,
    required this.onSubmit,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(40),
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
          CustomTextField(
            label: AppTexts.emailLabel,
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icons.email_outlined,
            validator: validateEmail,
            hintText: AppTexts.emailHintText,
          ),
          const SizedBox(height: 24),

          CustomTextField(
            label: AppTexts.passwordLabel,
            controller: passwordController,
            obscureText: !isPasswordVisible,
            prefixIcon: Icons.lock_outline,
            validator: validatePassword,
            hintText: AppTexts.passwordHintText,
            suffixIcon: Icon(
              isPasswordVisible ? Icons.visibility : Icons.visibility_off,
            ),
            onSuffixIconPressed: onPasswordVisibilityChanged,
          ),
          const SizedBox(height: 32),

          //  الزر
          PrimaryButton(
            label: AppTexts.loginLabel,
            icon: Icons.rocket_launch_outlined,
            isLoading: isLoading,
            onPressed: onSubmit,
          ),
          const SizedBox(height: 24),

          // divider
          Row(
            children: [
              const Expanded(
                child: Divider(thickness: 1, color: AppColors.divider),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  AppTexts.or,
                  style: AppTextStyles.pMob.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const Expanded(
                child: Divider(thickness: 1, color: AppColors.divider),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // رابط التحويل
          AuthRedirectText(
            normalText: AppTexts.dontHaveAccount,
            linkText: AppTexts.creatNewAccount,
            linkColor: AppColors.secondary,
            onLinkPressed: () => context.go(AppRoutes.register),
          ),
        ],
      ),
    );
  }
}
