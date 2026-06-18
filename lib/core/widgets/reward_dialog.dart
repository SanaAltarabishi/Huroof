import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../constants/asset_constants.dart';
import '../theme/app_colors.dart';
import 'app_button.dart';

class RewardDialog extends StatelessWidget {
  final String title;
  final String subtitle;
  final int stars;
  final VoidCallback onNext;
  final VoidCallback? onReplay;

  const RewardDialog({
    super.key,
    required this.title,
    required this.subtitle,
    required this.stars,
    required this.onNext,
    this.onReplay,
  });

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String subtitle,
    required int stars,
    required VoidCallback onNext,
    VoidCallback? onReplay,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => RewardDialog(
        title: title,
        subtitle: subtitle,
        stars: stars,
        onNext: onNext,
        onReplay: onReplay,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
              AssetConstants.animStars,
              width: 160,
              repeat: false,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 18,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            // Stars
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (i) => Text(
                  i < stars ? '⭐' : '☆',
                  style: const TextStyle(fontSize: 40),
                ),
              ),
            ),
            const SizedBox(height: 24),
            AppButton(label: 'Next ✨',), //onNext: onNext),
            if (onReplay != null) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: onReplay,
                child: const Text(
                  'Play Again 🔄',
                  style: TextStyle(fontSize: 18, color: AppColors.textSecondary),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
