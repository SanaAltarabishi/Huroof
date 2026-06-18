import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import '../network/dio_client.dart';
import '../network/api_client.dart';
import '../network/network_info.dart';

final getIt = GetIt.instance;

//injectable_generator
// run this: flutter pub run build_runner build --delete-conflicting-outputs

@InjectableInit()
Future<void> configureDependencies() async {
  // Manual singletons (ليسوا injectable تلقائياً)
  getIt.registerSingleton<FlutterSecureStorage>(
    const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    ),
  );

  getIt.registerSingleton<Connectivity>(Connectivity());

  // DioClient يعتمد على FlutterSecureStorage
  getIt.registerSingleton<DioClient>(
    DioClient(getIt<FlutterSecureStorage>()),
  );

  // ApiClient يعتمد على DioClient
  getIt.registerSingleton<ApiClient>(
    ApiClient(getIt<DioClient>()),
  );

  // NetworkInfo
  getIt.registerSingleton<NetworkInfo>(
    NetworkInfoImpl(getIt<Connectivity>()),
  );
}
