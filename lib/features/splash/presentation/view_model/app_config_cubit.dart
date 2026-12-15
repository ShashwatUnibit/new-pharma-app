import 'dart:async';

import 'package:drHeals/core/network/result.dart';
import 'package:drHeals/data/models/appSetting.model.dart';
import 'package:drHeals/features/splash/data/app_config_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app_config_state.dart';

/// App-scoped: decides whether the app may start, is under maintenance or must be updated.
class AppConfigCubit extends Cubit<AppConfigState> {
  AppConfigCubit(this._repository) : super(const AppConfigState());

  static const Duration maintenanceRetryInterval = Duration(seconds: 60);

  final AppConfigRepository _repository;
  Timer? _maintenanceRetry;
  bool _isFetching = false;

  /// Loads the config. While under maintenance the state stays as it is until the server says otherwise.
  Future<void> load() async {
    if (_isFetching) return;
    _isFetching = true;
    _maintenanceRetry?.cancel();
    if (state.status != AppConfigStatus.maintenance) emit(state.copyWith(status: AppConfigStatus.loading));

    final result = await _repository.fetchConfig();
    _isFetching = false;
    if (isClosed) return;

    switch (result) {
      case Success(value: final config):
        emit(AppConfigState(status: _statusOf(config), config: config));
      case Failure():
        if (state.status != AppConfigStatus.maintenance) emit(state.copyWith(status: AppConfigStatus.failure));
    }
    if (state.status == AppConfigStatus.maintenance) _maintenanceRetry = Timer(maintenanceRetryInterval, load);
  }

  AppConfigStatus _statusOf(Config config) {
    if (config.maintenanceMode ?? false) return AppConfigStatus.maintenance;
    if (config.forceUpdate ?? false) return AppConfigStatus.forceUpdate;
    return AppConfigStatus.ready;
  }

  @override
  Future<void> close() {
    _maintenanceRetry?.cancel();
    return super.close();
  }
}
