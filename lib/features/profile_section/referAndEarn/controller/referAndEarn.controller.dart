import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/data/models/referralDetails.model.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/helper/loading_helper.dart';

class ReferAndEarnController extends GetxController {
  RxBool isLoading = false.obs;
  RxString referralCode = "".obs;
  RxInt referredUserReward = 0.obs;
  RxInt referrerReward = 0.obs;
  var isSharing = false.obs;
  RxList<Result> referralHistory = <Result>[].obs;
  AppController appController = Get.find<AppController>();

  getReferralList() async {
    isLoading.value = true;
    referralHistory.clear();
    var resp = await ApiCall.get(UrlApi.getReferralHistory);
    isLoading.value = false;
    ReferralDetailsModel referralDetailsModel = ReferralDetailsModel.fromJson(resp);
    if (referralDetailsModel.status == "success" && referralDetailsModel.data != null) {
      referralCode.value = referralDetailsModel.data?.referralCode ?? "";
      referredUserReward.value = referralDetailsModel.data?.referredUserReward?.toInt() ?? 0;
      referrerReward.value = referralDetailsModel.data?.referrerReward?.toInt() ?? 0;
      referralHistory.addAll(referralDetailsModel.data?.result ?? []);
      referralHistory.refresh();
    }
  }

  Future<void> shareReferralCode() async {
    if (isSharing.value) {
      return;
    }
    isSharing.value = true;
    LoadingPage.show();

    final code = referralCode.value;
    final link = "https://play.google.com/store/apps/details?id=com.clarivance.edwid";

    String shareMsg =
        "Hey! 👋🏻\nI've been ordering genuine medicines & healthcare essentials online from Clarivance One and getting quick doorstep delivery! 💊🩺✨\n\nDownload the app using my referral code @code and get an exclusive discount on your first order. 🎁\n\n📲 Download Now: @link";
    shareMsg = shareMsg.replaceFirst('@code', code);
    shareMsg = shareMsg.replaceFirst('@link', link);

    LoadingPage.close();

    try {
      await SharePlus.instance.share(ShareParams(text: shareMsg, subject: "Refer and Earn"));
    } catch (e) {
      Logger().e("Error sharing referral code: $e");
    } finally {
      isSharing.value = false;
    }
  }

  bool isReferralCodeCopied = false;
  void copyReferralCode(String code) {
    if (isReferralCodeCopied) {
      return;
    }
    isReferralCodeCopied = true;
    Clipboard.setData(ClipboardData(text: code));
    Get.snackbar("Copied", "Referral code copied to clipboard!");
    Future.delayed(const Duration(seconds: 2), () {
      isReferralCodeCopied = false;
    });
  }
}
