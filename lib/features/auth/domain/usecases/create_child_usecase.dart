import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failure.dart';
import '../entities/child.dart';
import '../repositories/auth_repository.dart';

class CreateChildUseCase {
  final AuthRepository _repository;
  CreateChildUseCase(this._repository);

  Future<Either<Failure, Child>> call(CreateChildParams params) {
    return _repository.createChild(
      name: params.name,
      age: params.age,
      avatarCode: params.avatarCode,
    );
  }
}

//____________________________________________________________
class CreateChildParams extends Equatable {
  final String name;
  final int age;
  final String avatarCode;

  const CreateChildParams({
    required this.name,
    required this.age,
    required this.avatarCode,
  });

  @override
  List<Object> get props => [name, age, avatarCode];
}
