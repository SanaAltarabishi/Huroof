import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class LetterEntity extends Equatable {
  final String id;
  final String letter;          // "أ"
  final String name;            // "ألف"
  final String audioPath;       // "assets/audio/letters/alef.mp3"
  final String imagePath;       // "assets/images/asad.png"
  final String imageLabel;      // "أسد"
  final Color color;
  final int order;              // ترتيب الحرف في الأبجدية

  const LetterEntity({
    required this.id,
    required this.letter,
    required this.name,
    required this.audioPath,
    required this.imagePath,
    required this.imageLabel,
    required this.color,
    required this.order,
  });

  @override
  List<Object?> get props =>
      [id, letter, name, audioPath, imagePath, imageLabel, order];
}
