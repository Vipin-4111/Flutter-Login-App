import 'package:get_it/get_it.dart';
import 'features/login/bloc/login_bloc.dart';
import 'features/login/repository/auth_repository.dart';
import 'features/login/repository/auth_repository_impl.dart';
import 'features/login/data_source/auth_remote_data_source.dart';
import 'features/login/network/auth_api_service.dart';

final sl = GetIt.instance;

void init() {
  // Bloc
  sl.registerFactory(() => LoginBloc(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );

  // Data Source
  sl.registerLazySingleton(
    () => AuthRemoteDataSource(sl()),
  );

  // API Service
  sl.registerLazySingleton(
    () => AuthApiService(),
  );
}