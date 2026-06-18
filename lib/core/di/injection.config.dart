// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:huroofi/core/network/api_client.dart' as _i85;
import 'package:huroofi/core/network/dio_client.dart' as _i1039;
import 'package:huroofi/core/network/network_info.dart' as _i83;
import 'package:huroofi/core/utils/audio_service.dart' as _i1001;
import 'package:huroofi/features/auth/data/datasources/auth_local_datasource.dart'
    as _i512;
import 'package:huroofi/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i808;
import 'package:huroofi/features/auth/data/repositories/auth_repository_impl.dart'
    as _i312;
import 'package:huroofi/features/auth/domain/repositories/auth_repository.dart'
    as _i929;
import 'package:huroofi/features/auth/domain/usecases/login_usecase.dart'
    as _i119;
import 'package:huroofi/features/auth/domain/usecases/register_usecase.dart'
    as _i160;
import 'package:huroofi/features/auth/presentation/bloc/auth_bloc.dart'
    as _i234;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i1001.AudioService>(() => _i1001.AudioService());
    gh.factory<_i512.AuthLocalDataSource>(
      () => _i512.AuthLocalDataSourceImpl(gh<_i558.FlutterSecureStorage>()),
    );
    gh.singleton<_i1039.DioClient>(
      () => _i1039.DioClient(gh<_i558.FlutterSecureStorage>()),
    );
    gh.singleton<_i85.ApiClient>(() => _i85.ApiClient(gh<_i1039.DioClient>()));
    gh.factory<_i83.NetworkInfo>(
      () => _i83.NetworkInfoImpl(gh<_i895.Connectivity>()),
    );
    gh.factory<_i808.AuthRemoteDataSource>(
      () => _i808.AuthRemoteDataSourceImpl(gh<_i85.ApiClient>()),
    );
    gh.factory<_i929.AuthRepository>(
      () => _i312.AuthRepositoryImpl(
        gh<_i808.AuthRemoteDataSource>(),
        gh<_i512.AuthLocalDataSource>(),
        gh<_i83.NetworkInfo>(),
      ),
    );
    gh.factory<_i119.LoginUseCase>(
      () => _i119.LoginUseCase(gh<_i929.AuthRepository>()),
    );
    gh.factory<_i160.RegisterUseCase>(
      () => _i160.RegisterUseCase(gh<_i929.AuthRepository>()),
    );
    gh.factory<_i234.AuthBloc>(
      () => _i234.AuthBloc(
        gh<_i119.LoginUseCase>(),
        gh<_i160.RegisterUseCase>(),
        gh<_i929.AuthRepository>(),
      ),
    );
    return this;
  }
}
