import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failure.dart';
import '../entities/parent.dart';
import '../repositories/auth_repository.dart';

class LoginParentUseCase {
  LoginParentUseCase(this._repository);
  final AuthRepository _repository;

  Future<Either<Failure, Parent>> call(LoginParams params) {
    return _repository.loginParent(
      email: params.email,
      password: params.password,
    );
  }
}

//_____________________________________________
class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}
