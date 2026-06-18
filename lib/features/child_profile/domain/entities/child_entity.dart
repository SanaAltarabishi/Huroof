import 'package:equatable/equatable.dart';

enum ChildGender { male, female }
enum ChildLevel { beginner, intermediate, advanced }

class ChildEntity extends Equatable {
  final String id;
  final String parentId;
  final String name;
  final int age;
  final ChildGender gender;
  final ChildLevel level;
  final String? avatarPath;
  final int totalPoints;
  final int totalStars;
  final DateTime createdAt;

  const ChildEntity({
    required this.id,
    required this.parentId,
    required this.name,
    required this.age,
    required this.gender,
    this.level = ChildLevel.beginner,
    this.avatarPath,
    this.totalPoints = 0,
    this.totalStars = 0,
    required this.createdAt,
  });

  ChildEntity copyWith({
    String? name,
    int? age,
    ChildGender? gender,
    ChildLevel? level,
    String? avatarPath,
    int? totalPoints,
    int? totalStars,
  }) {
    return ChildEntity(
      id: id,
      parentId: parentId,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      level: level ?? this.level,
      avatarPath: avatarPath ?? this.avatarPath,
      totalPoints: totalPoints ?? this.totalPoints,
      totalStars: totalStars ?? this.totalStars,
      createdAt: createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id, parentId, name, age, gender,
        level, avatarPath, totalPoints, totalStars, createdAt,
      ];
}
