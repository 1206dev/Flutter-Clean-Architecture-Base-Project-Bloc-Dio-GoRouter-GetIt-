import 'package:get_it/get_it.dart';

import '../network/dio_client.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Core
  getIt.registerLazySingleton<DioClient>(() => DioClient());

  // Register data sources, repositories, use cases, and blocs here
  _registerDataSources();
  _registerRepositories();
  _registerUseCases();
  _registerBlocs();
}

void _registerDataSources() {
  // Example:
  // getIt.registerLazySingleton<AuthRemoteDataSource>(
  //   () => AuthRemoteDataSourceImpl(getIt()),
  // );
}

void _registerRepositories() {
  // Example:
  // getIt.registerLazySingleton<AuthRepository>(
  //   () => AuthRepositoryImpl(getIt()),
  // );
}

void _registerUseCases() {
  // Example:
  // getIt.registerLazySingleton(() => LoginUseCase(getIt()));
}

void _registerBlocs() {
  // Example:
  // getIt.registerFactory(() => AuthBloc(getIt()));
}
