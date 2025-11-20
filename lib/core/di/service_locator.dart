import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:kota_app/core/utils/api_server.dart';
import 'package:kota_app/features/create_meal/data/repos/home_repo_impl.dart';

final GetIt getIt = GetIt.instance;

void setupLocator() {
  // Register Dio
  getIt.registerLazySingleton<Dio>(() => Dio());

  // ApiService depends on Dio
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt<Dio>()));

  // HomeRepo implementation
  getIt.registerLazySingleton<HomeRepoImpl>(
    () => HomeRepoImpl(getIt<ApiService>()),
  );
}
