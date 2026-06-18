import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
  Future<UserModel> register({required String name, required String email, required String password});
  Future<void> logout();
  Future<void> forgotPassword(String email);
}

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSourceImpl(this._apiClient);

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final result = await _apiClient.post(
      ApiConstants.login,
      data: {'email': email, 'password': password},
      fromJson: (json) => UserModel.fromJson(json['user']),
    );
    return result.fold(
      (failure) => throw ServerException(message: failure.message),
      (user) => user,
    );
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final result = await _apiClient.post(
      ApiConstants.register,
      data: {'name': name, 'email': email, 'password': password},
      fromJson: (json) => UserModel.fromJson(json['user']),
    );
    return result.fold(
      (failure) => throw ServerException(message: failure.message),
      (user) => user,
    );
  }

  @override
  Future<void> logout() async {
    await _apiClient.post(
      ApiConstants.logout,
      fromJson: (_) => null,
    );
  }

  @override
  Future<void> forgotPassword(String email) async {
    await _apiClient.post(
      ApiConstants.forgotPassword,
      data: {'email': email},
      fromJson: (_) => null,
    );
  }
}
