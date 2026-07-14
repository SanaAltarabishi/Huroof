import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_app/core/constants/app_texts.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/custom_appBar.dart';
import '../../../../core/widgets/secondary_action_button.dart';
import '../../domain/entities/child.dart';
import '../../domain/entities/parent.dart';
import '../widgets/parental_gate_widgets/child_profile_card.dart';
import '../widgets/parental_gate_widgets/parents_challenge_card.dart';

class ParentalGatePage extends StatefulWidget {
  final Parent parent;
  const ParentalGatePage({super.key, required this.parent});

  @override
  State<ParentalGatePage> createState() => _ParentalGatePageState();
}

class _ParentalGatePageState extends State<ParentalGatePage> {
  Child? selectedChild;
  bool isParentVerified = false;

  void _startSensoryJourney(BuildContext context, Child child) {
    context.go(
      AppRoutes.remedialBoard,
      //extra: child.id
      extra: (childId: child.id, avatarCode: child.avatarCode),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leadingWidget: const Icon(
          Icons.shield_outlined,
          color: AppColors.secondary,
          size: 24,
        ),
      ),
      backgroundColor: AppColors.gradientEnd,
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 30,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //   SizedBox(height: 30),
                  //  كارت تحدي الأهل
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: ParentsChallengeCard(
                      isVerified: isParentVerified,
                      onVerificationSuccess: () {
                        setState(() {
                          isParentVerified = true;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                  // نصوص الترحيب والتوجيه (موجهة للأهل)
                  Text(
                    'مرحباً بك!',
                    style: AppTextStyles.h2Mob.copyWith(
                      color: AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'يرجى اختيار ملف الطفل للمتابعة إلى لوحة التعلم',
                    style: AppTextStyles.pMob.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),

                  // قائمة الأطفال
                  // In the parent widget
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.parent.children.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final child = widget.parent.children[index];
                      final isSelected = selectedChild?.id == child.id;

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: ChildProfileCard(
                          child: child,
                          isSelected: isSelected,
                          isLocked: !isParentVerified,
                          onTap: () {
                            // This will only be called if not locked
                            setState(() {
                              selectedChild = child;
                            });
                          },
                          // Add a new callback for when locked
                          onLockedTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('يرجى حل تحدي الأهل أولاً 👆'),
                                backgroundColor: AppColors.error,
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 40),

                  // زر البدء
                  SecondaryActionButton(
                    label: AppTexts.letusBeginTheJourneyOfTheSenses,
                    icon: Icons.rocket_launch_outlined,
                    isLoading: false,
                    onPressed: (isParentVerified && selectedChild != null)
                        ? () => _startSensoryJourney(context, selectedChild!)
                        : null,
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
