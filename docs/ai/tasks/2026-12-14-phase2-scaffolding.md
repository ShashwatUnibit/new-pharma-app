# Phase 2: Architecture scaffolding (Bloc + MVVM base, no visible change)

**What:** DI, typed network layer, event-bus stream and Bloc core, with legacy GetX code delegating to them.

**Files**
- `pubspec.yaml`: `flutter_bloc`, `equatable`, `get_it` (Cubits, state equality, DI per plan §3); dev `bloc_test`, `mocktail` (Cubit tests).
- `lib/core/di/injector.dart`: `sl`, `configureDependencies()` (ApiClient, SocketClient lazy singletons).
- `lib/core/network/api_client.dart`: owns Dio, headers, encryption. `send<T>()` → `Result<T>`; `sendRaw()` returns the old response map. `result.dart`, `app_failure.dart` (Network/Server/Unauthorized/Unknown).
- `lib/core/api/call.api.dart`: `ApiCall` statics now delegate to `ApiClient` (same signatures); global `dio` var removed (unused elsewhere).
- `lib/core/network/socket_client.dart` + `lib/services/socket_service.dart`: GetX `SocketService` is now an adapter over `SocketClient` streams.
- `lib/core/bloc/`: `ViewStatus`, `AppBlocObserver` (type names only, debug only), `AppBlocScope` (root providers; empty until slices add Cubits).
- `lib/main.dart`: `configureDependencies()` + observer before `ApiCall.configureDio()`; `AppBlocScope` wraps `GetMaterialApp.router`.
- `test/core/network/api_client_test.dart`; deleted template `test/widget_test.dart` (counter test, always failed).

**Decisions**
- `configureDependencies()` runs before `configureDio()` (ApiCall needs the client registered).
- 401 → `onUnauthorized` (= `ApiCall.forceLogout`) only for GET, same as before.
- Error logs now print method, path, Dio error type and status only, not response bodies (may hold health data).
- `AppBlocScope` instead of a bare `MultiBlocProvider`: it asserts on an empty list.

**Verification**
- `flutter analyze` on changed paths: clean; whole project 600 issues (unchanged).
- `flutter test`: 9 passed. Not run on a device.

**Follow-ups**
- Smoke-run the app once (login, any GET/POST screen) to confirm API calls behave as before.
