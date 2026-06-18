import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../errors/failures.dart';

// Use case with params
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

// Use case with no params
abstract class NoParamsUseCase<Type> {
  Future<Either<Failure, Type>> call();
}

// No params
class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
