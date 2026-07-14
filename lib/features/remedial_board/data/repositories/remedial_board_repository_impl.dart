import 'package:dartz/dartz.dart';
import '../../../../core/error/exception_mapper.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/remedial_board_repository.dart';
import '../datasources/remedial_board_data_source.dart';

class RemedialBoardRepositoryImpl implements RemedialBoardRepository {
  final RemedialBoardDataSource _dataSource;

  RemedialBoardRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasks({
    required String childId,
  }) async {
    try {
      final tasks = await _dataSource.getTasks(childId);
      return Right(tasks);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }
}
