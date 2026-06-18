import 'package:equatable/equatable.dart';

enum RewardType { badge, character, sticker }

class RewardEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String imagePath;
  final RewardType type;
  final int pointsRequired;
  final bool isUnlocked;

  const RewardEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.type,
    required this.pointsRequired,
    this.isUnlocked = false,
  });

  @override
  List<Object?> get props =>
      [id, title, description, imagePath, type, pointsRequired, isUnlocked];
}
