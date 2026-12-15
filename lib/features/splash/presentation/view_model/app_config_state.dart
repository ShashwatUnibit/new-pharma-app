import 'package:drHeals/data/models/appSetting.model.dart';
import 'package:equatable/equatable.dart';

enum AppConfigStatus { loading, ready, maintenance, forceUpdate, failure }

class AppConfigState extends Equatable {
  const AppConfigState({this.status = AppConfigStatus.loading, this.config});

  final AppConfigStatus status;

  /// Last config received; null until the first successful load.
  final Config? config;

  AppConfigState copyWith({AppConfigStatus? status, Config? config}) {
    return AppConfigState(status: status ?? this.status, config: config ?? this.config);
  }

  @override
  List<Object?> get props => [status, config];
}
