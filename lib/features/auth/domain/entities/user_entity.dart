import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String name;
  final DateTime createdAt;
  final List<String> childrenIds;

  const UserEntity({
    required this.id,
    required this.email,
    required this.name,
    required this.createdAt,
    this.childrenIds = const [],
  });

  @override
  List<Object?> get props => [id, email, name, createdAt, childrenIds];
}
