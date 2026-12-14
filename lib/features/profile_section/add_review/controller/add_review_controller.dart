import 'dart:io';
import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/const/enum.const.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:dio/dio.dart' as dio;
import 'package:drHeals/core/helper/imagePicker.helper.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class AddReviewController extends GetxController {
  final RxInt rating = 0.obs;
  final Rxn<File> image = Rxn<File>();

  final TextEditingController reviewController = TextEditingController();

  String itemId = "";

  @override
  void onClose() {
    reviewController.clear();
    rating.value = 0;
    image.value = null;
    reviewController.dispose();
    super.onClose();
  }

  void initialize(String id) {
    itemId = id;
    rating.value = 0;
    image.value = null;
    reviewController.clear();
  }

  void setRating(int value) {
    rating.value = value;
  }

  Future<void> pickImage() async {
    final pickedFile = await ImagePickerHelper.pickImageFromGallery();
    if (pickedFile != null) {
      image.value = pickedFile;
    }
  }

  void removeImage() {
    image.value = null;
  }

  void submitReview() {
    submitProductReview();
  }

  Future<void> submitProductReview() async {
    if (rating.value == 0) {
      SnackBarHelper.error("Please provide a rating");
      return;
    }

    String imageUrl = "";
    if (image.value?.path.isNotEmpty == true) {
      var imageData = {"images": await dio.MultipartFile.fromFile(image.value!.path, filename: image.value!.path.split('/').last)};
      var resp = await ApiCall.postForm(UrlApi.uploadImage, imageData);
      LoggerUtil.instance.logError(resp);
      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == "success") {
        imageUrl = responseModel.data["images"][0] ?? "";
      } else {
        SnackBarHelper.error(responseModel.message ?? "Image upload failed");
        return;
      }
    }
    Map<String, dynamic> reviewData = {"productId": itemId, "rating": rating.value};
    if (reviewController.text.trim().isNotEmpty) reviewData["reviewText"] = reviewController.text.trim();
    if (imageUrl.isNotEmpty) reviewData["reviewImage"] = imageUrl;
    var resp = await ApiCall.post(UrlApi.productReview, reviewData);
    LoggerUtil.instance.logError(resp);

    ResponseModel responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      appRouter.pop(true);
    } else {
      SnackBarHelper.error(responseModel.message ?? "Failed to submit review");
    }
  }
}
