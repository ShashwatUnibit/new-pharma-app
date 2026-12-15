import 'dart:async';

import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/network/app_failure.dart';
import 'package:drHeals/core/network/result.dart';
import 'package:drHeals/data/models/appSetting.model.dart';

/// Loads the remote app settings (maintenance and force-update flags, support contacts, ...).
class AppConfigRepository {
  const AppConfigRepository();

  /// After this the server is treated as not responding.
  static const Duration timeout = Duration(seconds: 20);

  Future<Result<Config>> fetchConfig() async {
    try {
      final Future<dynamic> request = ApiCall.get(UrlApi.appConfig);
      final model = AppSettingModel.fromJson(await request.timeout(timeout));
      final config = model.data?.config;
      if (model.status != "success" || config == null) return const Failure(ServerFailure("Something went wrong"));
      return Success(config);
    } on TimeoutException {
      return const Failure(NetworkFailure());
    } catch (_) {
      return const Failure(UnknownFailure());
    }
  }
}
