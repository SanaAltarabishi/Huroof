import 'package:flutter/material.dart';
import 'package:kids_app/features/auth/presentation/widgets/add_child_widget/section_row.dart';
import '../../../../../core/constants/app_texts.dart';
import '../../../../../core/theme/app_colors.dart';

class AgeSection extends StatelessWidget {
  const AgeSection({super.key, required this.age, required this.onAgeChanged});

  final double age;
  final ValueChanged<double> onAgeChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionRow(
          icon: Icons.cake_outlined,
          title:
              '${AppTexts.ageLabelPrefix}${age.round()} ${AppTexts.yearsSuffix}',
        ),
        SizedBox(height: 10),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 10,
            activeTrackColor: AppColors.secondary,
            inactiveTrackColor: AppColors.progressTrack,
            thumbColor: AppColors.secondary,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
            overlayShape: SliderComponentShape.noOverlay,
            valueIndicatorColor: AppColors.secondary,
            valueIndicatorTextStyle: const TextStyle(
              color: AppColors.surfaceWhite,
              fontWeight: FontWeight.bold,
            ),
          ),
          child: Slider(
            value: age,
            min: 3,
            max: 10,
            divisions: 7,
            activeColor: AppColors.secondary,
            label: '${age.round()}',
            onChanged: onAgeChanged,
          ),
        ),
      ],
    );
  }
}
