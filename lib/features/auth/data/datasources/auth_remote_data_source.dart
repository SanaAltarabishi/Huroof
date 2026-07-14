import 'package:dio/dio.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/network_exceptions_mapper.dart';
import '../models/child_model.dart';
import '../models/parent_model.dart';
import 'auth_data_source.dart';

class AuthRemoteDataSource implements AuthDataSource {
  AuthRemoteDataSource(this._dio);

  final Dio _dio;

  @override
  Future<ParentModel> register({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.register,
        data: {'email': email, 'password': password},
      );

      return ParentModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<ParentModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );

      return ParentModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<ChildModel> createChild({
    required String name,
    required int age,
    required String avatarCode,
  }) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.createChild,
        data: {'name': name, 'age': age, 'avatar_code': avatarCode},
      );

      return ChildModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
