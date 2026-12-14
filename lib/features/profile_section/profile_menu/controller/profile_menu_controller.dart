import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:logger/logger.dart';
import 'package:drHeals/core/helper/imagePicker.helper.dart';

import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/const/enum.const.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/transaction.model.dart';
import 'package:drHeals/data/models/updatePic.model.dart';
import 'package:drHeals/services/app_service.dart';

import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/widgets/dialog/confirmation_dialog.dart';
import 'package:flutter/material.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/routes/app_router_name.dart';
import '../../../../data/models/response.model.dart';
import '../../../../services/data_service.dart';

class ProfileMenuState {
  List<TransactionData> recentTransactions;
  bool isLoading;

  ProfileMenuState({this.recentTransactions = const [], this.isLoading = false});

  ProfileMenuState copyWith({List<TransactionData>? recentTransactions, bool? isLoading}) {
    return ProfileMenuState(recentTransactions: recentTransactions ?? this.recentTransactions, isLoading: isLoading ?? this.isLoading);
  }
}

class ProfileMenuController extends GetxController {
  final _state = ProfileMenuState().obs;
  ProfileMenuState get state => _state.value;
  set state(ProfileMenuState value) => _state.value = value;
  AppController appController = Get.find<AppController>();

  @override
  void onInit() {
    super.onInit();
    refreshData();
  }

  Future<void> refreshData() async {
    state = state.copyWith(isLoading: true);
    try {
      // Refresh user profile for latest wallet balance
      await Get.find<AppController>().fetchUserProfile();

      // Fetch only the most recent 2 transactions for the preview card
      final resp = await ApiCall.get("${UrlApi.walletTransactions}?page=1&limit=2");
      TransactionModel transactionModel = TransactionModel.fromJson(resp);

      if (transactionModel.status == ApiStatus.success.name) {
        state = state.copyWith(recentTransactions: transactionModel.data?.transactions ?? []);
      }
    } catch (e) {
      LoggerUtil.instance.logError('Failed to refresh profile menu data: $e');
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> updateProfilePicture() async {
    File? imageFile = await ImagePickerHelper.pickImageFromGallery();
    if (imageFile != null) {
      state = state.copyWith(isLoading: true);
      try {
        var formData = {"images": await dio.MultipartFile.fromFile(imageFile.path, filename: imageFile.path.split('/').last)};
        var resp = await ApiCall.postForm(UrlApi.postProfilePic, formData);
        UpdatePicModel updatePicModel = UpdatePicModel.fromJson(resp);
        if (updatePicModel.status == "success") {
          if (updatePicModel.data != null && updatePicModel.data!.images != null && updatePicModel.data!.images!.isNotEmpty) {
            String newUrl = updatePicModel.data!.images!.first;
            var appController = Get.find<AppController>();
            appController.state.userData.profilePicture = newUrl;
            appController.state = appController.state.copyWith(userData: appController.state.userData);
            SnackBarHelper.success("Profile picture updated successfully");
          } else {
            SnackBarHelper.error("URL not received from server");
          }
        } else {
          SnackBarHelper.error(updatePicModel.message ?? "Image upload failed");
        }
      } catch (e) {
        LoggerUtil.instance.logError('Image upload error: $e');
        SnackBarHelper.error("Something went wrong");
      } finally {
        state = state.copyWith(isLoading: false);
      }
    }
  }

  void logout(BuildContext context) {
    showAddressActionConfirmationDialog(
      context,
      title: "Logout",
      content: "Are you sure you want to logout from Clarivance One?",
      onConfirm: () async {
        try {
          LoadingPage.show();
          var resp = await ApiCall.get(UrlApi.logout);
          ResponseModel responseModel = ResponseModel.fromJson(resp);
          if (responseModel.status == ApiStatus.success.name) {
            Get.find<AppController>().clearUserData();
            Get.find<DataController>().stopPrescriptionPolling();
            Get.find<DataController>().init();
            ApiCall.forceLogout();
          } else {
            SnackBarHelper.error(responseModel.message.toString());
          }
        } catch (e) {
          LoggerUtil.instance.logError('Logout error: $e');
          SnackBarHelper.error("Something went wrong during logout");
        } finally {
          LoadingPage.close();
        }
      },
    );
  }

  void login() {
    appRouter.pushNamed(AppRoutes.login);
  }
}
