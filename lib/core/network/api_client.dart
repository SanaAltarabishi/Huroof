import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
//import '../errors/exceptions.dart';
import '../errors/failures.dart';
import 'dio_client.dart';

@singleton
class ApiClient {
  final DioClient _dioClient;

  ApiClient(this._dioClient);

  Future<Either<Failure, T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic) fromJson,
  }) async {
    return _execute(
      () => _dioClient.dio.get(path, queryParameters: queryParameters),
      fromJson,
    );
  }

  Future<Either<Failure, T>> post<T>(
    String path, {
    dynamic data,
    required T Function(dynamic) fromJson,
  }) async {
    return _execute(
      () => _dioClient.dio.post(path, data: data),
      fromJson,
    );
  }

  Future<Either<Failure, T>> put<T>(
    String path, {
    dynamic data,
    required T Function(dynamic) fromJson,
  }) async {
    return _execute(
      () => _dioClient.dio.put(path, data: data),
      fromJson,
    );
  }

  Future<Either<Failure, T>> delete<T>(
    String path, {
    required T Function(dynamic) fromJson,
  }) async {
    return _execute(
      () => _dioClient.dio.delete(path),
      fromJson,
    );
  }

  Future<Either<Failure, T>> _execute<T>(
    Future<Response> Function() request,
    T Function(dynamic) fromJson,
  ) async {
    try {
      final response = await request();
      return Right(fromJson(response.data));
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  Failure _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return const NetworkFailure(message: 'Connection timeout');
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final message = e.response?.data?['message'] ?? 'Server error';
        if (statusCode == 401) return const UnauthorizedFailure();
        if (statusCode == 404) return const NotFoundFailure();
        return ServerFailure(message: message, statusCode: statusCode);
      default:
        return ServerFailure(message: e.message ?? 'Unknown error');
    }
  }
}
