import 'package:dio/dio.dart';
import '../session/session_manager.dart';
import 'api_endpoints.dart';

class DioClient {
  DioClient(this._sessionManager) {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = _sessionManager.token;
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (DioException error, handler) async {
          if (error.response?.statusCode == 401) {
            // الباك اكتشف انتهاء الجلسة - ما في مسار Refresh، فمنسجل خروج فوري
            await _sessionManager.forceLogoutDueToSessionExpiry();
          }
          handler.next(error);
        },
      ),
    );
  }

  final SessionManager _sessionManager;
  late final Dio _dio;

  Dio get client => _dio;
}
