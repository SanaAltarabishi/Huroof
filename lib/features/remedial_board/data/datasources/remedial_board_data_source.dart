import '../models/task_model.dart';

abstract class RemedialBoardDataSource {
  Future<List<TaskModel>> getTasks(String childId);
}
