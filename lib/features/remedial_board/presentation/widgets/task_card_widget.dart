import 'package:flutter/material.dart';
import 'package:kids_app/core/constants/app_fonts.dart';
import 'package:kids_app/core/theme/app_colors.dart';
import 'package:kids_app/core/theme/app_text_styles.dart';
import '../../domain/entities/task_entity.dart';

class TaskCardWidget extends StatelessWidget {
  final TaskEntity task;
  final VoidCallback onTap;

  const TaskCardWidget({super.key, required this.task, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        padding: const EdgeInsets.all(32.0),
        margin: EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: AppColors.blackWithOpacity10,
              blurRadius: 10,
              offset: Offset(0, 15),
              spreadRadius: 0,
            ),
            BoxShadow(
              color: task.bgColor,
              blurRadius: 0,
              offset: Offset(0, 8),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Opacity(
          opacity: task.isLocked ? 0.6 : 1.0,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // (مطابقة لأبعاد فيجما 128x128) container of the icon
              Container(
                width: 128,
                height: 128,
                decoration: BoxDecoration(
                  color: task.bgColor,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Icon(
                  _getIconForType(task.type),
                  color: AppColors.surfaceWhite,
                  size: 56,
                ),
              ),
              const SizedBox(height: 24),

              // عنوان المهمة
              Text(
                task.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: AppFonts.readexPro,
                  fontWeight: FontWeight.w700,
                  height: 1.33,
                  color: task.bgColor,
                ),
              ),
              const SizedBox(height: 12),

              // وصف المهمة
              Text(
                task.description,
                textAlign: TextAlign.center,
                style: AppTextStyles.pMob.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),

              //  Tag  (Pill Shape)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: task.bgColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Text(
                  task.tagText,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: AppFonts.readexPro,
                    fontWeight: FontWeight.w400,
                    height: 1.50,
                    color: task.bgColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'story':
        return Icons.menu_book_rounded;
      case 'sound_box':
        return Icons.music_note_rounded;
      case 'trace':
        return Icons.gesture_rounded;
      default:
        return Icons.extension_rounded;
    }
  }
}
