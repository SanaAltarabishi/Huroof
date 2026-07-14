import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failure.dart';
import '../entities/parent.dart';
import '../repositories/auth_repository.dart';

class RegisterParentUseCase {
  RegisterParentUseCase(this._repository);
  final AuthRepository _repository;

  Future<Either<Failure, Parent>> call(RegisterParms params) {
    return _repository.registerParent(
      email: params.email,
      password: params.password,
    );
  }
}

//_______________________________
class RegisterParms extends Equatable {
  final String email;
  final String password;

  const RegisterParms({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}
