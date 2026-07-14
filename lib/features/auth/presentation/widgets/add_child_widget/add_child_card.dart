import 'package:flutter/material.dart';
import 'package:kids_app/features/auth/presentation/widgets/add_child_widget/age_section.dart';
import 'package:kids_app/features/auth/presentation/widgets/add_child_widget/section_row.dart';
import '../../../../../core/constants/app_texts.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../../core/widgets/primary_button.dart';
import 'avatar_picker.dart';

class AddChildCard extends StatelessWidget {
  final TextEditingController nameController;
  final double age;
  final String? selectedAvatar;
  final bool isLoading;
  final ValueChanged<double> onAgeChanged;
  final ValueChanged<String> onAvatarSelected;
  final VoidCallback onSubmit;
  const AddChildCard({
    super.key,
    required this.nameController,
    required this.age,
    required this.selectedAvatar,
    required this.isLoading,
    required this.onAgeChanged,
    required this.onAvatarSelected,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: AppColors.blackWithOpacity10,
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            textAlign: TextAlign.center,
            AppTexts.addChildPageTitle,
            style: AppTextStyles.h2Mob.copyWith(color: AppColors.secondary),
          ),
          const SizedBox(height: 18),
          SectionRow(
            icon: Icons.person_2_outlined,
            title: AppTexts.theAdventurersName,
          ),
          const SizedBox(height: 8),
          CustomTextField(
            // label: AppTexts.theAdventurersName,
            hintText: AppTexts.adventurerNameHint,
            controller: nameController,
            prefixIcon: Icons.badge_outlined,
          ),
          const SizedBox(height: 20),
          AgeSection(age: age, onAgeChanged: onAgeChanged),
          const SizedBox(height: 12),
          SectionRow(
            icon: Icons.face_6_outlined,
            title: AppTexts.chooseAvatarLabel,
          ),
          const SizedBox(height: 12),
          AvatarPicker(
            selectedCode: selectedAvatar,
            onSelected: onAvatarSelected,
          ),
          const SizedBox(height: 28),
          PrimaryButton(
            label: AppTexts.startAdventureLabel,
            icon: Icons.rocket_launch_outlined,
            isLoading: isLoading,
            onPressed: onSubmit,
          ),
        ],
      ),
    );
  }
}
