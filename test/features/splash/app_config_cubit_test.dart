import 'package:bloc_test/bloc_test.dart';
import 'package:drHeals/core/network/app_failure.dart';
import 'package:drHeals/core/network/result.dart';
import 'package:drHeals/data/models/appSetting.model.dart';
import 'package:drHeals/features/splash/data/app_config_repository.dart';
import 'package:drHeals/features/splash/presentation/view_model/app_config_cubit.dart';
import 'package:drHeals/features/splash/presentation/view_model/app_config_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AppConfigRepository {}

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  void answer(Result<Config> result) => when(repository.fetchConfig).thenAnswer((_) async => result);

  Matcher hasStatus(AppConfigStatus status) => isA<AppConfigState>().having((s) => s.status, 'status', status);

  blocTest<AppConfigCubit, AppConfigState>(
    'is ready when no flag is set',
    setUp: () => answer(Success(Config())),
    build: () => AppConfigCubit(repository),
    act: (cubit) => cubit.load(),
    skip: 1,
    expect: () => [hasStatus(AppConfigStatus.ready)],
  );

  blocTest<AppConfigCubit, AppConfigState>(
    'maintenance wins over force update',
    setUp: () => answer(Success(Config(maintenanceMode: true, forceUpdate: true))),
    build: () => AppConfigCubit(repository),
    act: (cubit) => cubit.load(),
    skip: 1,
    expect: () => [hasStatus(AppConfigStatus.maintenance)],
  );

  blocTest<AppConfigCubit, AppConfigState>(
    'requires an update when the flag is set',
    setUp: () => answer(Success(Config(forceUpdate: true))),
    build: () => AppConfigCubit(repository),
    act: (cubit) => cubit.load(),
    skip: 1,
    expect: () => [hasStatus(AppConfigStatus.forceUpdate)],
  );

  blocTest<AppConfigCubit, AppConfigState>(
    'fails, then Retry goes through loading to ready',
    setUp: () => answer(const Failure(NetworkFailure())),
    build: () => AppConfigCubit(repository),
    act: (cubit) async {
      await cubit.load();
      answer(Success(Config()));
      await cubit.load();
    },
    skip: 1,
    expect: () => [hasStatus(AppConfigStatus.failure), hasStatus(AppConfigStatus.loading), hasStatus(AppConfigStatus.ready)],
  );

  testWidgets('maintenance re-checks every 60 s and survives a failed check', (tester) async {
    answer(Success(Config(maintenanceMode: true)));
    final cubit = AppConfigCubit(repository);
    await cubit.load();

    answer(const Failure(NetworkFailure()));
    await tester.pump(AppConfigCubit.maintenanceRetryInterval);
    expect(cubit.state.status, AppConfigStatus.maintenance);

    answer(Success(Config()));
    await tester.pump(AppConfigCubit.maintenanceRetryInterval);
    expect(cubit.state.status, AppConfigStatus.ready);
    verify(repository.fetchConfig).called(3);
  });
}
