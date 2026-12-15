import 'dart:async';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/const/data.const.dart';
import 'package:drHeals/core/const/enum.const.dart';
import 'package:drHeals/core/helper/sharedPreferences.helper.dart';
import 'package:drHeals/core/helper/url.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/login.model.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:flutter/material.dart';
import 'package:drHeals/services/app_service.dart';

import '../../../data/models/otp.model.dart';

class LoginController extends GetxController {
  late final TextEditingController phoneController;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final RxBool isLoading = false.obs;
  final RxBool isGuestLoading = false.obs;
  final RxString errorMessage = "".obs;
  final RxBool canSendOTP = false.obs;

  @override
  void onInit() {
    super.onInit();
    phoneController = TextEditingController();
  }

  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }

  /// The number without the display space.
  String get phoneNumber => phoneController.text.replaceAll(RegExp(r'\D'), '');

  void onChange() {
    if (phoneNumber.length >= 10) {
      final isValid = formKey.currentState?.validate() ?? false;
      canSendOTP.value = isValid;
    }
  }

  Future<void> sendOTP() async {
    if (isGuestLoading.value) return;
    if (!formKey.currentState!.validate()) {
      return;
    }

    final phoneNumber = this.phoneNumber;

    Map<String, dynamic> postData = {"mobile": phoneNumber};

    // Set loading state
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final resp = await ApiCall.post(UrlApi.sendOTP, postData);
      OtpModel responseModel = OtpModel.fromJson(resp);
      LoggerUtil.instance.i("Send OTP Response: ${responseModel.toJson()}");
      if (responseModel.status == ApiStatus.success.name) {
        isLoading.value = false;
        errorMessage.value = '';
        appRouter.pushNamed(AppRoutes.otp, extra: {"mobile": phoneNumber, "otpId": responseModel.data!.otpId ?? "", "context": responseModel.data!.context ?? ""});
        phoneController.clear();
        canSendOTP.value = false;
      } else {
        isLoading.value = false;
        errorMessage.value = responseModel.message ?? 'Failed to send OTP. Please try again.';
      }
    } catch (e) {
      // Handle error
      isLoading.value = false;
      errorMessage.value = 'Failed to send OTP. Please try again.';
    }
  }

  Future<void> guestLogin() async {
    if (isLoading.value) return;
    Map<String, dynamic> data = {"type": "guest"};

    isGuestLoading.value = true;
    errorMessage.value = '';
    try {
      var resp = await ApiCall.post(UrlApi.login, data);


      LoginModel loginModel = LoginModel.fromJson(resp);
      if (loginModel.status == ApiStatus.success.name) {
        Get.find<AppController>().autoLogin(userId: loginModel.data?.userId ?? "", password: loginModel.data?.password ?? "");
        isGuestLoading.value = false;
      } else {
        isGuestLoading.value = false;
        errorMessage.value = loginModel.message ?? 'Failed to login as guest. Please try again.';
      }
    } catch (e) {
      isGuestLoading.value = false;
      errorMessage.value = 'Failed to login as guest. Please try again.';
    }
  }

  void launchURL(String url) {
    URLHelper.instance.launch(url);
  }
}
