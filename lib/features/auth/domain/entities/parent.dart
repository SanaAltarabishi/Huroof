import 'package:equatable/equatable.dart';
import 'child.dart';

class Parent extends Equatable {
  final String id;
  final String token;
  final List<Child> children;
  const Parent({
    required this.id,
    required this.token,
    this.children = const [],
  });

  @override
  List<Object?> get props => [id, token, children];
}
