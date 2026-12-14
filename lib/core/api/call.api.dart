import 'dart:io';

import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/features/otp/controller/otp_controller.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../../services/data_service.dart';
import '../const/data.const.dart';
import '../di/injector.dart';
import '../helper/sharedPreferences.helper.dart';
import '../network/api_client.dart';
import '../routes/app_router_name.dart';

/// Legacy static API. Delegates to [ApiClient]; migrated code uses repositories instead.
class ApiCall {
  static ApiClient get _client => sl<ApiClient>();

  static Future<void> configureDio() async {
    _client.onUnauthorized = forceLogout;
    await _client.configure();
  }

  static void updateToken(String token) => _client.updateToken(token);

  static void forceLogout() {
    _client.clearToken();
    SharedPreferencesHelper.instance.deleteData(DataConst.userId);
    SharedPreferencesHelper.instance.deleteData(DataConst.password);
    if (Get.isRegistered<DataController>()) {
      Get.find<DataController>().stopPrescriptionPolling();
    }
    if (navigatorKey.currentState == null) return;
    Get.delete<OTPController>();
    GoRouter.of(navigatorKey.currentContext!).goNamed(AppRoutes.login);
  }

  static post(String url, Map<String, dynamic> data) => _client.sendRaw(ApiMethod.post, url, data);

  static get(String url) => _client.sendRaw(ApiMethod.get, url);

  static put(String url, Map<String, dynamic> data) => _client.sendRaw(ApiMethod.put, url, data);

  static delete(String url) => _client.sendRaw(ApiMethod.delete, url);

  static patch(String url, Map<String, dynamic> data) => _client.sendRaw(ApiMethod.patch, url, data);

  static postForm(String url, Map<String, dynamic> data) => _client.sendRaw(ApiMethod.postForm, url, data);

  static Future<String> getLocalFilePath(String? fileUrl) async {
    if (fileUrl == null) {
      return "";
    }
    final tempDir = await getTemporaryDirectory();
    File file = File('${tempDir.path}/${fileUrl.split("/").last}');
    if (file.existsSync()) {
      return file.path;
    }
    http.Response response = await http.get(Uri.parse(fileUrl));
    final bytes = response.bodyBytes;
    await file.create();
    file.writeAsBytesSync(bytes);
    return file.path;
  }
}
