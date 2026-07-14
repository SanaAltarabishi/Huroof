import 'dart:math';
import 'package:flutter/material.dart';
import 'package:kids_app/core/constants/app_texts.dart';
import '../../../../../core/constants/app_fonts.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class ParentsChallengeCard extends StatefulWidget {
  final bool isVerified;
  final VoidCallback onVerificationSuccess;

  const ParentsChallengeCard({
    super.key,
    required this.isVerified,
    required this.onVerificationSuccess,
  });

  @override
  State<ParentsChallengeCard> createState() => _ParentsChallengeCardState();
}

class _ParentsChallengeCardState extends State<ParentsChallengeCard> {
  late int num1;
  late int num2;
  late int correctAnswer;
  late List<int> options;

  final List<Color> _buttonColors = [
    AppColors.puprpleText,
    AppColors.yellowBg,
    AppColors.lightPurpleBg,
  ];

  @override
  void initState() {
    super.initState();
    _generateRandomChallenge();
  }

  void _generateRandomChallenge() {
    final random = Random();
    num1 = random.nextInt(6) + 1;
    num2 = random.nextInt(5) + 1;
    correctAnswer = num1 + num2;

    int wrong1 = correctAnswer + (random.nextBool() ? 2 : -2);
    int wrong2 = correctAnswer + (random.nextBool() ? 1 : -1);

    if (wrong1 == correctAnswer) wrong1 += 3;
    if (wrong2 == correctAnswer || wrong2 == wrong1) wrong2 += 4;

    options = [correctAnswer, wrong1, wrong2]..shuffle();
  }

  void _handleOptionTap(int option) {
    if (option == correctAnswer) {
      widget.onVerificationSuccess();
    } else {
      setState(_generateRandomChallenge);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppTexts.incorrectAnswerPleaseTryAgain),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32.0),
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
      child: AnimatedCrossFade(
        duration: const Duration(milliseconds: 400),
        firstChild: _buildChallengeState(),
        secondChild: _buildSuccessState(),
        crossFadeState: widget.isVerified
            ? CrossFadeState.showSecond
            : CrossFadeState.showFirst,
        firstCurve: Curves.easeOut,
        secondCurve: Curves.easeIn,
        sizeCurve: Curves.easeInOut,
      ),
    );
  }

  Widget _buildSuccessState() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.check_circle,
            color: AppColors.primary,
            size: 32,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppTexts.verificationSuccessfulSelectTheChildSFile,
              style: AppTextStyles.pMob.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeState() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildBadge(AppTexts.parentsGate),
        const SizedBox(height: 16),
        Text(
          AppTexts.rapidIntelligenceChallenge,
          style: AppTextStyles.pMob.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 16),
        _buildMathEquation(),
        const SizedBox(height: 16),
        _buildOptionsRow(),
        const SizedBox(height: 16),
        Text(
          AppTexts.verifyThatYouAreAnAdultToContinue,
          style: AppTextStyles.p.copyWith(color: AppColors.textPrimary),
        ),
      ],
    );
  }

  Widget _buildBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.surfaceWhite,
          fontSize: 16,
          fontFamily: AppFonts.readexPro,
          fontWeight: FontWeight.w400,
          height: 1.50,
        ),
      ),
    );
  }

  Widget _buildMathEquation() {
    return Text(
      '$num1 + $num2 = ؟',
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 48,
        fontFamily: AppFonts.readexPro,
        fontWeight: FontWeight.w800,
        height: 1.25,
        letterSpacing: 2.40,
      ),
    );
  }

  Widget _buildOptionsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(options.length, (index) {
        final option = options[index];
        final btnBg = _buttonColors[index];

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: InkWell(
            onTap: () => _handleOptionTap(option),
            borderRadius: BorderRadius.circular(24),
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: btnBg,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x19904D00),
                    blurRadius: 16,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                '$option',
                style: const TextStyle(
                  color: AppColors.surfaceWhite,
                  fontSize: 24,
                  fontFamily: AppFonts.readexPro,
                  fontWeight: FontWeight.w700,
                  height: 1.33,
                  letterSpacing: 0.96,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
