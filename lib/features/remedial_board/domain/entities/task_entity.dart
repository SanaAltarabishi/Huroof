import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class TaskEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String type; // 'sound_box', 'trace', 'story', 'search'
  final String tagText;
  final Color bgColor;
  final bool isLocked;

  const TaskEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.tagText,
    required this.bgColor,
    required this.isLocked,
  });

  @override
  List<Object?> get props => [id, title, type, isLocked];
}
