import 'package:equatable/equatable.dart';

class Child extends Equatable {
  final String id;
  final String name;
  final int age;
  final String avatarCode; // مثال: Avatar_5

  const Child({
    required this.id,
    required this.name,
    required this.age,
    required this.avatarCode,
  });

  @override
  List<Object?> get props => [id, name, age, avatarCode];
}
