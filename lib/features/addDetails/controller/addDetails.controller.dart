import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/data_service.dart';

class AddDetailsController extends GetxController {
  RxBool isLoading = false.obs;

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    super.onClose();
  }

  Future<void> updateProfile() async {
    final name = fullNameController.text.trim();
    final email = emailController.text.trim();

    if (name.isEmpty && email.isEmpty) {
      SnackBarHelper.error("Please enter a name or email.");
      return;
    }

    if (email.isNotEmpty && !GetUtils.isEmail(email)) {
      SnackBarHelper.error("Please enter a valid email address.");
      return;
    }

    isLoading.value = true;

    try {
      Map<String, dynamic> data = {};
      if (name.isNotEmpty) data['name'] = name;
      if (email.isNotEmpty) data['email'] = email;

      final resp = await ApiCall.put(UrlApi.profile, data);
      LoggerUtil.instance.logInfo("Profile update response: $resp");
      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == 'success') {
        fullNameController.clear();
        emailController.clear();
        isLoading.value = false;
        SnackBarHelper.success("Profile updated successfully!");
        Get.find<AppController>().initializeApp();
      } else {
        SnackBarHelper.error(resp['message'] ?? "Failed to update profile.");
      }
    } catch (e) {
      LoggerUtil.instance.e("Error updating profile: $e");
      SnackBarHelper.error("Something went wrong. Please try again.");
    } finally {
      isLoading.value = false;
    }
  }

  void skipAndContinue() {
    fullNameController.clear();
    emailController.clear();
    // Auto-login starts these only when it opens Home itself.
    Get.find<AppController>().getDefaultAddress();
    Get.find<DataController>().startPrescriptionPolling();
    appRouter.goNamed(AppRoutes.home);
  }
}
