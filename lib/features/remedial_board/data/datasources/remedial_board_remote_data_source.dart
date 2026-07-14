import 'package:dio/dio.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/network_exceptions_mapper.dart';
import '../models/task_model.dart';
import 'remedial_board_data_source.dart';

class RemedialBoardRemoteDataSource implements RemedialBoardDataSource {
  RemedialBoardRemoteDataSource(this._dio);

  final Dio _dio;

  @override
  Future<List<TaskModel>> getTasks(String childId) async {
    try {
      final response = await _dio.get(ApiEndpoints.childDashboard(childId));

      final tasks = response.data['tasks'] as List;

      return tasks
          .map((e) => TaskModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
