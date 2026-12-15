import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/features/otp/controller/otp_controller.dart';
import 'package:get/get.dart' hide FormData;
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';

import '../../data/models/response.model.dart';
import '../../services/data_service.dart';
import '../const/app.const.dart';
import '../const/data.const.dart';
import '../helper/encryption.helper.dart';
import '../helper/sharedPreferences.helper.dart';
import '../routes/app_router_name.dart';

final dio = Dio();

class ApiCall {
  static Future<void> configureDio() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    dio.options.headers['content-Type'] = 'application/json';
    dio.options.headers['accept'] = 'application/json';
    dio.options.headers['x-app-id'] = AppConst.appId;
    dio.options.headers['x-app-version'] = AppConst.appVersionForApi;
    AppConst.appVersion = packageInfo.version;
    AppConst.buildNumber = packageInfo.buildNumber;
    if (Platform.isAndroid) {
      AppConst.platform = "android";
      dio.options.headers['x-app-platform'] = "android";
    } else {
      AppConst.platform = "ios";
      dio.options.headers['x-app-platform'] = "ios";
    }
  }

  static void updateToken(String token) {
    dio.options.headers['authorization'] = token;
    AppConst.authToken = token;
  }

  static void forceLogout() {
    dio.options.headers.remove('authorization');
    AppConst.authToken = "";
    SharedPreferencesHelper.instance.deleteData(DataConst.userId);
    SharedPreferencesHelper.instance.deleteData(DataConst.password);
    if (Get.isRegistered<DataController>()) {
      Get.find<DataController>().stopPrescriptionPolling();
    }
    if (navigatorKey.currentState == null) return;
    Get.delete<OTPController>();
    GoRouter.of(navigatorKey.currentContext!).goNamed(AppRoutes.login);
  }

  static post(String url, Map<String, dynamic> data) async {
    try {
      String encryptedData = EncryptionHelper().encryptAESCryptoJS(jsonEncode(data), AppConst.encryptionKey);

      final response = await dio.postUri(Uri.parse(url), data: {"data": encryptedData.toString()});

      if (response.data['responseCode'] == 300) {
        ResponseModel responseModel = ResponseModel.fromJson({
          "status": "error",
          "message": response.data['message'],
          "responseCode": 300,
          "data": null,
        });
        return responseModel.toJson();
      }
      if (response.data['responseCode'] == 501) {
        ResponseModel responseModel = ResponseModel.fromJson({
          "status": "error",
          "message": response.data['message'],
          "responseCode": 500,
          "data": null,
        });
        forceLogout();
        return responseModel.toJson();
      }
      if (response.headers.value('Authorization') != null && response.headers.value('Authorization') != '') {
        updateToken(response.headers.value('Authorization')!);
      }
      if (response.data["data"] == null) {
        return response.data;
      }
      String decryptedData = EncryptionHelper().decryptAESCryptoJS(response.data["data"], AppConst.encryptionKey);
      try {
        response.data["data"] = jsonDecode(decryptedData);
      } catch (e) {
        response.data["data"] = decryptedData;
      }
      return response.data;
    } on DioException catch (e) {
      Logger().e(e.response);
      ResponseModel responseModel = ResponseModel.fromJson({
        "status": "error",
        "message": e.response?.data is Map && e.response?.data['message'] != null
            ? e.response?.data['message']
            : (e.message ?? "Something went wrong"),
        "responseCode": e.response?.statusCode ?? 500,
        "data": null,
      });
      return responseModel.toJson();
    } catch (e) {
      Logger().e(e);
      ResponseModel responseModel = ResponseModel.fromJson({"status": "error", "message": "Something went wrong", "responseCode": 500, "data": null});
      return responseModel.toJson();
    }
  }

  static get(String url) async {
    try {
      String urlPath = Uri.parse(url).path;
      if (Uri.parse(url).hasQuery) {
        urlPath = "$urlPath?${Uri.parse(url).query}";
      }
      String encryptedData = EncryptionHelper().encryptAESCryptoJS(urlPath, AppConst.encryptionKey);
      dio.options.headers['hash'] = encryptedData;
      final response = await dio.getUri(Uri.parse(url));
      if (response.data['responseCode'] == 501) {
        ResponseModel responseModel = ResponseModel.fromJson({
          "status": "error",
          "message": response.data['message'],
          "responseCode": 500,
          "data": null,
        });
        forceLogout();
        return responseModel.toJson();
      }
      if (response.data["data"] == null) {
        return response.data;
      }
      if (response.data["data"] is! String) {
        return response.data;
      }
      String decryptedData = EncryptionHelper().decryptAESCryptoJS(response.data["data"], AppConst.encryptionKey);
      try {
        response.data["data"] = jsonDecode(decryptedData);
      } catch (e) {
        response.data["data"] = decryptedData;
      }
      return response.data;
    } on DioException catch (e) {
      Logger().e("Error occurred while fetching data from $url and the error is ${e}");
      Logger().e("GET $url failed: ${e.response?.statusCode} ${e.response?.data}");
      Logger().e(e);
      ResponseModel responseModel = ResponseModel.fromJson({"status": "error", "message": "Something went wrong", "responseCode": 500, "data": null});
      return responseModel.toJson();
    } catch (e) {
      Logger().e(e);
      Logger().e("Error occurred while fetching data from $url");
      ResponseModel responseModel = ResponseModel.fromJson({"status": "error", "message": "Something went wrong", "responseCode": 500, "data": null});
      return responseModel.toJson();
    }
  }

  static put(String url, Map<String, dynamic> data) async {
    final Logger logger = Logger();
    try {
      String encryptedData = EncryptionHelper().encryptAESCryptoJS(jsonEncode(data), AppConst.encryptionKey);
      final response = await dio.putUri(Uri.parse(url), data: {"data": encryptedData});
      if (response.data['responseCode'] == 501) {
        ResponseModel responseModel = ResponseModel.fromJson({
          "status": "error",
          "message": response.data['message'],
          "responseCode": 500,
          "data": null,
        });
        forceLogout();
        return responseModel.toJson();
      }
      if (response.data["data"] == null) {
        return response.data;
      }
      String decryptedData = EncryptionHelper().decryptAESCryptoJS(response.data["data"], AppConst.encryptionKey);
      try {
        response.data["data"] = jsonDecode(decryptedData);
      } catch (e) {
        response.data["data"] = decryptedData;
      }
      return response.data;
    } catch (e) {
      logger.e(e);
      ResponseModel responseModel = ResponseModel.fromJson({"status": "error", "message": "Something went wrong", "responseCode": 500, "data": null});
      return responseModel.toJson();
    }
  }

  static delete(String url) async {
    final Logger logger = Logger();
    try {
      String urlPath = Uri.parse(url).path;
      if (Uri.parse(url).hasQuery) {
        urlPath = "$urlPath?${Uri.parse(url).query}";
      }
      String encryptedData = EncryptionHelper().encryptAESCryptoJS(urlPath, AppConst.encryptionKey);
      dio.options.headers['hash'] = encryptedData;
      final response = await dio.deleteUri(Uri.parse(url));
      if (response.data['responseCode'] == 501) {
        ResponseModel responseModel = ResponseModel.fromJson({
          "status": "error",
          "message": response.data['message'],
          "responseCode": 500,
          "data": null,
        });
        forceLogout();
        return responseModel.toJson();
      }
      if (response.data["data"] == null) {
        return response.data;
      }
      String decryptedData = EncryptionHelper().decryptAESCryptoJS(response.data["data"], AppConst.encryptionKey);
      try {
        response.data["data"] = jsonDecode(decryptedData);
      } catch (e) {
        response.data["data"] = decryptedData;
      }
      return response.data;
    } catch (e) {
      logger.e(e);
      ResponseModel responseModel = ResponseModel.fromJson({"status": "error", "message": "Something went wrong", "responseCode": 500, "data": null});
      return responseModel.toJson();
    }
  }

  static patch(String url, Map<String, dynamic> data) async {
    final Logger logger = Logger();
    try {
      String encryptedData = EncryptionHelper().encryptAESCryptoJS(jsonEncode(data), AppConst.encryptionKey);
      final response = await dio.patchUri(Uri.parse(url), data: {"data": encryptedData});
      if (response.data['responseCode'] == 501) {
        ResponseModel responseModel = ResponseModel.fromJson({
          "status": "error",
          "message": response.data['message'],
          "responseCode": 500,
          "data": null,
        });
        forceLogout();
        return responseModel.toJson();
      }
      if (response.data["data"] == null) {
        return response.data;
      }
      String decryptedData = EncryptionHelper().decryptAESCryptoJS(response.data["data"], AppConst.encryptionKey);
      try {
        response.data["data"] = jsonDecode(decryptedData);
      } catch (e) {
        response.data["data"] = decryptedData;
      }
      return response.data;
    } catch (e) {
      logger.e(e);
      ResponseModel responseModel = ResponseModel.fromJson({"status": "error", "message": "Something went wrong", "responseCode": 500, "data": null});
      return responseModel.toJson();
    }
  }

  static postForm(String url, Map<String, dynamic> data) async {
    final Logger logger = Logger();
    try {
      String urlPath = Uri.parse(url).path;
      if (Uri.parse(url).hasQuery) {
        urlPath = "$urlPath?${Uri.parse(url).query}";
      }
      String encryptedData = EncryptionHelper().encryptAESCryptoJS(urlPath, AppConst.encryptionKey);
      dio.options.headers['hash'] = encryptedData;
      final response = await dio.postUri(Uri.parse(url), data: FormData.fromMap(data));
      if (response.data['responseCode'] == 501) {
        ResponseModel responseModel = ResponseModel.fromJson({
          "status": "error",
          "message": response.data['message'],
          "responseCode": 500,
          "data": null,
        });
        forceLogout();
        return responseModel.toJson();
      }
      if (response.data["data"] == null) {
        return response.data;
      }
      String decryptedData = EncryptionHelper().decryptAESCryptoJS(response.data["data"], AppConst.encryptionKey);
      try {
        response.data["data"] = jsonDecode(decryptedData);
      } catch (e) {
        response.data["data"] = decryptedData;
      }
      return response.data;
    } catch (e) {
      logger.e(e);
      ResponseModel responseModel = ResponseModel.fromJson({"status": "error", "message": "Something went wrong", "responseCode": 500, "data": null});
      return responseModel.toJson();
    }
  }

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

  static getWithOutEnc(String url) async {
    try {
      final response = await dio.getUri(Uri.parse(url));
      return response.data;
    } catch (e) {
      ResponseModel responseModel = ResponseModel.fromJson({"status": "error", "message": "Something went wrong", "responseCode": 500, "data": null});
      return responseModel.toJson();
    }
  }
}
