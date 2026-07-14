import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_app/features/auth/data/datasources/auth_remote_data_source.dart';

void main() {
  test('register sends only email and password to the backend', () async {
    final requests = <Map<String, dynamic>>[];
    final dio = Dio(BaseOptions(baseUrl: 'https://example.com'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          requests.add({
            'path': options.path,
            'data': options.data,
          });
          handler.resolve(
            Response(
              requestOptions: options,
              statusCode: 200,
              data: {'token': 'token', 'parent_id': '1'},
            ),
          );
        },
      ),
    );

    final dataSource = AuthRemoteDataSourceImpl(dio);

    await dataSource.register(
      email: 'parent@example.com',
      password: 'Abc12345',
    );

    expect(requests, hasLength(1));
    final requestData = requests.single['data'] as Map<String, dynamic>;
    expect(requestData, {
      'email': 'parent@example.com',
      'password': 'Abc12345',
    });
    expect(requestData.containsKey('password_confirmation'), isFalse);
  });
}
