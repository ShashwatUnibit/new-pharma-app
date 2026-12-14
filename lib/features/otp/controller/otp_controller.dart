import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/const/data.const.dart';
import 'package:drHeals/core/const/enum.const.dart';
import 'package:drHeals/core/helper/sharedPreferences.helper.dart';
import 'package:drHeals/core/helper/url.helper.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/login.model.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:logger/logger.dart';

class OTPController extends GetxController {
  final TextEditingController pinController = TextEditingController();
  final TextEditingController referralCodeController = TextEditingController();

  OTPController() {
    _startOTPTimer();
  }

  Timer? _otpTimer;
  String otpId = "";
  String phoneNumber = "";

  final RxBool isLoading = false.obs;
  final RxBool isGuestLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt otpResendCount = 0.obs;
  final RxBool canVerify = false.obs;

  @override
  void onClose() {
    pinController.dispose();
    _otpTimer?.cancel();
    super.onClose();
  }

  void init(String phoneNumber, String otpId) {
    if (this.otpId.isNotEmpty) return;
    this.phoneNumber = phoneNumber;
    this.otpId = otpId;
  }

  void onChanged(value) {
    if (value.length == 5) {
      errorMessage.value = "";
    }
    if (value.length == 6) {
      canVerify.value = true;
    } else {
      canVerify.value = false;
    }
  }

  // Verify OTP and login
  Future<void> verifyOTP() async {
    if (isGuestLoading.value) return;
    final otp = pinController.text.trim();
    if (otp.isEmpty) {
      errorMessage.value = 'Please enter OTP';
      return;
    }
    if (otp.length != 6) {
      errorMessage.value = 'Please enter valid 6-digit OTP';
      return;
    }
    Map<String, dynamic> postData = {"type": "mobile", "mobile": phoneNumber, "otp": otp, "otpId": otpId};

    if (Get.find<AppController>().isGuest) {
      postData["guestUserId"] = SharedPreferencesHelper.instance.getString(DataConst.userId);
    }

    if (referralCodeController.text.isNotEmpty) {
      postData["inputReferralCode"] = referralCodeController.text.trim();
    }

    isLoading.value = true;
    errorMessage.value = '';
    try {
      final resp = await ApiCall.post(UrlApi.login, postData);
      LoggerUtil.instance.i("Verify OTP Response: $resp");
      LoginModel loginModel = LoginModel.fromJson(resp);
      if (loginModel.status == ApiStatus.success.name) {
        LoggerUtil.instance.i("Login Successful: ${loginModel.toJson()}");
        Get.find<AppController>().autoLogin(userId: loginModel.data?.userId ?? "", password: loginModel.data?.password ?? "");
        isLoading.value = false;
        errorMessage.value = '';
        pinController.clear();
      } else {
        isLoading.value = false;
        errorMessage.value = loginModel.message ?? 'Failed to verify OTP';
      }
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Invalid OTP: ${e.toString()}';
    }
  }

  // Resend OTP
  Future<void> resendOTP() async {
    pinController.clear();
    Map<String, dynamic> postData = {"mobile": phoneNumber};
    isLoading.value = true;
    errorMessage.value = '';


    try {
      final resp = await ApiCall.post(UrlApi.sendOTP, postData);
      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == ApiStatus.success.name) {
        isLoading.value = false;
        errorMessage.value = '';
        otpId = responseModel.data["otpId"] ?? "";
        _startOTPTimer();
      } else {
        isLoading.value = false;
        errorMessage.value = responseModel.message ?? 'Failed to send OTP';
      }
    } catch (e) {
      // Handle error
      LoggerUtil.instance.i("Send OTP Response");
      isLoading.value = false;
      errorMessage.value = 'Failed to send OTP: ${e.toString()}';
    }
  }

  void _startOTPTimer() {
    _otpTimer?.cancel();
    _otpTimer = null;

    otpResendCount.value = 30;

    _otpTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (otpResendCount.value > 0) {
        otpResendCount.value = otpResendCount.value - 1;
      } else {
        timer.cancel();
        _otpTimer = null;
      }
    });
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
        otpId = "";
        Get.find<AppController>().autoLogin(userId: loginModel.data?.userId ?? "", password: loginModel.data?.password ?? "");
        pinController.clear();
        isGuestLoading.value = false;
      } else {
        isGuestLoading.value = false;
        errorMessage.value = loginModel.message ?? 'Failed to login as guest';
      }
    } catch (e) {
      isGuestLoading.value = false;
      errorMessage.value = 'Failed to login as guest: ${e.toString()}';
    }
  }

  void launchURL(String url) {
    URLHelper.instance.launch(url);
  }
}
