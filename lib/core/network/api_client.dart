import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../const/app.const.dart';
import '../helper/encryption.helper.dart';
import 'app_failure.dart';
import 'result.dart';

enum ApiMethod { get, post, put, patch, delete, postForm }

enum _ErrorKind { network, http, unexpected }

typedef _Outcome = ({dynamic body, _ErrorKind? error});

/// Owns the Dio instance, request encryption and error mapping.
///
/// Repositories use [send], which returns a [Result]. Legacy code reaches
/// [sendRaw] through `ApiCall`, which returns the same response map as before.
class ApiClient {
  ApiClient({Dio? dio, EncryptionHelper? encryption, Logger? logger}) : dio = dio ?? Dio(), _encryption = encryption ?? EncryptionHelper(), _logger = logger ?? Logger();

  final Dio dio;
  final EncryptionHelper _encryption;
  final Logger _logger;

  /// Called when a GET request returns 401 (same rule as the legacy client).
  void Function()? onUnauthorized;

  static const String _genericError = "Something went wrong";
  static const Set<DioExceptionType> _networkErrors = {DioExceptionType.connectionTimeout, DioExceptionType.sendTimeout, DioExceptionType.receiveTimeout, DioExceptionType.connectionError};

  Future<void> configure() async {
    final packageInfo = await PackageInfo.fromPlatform();
    dio.options.headers['content-Type'] = 'application/json';
    dio.options.headers['accept'] = 'application/json';
    dio.options.headers['x-app-id'] = AppConst.appId;
    dio.options.headers['x-app-version'] = AppConst.appVersionForApi;
    AppConst.appVersion = packageInfo.version;
    AppConst.buildNumber = packageInfo.buildNumber;
    AppConst.platform = Platform.isAndroid ? "android" : "ios";
    dio.options.headers['x-app-platform'] = AppConst.platform;
  }

  void updateToken(String token) {
    dio.options.headers['authorization'] = token;
    AppConst.authToken = token;
  }

  void clearToken() {
    dio.options.headers.remove('authorization');
    AppConst.authToken = "";
  }

  /// Sends a request and maps the `{status, message, responseCode, data}`
  /// envelope to a [Result]. [parse] receives the decrypted `data` field.
  Future<Result<T>> send<T>(ApiMethod method, String url, {Map<String, dynamic>? body, required T Function(dynamic data) parse}) async {
    final outcome = await _execute(method, url, body ?? const {});
    final response = outcome.body;

    if (outcome.error == _ErrorKind.network) return const Failure(NetworkFailure());
    if (outcome.error == _ErrorKind.unexpected || response is! Map) return const Failure(UnknownFailure());

    final code = response['responseCode'];
    final statusCode = code is num ? code.toInt() : null;
    if (outcome.error == _ErrorKind.http && statusCode == 401) return const Failure(UnauthorizedFailure());

    if (response['status'] != 'success') {
      final message = response['message']?.toString();
      return Failure(ServerFailure(message == null || message.isEmpty ? _genericError : message, statusCode: statusCode));
    }

    try {
      return Success(parse(response['data']));
    } catch (e) {
      _logger.e("ApiClient: could not parse response (${e.runtimeType})");
      return const Failure(UnknownFailure());
    }
  }

  /// Legacy behaviour: returns the response map, or an error map with the same shape.
  Future<dynamic> sendRaw(ApiMethod method, String url, [Map<String, dynamic> body = const {}]) async {
    return (await _execute(method, url, body)).body;
  }

  Future<_Outcome> _execute(ApiMethod method, String url, Map<String, dynamic> body) async {
    final uri = Uri.parse(url);
    try {
      final Response response;
      switch (method) {
        case ApiMethod.get:
          _setHash(uri);
          response = await dio.getUri(uri);
        case ApiMethod.delete:
          _setHash(uri);
          response = await dio.deleteUri(uri);
        case ApiMethod.postForm:
          _setHash(uri);
          response = await dio.postUri(uri, data: FormData.fromMap(body));
        case ApiMethod.post:
          response = await dio.postUri(uri, data: {"data": _encrypt(jsonEncode(body))});
          final token = response.headers.value('authorization');
          if (token != null && token != '') updateToken(token);
        case ApiMethod.put:
          response = await dio.putUri(uri, data: {"data": _encrypt(jsonEncode(body))});
        case ApiMethod.patch:
          response = await dio.patchUri(uri, data: {"data": _encrypt(jsonEncode(body))});
      }

      final data = response.data;
      if (data["data"] == null) return (body: data, error: null);
      if (method == ApiMethod.get && data["data"] is! String) return (body: data, error: null);

      final decrypted = _encryption.decryptAESCryptoJS(data["data"], AppConst.encryptionKey);
      try {
        data["data"] = jsonDecode(decrypted);
      } catch (_) {
        data["data"] = decrypted;
      }
      return (body: data, error: null);
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      _logger.e("ApiClient: ${method.name} ${uri.path} failed (${e.type.name}, status $statusCode)");
      if (method == ApiMethod.get && statusCode == 401) onUnauthorized?.call();
      return (body: _errorEnvelope(statusCode ?? 100, _errorMessage(e.response?.data)), error: _networkErrors.contains(e.type) ? _ErrorKind.network : _ErrorKind.http);
    } catch (e) {
      _logger.e("ApiClient: ${method.name} ${uri.path} failed (${e.runtimeType})");
      return (body: _errorEnvelope(100, _genericError), error: _ErrorKind.unexpected);
    }
  }

  void _setHash(Uri uri) {
    final path = uri.hasQuery ? "${uri.path}?${uri.query}" : uri.path;
    dio.options.headers['hash'] = _encrypt(path);
  }

  String _encrypt(String plain) => _encryption.encryptAESCryptoJS(plain, AppConst.encryptionKey);

  Map<String, dynamic> _errorEnvelope(int responseCode, String message) {
    return {"status": "error", "message": message, "responseCode": responseCode, "data": null};
  }

  String _errorMessage(dynamic data) {
    if (data is Map) return data['message']?.toString() ?? _genericError;
    if (data is String) return data;
    return _genericError;
  }
}
