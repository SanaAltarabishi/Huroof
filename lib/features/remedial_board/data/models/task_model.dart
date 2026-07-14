import 'package:flutter/material.dart';
import '../../domain/entities/task_entity.dart';

class TaskModel extends TaskEntity {
  const TaskModel({
    required super.id,
    required super.title,
    required super.description,
    required super.type,
    required super.tagText,
    required super.bgColor,
    required super.isLocked,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['task_id'] ?? '',
      title: json['task_title'] ?? '',
      description: json['task_description'] ?? '',
      type: json['task_type'] ?? '',
      tagText: json['tag_text'] ?? '',
      bgColor: Color(
        int.parse(
          (json['bg_color'] as String).replaceFirst('0x', ''),
          radix: 16,
        ),
      ),
      isLocked: json['is_locked'] ?? false,
    );
  }
}
