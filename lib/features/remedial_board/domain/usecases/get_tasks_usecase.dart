import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failure.dart';
import '../entities/task_entity.dart';
import '../repositories/remedial_board_repository.dart';

class GetTasksUseCase {
  final RemedialBoardRepository _repository;

  GetTasksUseCase(this._repository);

  Future<Either<Failure, List<TaskEntity>>> call(GetTasksParams params) {
    return _repository.getTasks(childId: params.childId);
  }
}

//____________________________________________________________
class GetTasksParams extends Equatable {
  final String childId;

  const GetTasksParams({required this.childId});

  @override
  List<Object?> get props => [childId];
}
