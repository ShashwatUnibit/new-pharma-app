import 'dart:io';
import 'package:drHeals/data/models/faqCategories.model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:logger/logger.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../data/models/faq.model.dart';
import '../../../../services/app_service.dart';

class HelpState {
  final int openFaqIndex;
  final int tabIndex;
  final String selectedTopic;
  final bool isLoading;

  HelpState({this.openFaqIndex = -1, this.tabIndex = 0, this.selectedTopic = "All Topics", this.isLoading = false});

  HelpState copyWith({int? openFaqIndex, int? tabIndex, String? selectedTopic, bool? isLoading}) {
    return HelpState(openFaqIndex: openFaqIndex ?? this.openFaqIndex, tabIndex: tabIndex ?? this.tabIndex, selectedTopic: selectedTopic ?? this.selectedTopic, isLoading: isLoading ?? this.isLoading);
  }
}

class HelpController extends GetxController {
  final _state = HelpState().obs;
  HelpState get state => _state.value;
  set state(HelpState value) => _state.value = value;

  final TextEditingController messageController = TextEditingController();
  final AppController appController = Get.find<AppController>();
  final RxList<String> faqCategoriesList = <String>[].obs;
  final RxList<Faq> faqList = <Faq>[].obs;

  @override
  void onInit() {
    super.onInit();
    getFaqCategories();
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }

  void toggleFaq(int index) {
    final newIndex = state.openFaqIndex == index ? -1 : index;
    state = state.copyWith(openFaqIndex: newIndex);
  }

  void setTabIndex(int index) {
    state = state.copyWith(tabIndex: index, openFaqIndex: -1);
  }

  void setSelectedTopic(String topic) {
    state = state.copyWith(selectedTopic: topic, openFaqIndex: -1);
    getFaq();
  }

  Future<void> sendMessage() async {
    final msg = messageController.text.trim();
    if (msg.isEmpty) {
      SnackBarHelper.error("Please enter a message");
      return;
    }

    state = state.copyWith(isLoading: true);

    try {
      final resp = await ApiCall.post(UrlApi.chatProfile, {"message": msg});
      final responseModel = ResponseModel.fromJson(resp);

      if (responseModel.status == "success") {
        SnackBarHelper.success(responseModel.message ?? "Message sent successfully");
        messageController.clear();
      } else {
        SnackBarHelper.error(responseModel.message ?? "Failed to send message");
      }
    } catch (e) {
      SnackBarHelper.error("Something went wrong");
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  getFaqCategories() async {
    var resp = await ApiCall.get(UrlApi.getFaqCategories);
    FaqCategoriesModel faqCategoriesModel = FaqCategoriesModel.fromJson(resp);
    if (faqCategoriesModel.status == "success") {
      faqCategoriesList.clear();
      faqCategoriesList.add("All Topics");
      if (faqCategoriesModel.data != null) {
        faqCategoriesList.addAll(faqCategoriesModel.data!);
      }
      faqCategoriesList.refresh();
      getFaq();
    }
  }

  getFaq() async {
    final categoryQuery = state.selectedTopic == "All Topics" ? "" : "?category=${state.selectedTopic}";
    var resp = await ApiCall.get("${UrlApi.getFaq}$categoryQuery");
    FaqModel faqModel = FaqModel.fromJson(resp);
    if (faqModel.status == "success") {
      faqList.clear();
      if (faqModel.data != null) {
        faqList.addAll(faqModel.data!);
      }
      faqList.refresh();
    }
  }

  Future<void> openWhatsApp() async {
    if (appController.appConfig.support?.whatsapp == null || appController.appConfig.support!.whatsapp!.isEmpty) {
      SnackBarHelper.error("WhatsApp support is not available at the moment.");
      return;
    }
    try {
      String whatsappUrl;
      String phoneNumber = "+91${appController.appConfig.support?.whatsapp ?? ""}";
      if (Platform.isAndroid) {
        whatsappUrl = "whatsapp://send?phone=$phoneNumber&text=${Uri.encodeComponent("message")}";
      } else if (Platform.isIOS) {
        whatsappUrl = "https://wa.me/$phoneNumber?text=${Uri.encodeComponent("message")}";
      } else {
        whatsappUrl = "https://wa.me/$phoneNumber?text=${Uri.encodeComponent("message")}";
      }
      final Uri uri = Uri.parse(whatsappUrl);
      await launchUrl(uri);
    } catch (e) {
      Get.snackbar("Error", "Could not open WhatsApp. Please try again.");
    }
  }

  Future<void> callSupport() async {
    final support = Get.find<AppController>().state.appConfig.support;
    if (support?.call == null || support!.call!.isEmpty) {
      SnackBarHelper.error("Call support is not available at the moment.");
      return;
    }
    final Uri launchUri = Uri(scheme: 'tel', host: '+91${support.call ?? ""}');
    await launchUrl(launchUri);
  }

  Future<void> emailSupport() async {
    final support = Get.find<AppController>().state.appConfig.support;
    if (support?.email == null || support!.email!.isEmpty) {
      SnackBarHelper.error("Email support is not available at the moment.");
      return;
    }
    final Uri emailUri = Uri(scheme: 'mailto', path: support.email ?? "", query: 'subject=Support Request&body=');
    await launchUrl(emailUri);
  }
}
