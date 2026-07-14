import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/auth/data/datasources/auth_data_source.dart';
import '../../features/auth/data/datasources/auth_mock_data_source.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/remedial_board/data/datasources/remedial_board_data_source.dart';
import '../../features/remedial_board/data/datasources/remedial_board_mock_data_source.dart';
import '../../features/remedial_board/data/datasources/remedial_board_remote_data_source.dart';
import '../../features/remedial_board/data/repositories/remedial_board_repository_impl.dart';
import '../../features/remedial_board/domain/repositories/remedial_board_repository.dart';
import '../../features/remedial_board/domain/usecases/get_tasks_usecase.dart';
import '../../features/remedial_board/presentation/bloc/remedial_board_bloc.dart';
import '../network/dio_client.dart';
import '../session/session_manager.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/register_parent_usecase.dart';
import '../../features/auth/domain/usecases/login_parent_usecase.dart';
import '../../features/auth/domain/usecases/create_child_usecase.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  // ---------------- Core ----------------
  final prefs = await SharedPreferences.getInstance();

  sl.registerLazySingleton<SharedPreferences>(() => prefs);

  sl.registerLazySingleton<SessionManager>(() => SessionManager(sl()));
  sl.registerLazySingleton<DioClient>(() => DioClient(sl()));

  sl.registerLazySingleton<Dio>(() => sl<DioClient>().client);
  // ---------------- Feature: Auth ----------------

  //mock :
  sl.registerLazySingleton<AuthDataSource>(() => AuthMockDataSource());
  //production :
  // sl.registerLazySingleton<AuthDataSource>(
  //   () => AuthRemoteDataSource(sl<Dio>()),
  // );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(authDataSource: sl(), sessionManager: sl()),
  );
  sl.registerLazySingleton(() => RegisterParentUseCase(sl()));
  sl.registerLazySingleton(() => LoginParentUseCase(sl()));
  sl.registerLazySingleton(() => CreateChildUseCase(sl()));

  sl.registerLazySingleton(
    () => AuthCubit(
      registerParentUseCase: sl(),
      loginParentUseCase: sl(),
      createChildUseCase: sl(),
      sessionManager: sl(),
    ),
  );

  //____________________________________________________________________

  // ── DataSource ─────────────────────────────────
  //mock :
  sl.registerLazySingleton<RemedialBoardDataSource>(
    () => RemedialBoardMockDataSource(),
  );
  //production :

  // sl.registerLazySingleton<RemedialBoardDataSource>(
  //   () => RemedialBoardRemoteDataSource(sl<Dio>()),
  // );

  // ── Repository ─────────────────────────────────
  sl.registerLazySingleton<RemedialBoardRepository>(
    () => RemedialBoardRepositoryImpl(sl<RemedialBoardDataSource>()),
  );

  // ── UseCase ────────────────────────────────────
  sl.registerLazySingleton<GetTasksUseCase>(
    () => GetTasksUseCase(sl<RemedialBoardRepository>()),
  );

  // ── BLoC — factory عشان كل صفحة instance جديد ─
  sl.registerFactory<RemedialBoardBloc>(
    () => RemedialBoardBloc(getTasksUseCase: sl<GetTasksUseCase>()),
  );
}
