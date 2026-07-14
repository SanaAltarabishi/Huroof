import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/task_entity.dart';

abstract class RemedialBoardRepository {
  Future<Either<Failure, List<TaskEntity>>> getTasks({required String childId});
}
