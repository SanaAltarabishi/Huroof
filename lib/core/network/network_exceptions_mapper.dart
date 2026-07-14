import 'package:dio/dio.dart';
import '../error/exceptions.dart';

String _extractDioMessage(DioException error) {
  final detail = error.message?.trim();
  if (detail != null && detail.isNotEmpty) {
    return detail;
  }
  return 'تعذر الوصول إلى الخادم حالياً';
}

//__________________________________________________________________
String _extractServerMessage(DioException error) {
  final data = error.response?.data;

  if (data is Map) {
    for (final key in ['message', 'error', 'detail', 'errors']) {
      final value = data[key];
      if (value is String && value.trim().isNotEmpty) {
        return value.trim();
      }
      if (value is List && value.isNotEmpty) {
        return value.join(', ');
      }
      if (value is Map && value.isNotEmpty) {
        return value.values.whereType<String>().join(', ');
      }
    }
  }

  if (data is String && data.trim().isNotEmpty) {
    return data.trim();
  }

  return _extractDioMessage(error);
}
//__________________________________________________________________

Exception mapDioException(DioException error) {
  if (error.type == DioExceptionType.connectionTimeout ||
      error.type == DioExceptionType.receiveTimeout ||
      error.type == DioExceptionType.connectionError) {
    // final detail = _extractDioMessage(error);
    return NetworkException(
      'تعذر الوصول إلى الخادم',
    ); // ${_extractDioMessage(error)}');
  }

  final statusCode = error.response?.statusCode;

  if (statusCode == 401) {
    return SessionExpiredException();
  }

  final serverMessage = _extractServerMessage(error);

  if (serverMessage.isNotEmpty) {
    return ServerException(serverMessage);
  }

  return ServerException(
    'تعذر الوصول إلى الخادم', // ${_extractDioMessage(error)}',
  );
}
