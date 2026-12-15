import 'package:get_it/get_it.dart';

import '../../features/splash/data/app_config_repository.dart';
import '../../features/splash/presentation/view_model/app_config_cubit.dart';
import '../network/api_client.dart';
import '../network/socket_client.dart';

/// Service locator. Repositories and clients are lazy singletons.
final GetIt sl = GetIt.instance;

void configureDependencies() {
  sl
    ..registerLazySingleton<ApiClient>(ApiClient.new)
    ..registerLazySingleton<SocketClient>(SocketClient.new, dispose: (client) => client.dispose())
    ..registerLazySingleton<AppConfigRepository>(AppConfigRepository.new)
    ..registerLazySingleton<AppConfigCubit>(() => AppConfigCubit(sl()), dispose: (cubit) => cubit.close());
}
