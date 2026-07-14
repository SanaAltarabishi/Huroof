import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_app/core/error/exceptions.dart';
import 'package:kids_app/core/network/network_exceptions_mapper.dart';

void main() {
  group('auth error mapping', () {
    test('shows the real connection detail when the backend is unreachable', () {
      final error = DioException(
        requestOptions: RequestOptions(path: '/api/login/'),
        type: DioExceptionType.connectionError,
        message: 'SocketException: Failed host lookup',
      );

      final mapped = mapDioException(error);

      expect(mapped, isA<NetworkException>());
      expect((mapped as NetworkException).message, contains('SocketException'));
      expect((mapped as NetworkException).message, contains('تعذر الوصول إلى الخادم'));
    });

    test('shows the backend message when the server returns a validation error', () {
      final error = DioException(
        requestOptions: RequestOptions(path: '/api/login/'),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(path: '/api/login/'),
          statusCode: 400,
          data: {'message': 'اسم المستخدم أو كلمة المرور غير صحيحة'},
        ),
      );

      final mapped = mapDioException(error);

      expect(mapped, isA<ServerException>());
      expect((mapped as ServerException).message, 'اسم المستخدم أو كلمة المرور غير صحيحة');
    });
  });
}
