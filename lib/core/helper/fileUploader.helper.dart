import 'dart:io';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:dio/dio.dart' as dio;
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';

class FileUploaderHelper {
  static Future<String?> uploadImage(File imageFile) async {
    var imageData = {"reviewImage": await dio.MultipartFile.fromFile(imageFile.path, filename: imageFile.path.split('/').last)};

    var resp = await ApiCall.postForm(UrlApi.uploadImage, imageData);

    ResponseModel responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      return responseModel.data["url"] ?? "";
    } else {
      SnackBarHelper.error(responseModel.message ?? "Image upload failed");
      return null;
    }
  }

  static Future<String?> uploadFile(File file) async {}
}
