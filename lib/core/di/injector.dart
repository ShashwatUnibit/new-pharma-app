import 'package:get_it/get_it.dart';

import '../network/api_client.dart';
import '../network/socket_client.dart';

/// Service locator. Repositories and clients are lazy singletons.
final GetIt sl = GetIt.instance;

void configureDependencies() {
  sl
    ..registerLazySingleton<ApiClient>(ApiClient.new)
    ..registerLazySingleton<SocketClient>(SocketClient.new, dispose: (client) => client.dispose());
}
