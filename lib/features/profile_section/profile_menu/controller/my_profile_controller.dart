import 'dart:io';
import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/imagePicker.helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:drHeals/data/models/user.model.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart' as dio;

class MyProfileState {
  String selectedGender;
  String profilePhoto;
  bool isLoading;
  MyProfileState({this.selectedGender = '', this.profilePhoto = '', this.isLoading = false});

  MyProfileState copyWith({String? selectedGender, String? profilePhoto, bool? isLoading}) {
    return MyProfileState(selectedGender: selectedGender ?? this.selectedGender, profilePhoto: profilePhoto ?? this.profilePhoto, isLoading: isLoading ?? this.isLoading);
  }
}

class MyProfileController extends GetxController {
  final _state = MyProfileState().obs;
  MyProfileState get state => _state.value;
  set state(MyProfileState value) => _state.value = value;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    final userData = Get.find<AppController>().state.userData;
    nameController.text = userData.username ?? '';
    phoneController.text = userData.mobile ?? '';
    emailController.text = userData.email ?? '';
    dobController.text = userData.dateOfBirth ?? '';
    state = state.copyWith(selectedGender: userData.gender ?? 'male', profilePhoto: '');
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    dobController.dispose();
    super.onClose();
  }

  Future<void> changeProfilePhoto() async {
    if (state.isLoading) return;
    File? imageFile = await ImagePickerHelper.pickImageFromGallery();
    if (imageFile != null) {
      state = state.copyWith(profilePhoto: imageFile.path);
    }
  }

  void pickDate(BuildContext context) async {
    if (state.isLoading) return;
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 1)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().subtract(const Duration(days: 1)),
    );

    if (pickedDate != null) {
      dobController.text = "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
    }
  }

  void selectGender(String gender) {
    if (state.isLoading) return;
    state = state.copyWith(selectedGender: gender);
  }

  Future<bool> saveProfile() async {
    final userName = nameController.text.trim();
    final email = emailController.text.trim();

    Map<String, dynamic> updatedData = {};

    if (userName.isNotEmpty) updatedData['name'] = userName;
    if (email.isNotEmpty) updatedData['email'] = email;

    state = state.copyWith(isLoading: true);
    var resp = await ApiCall.put(UrlApi.profile, updatedData);

    ResponseModel responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      bool updated = await Get.find<AppController>().fetchUserProfile();
      state = state.copyWith(isLoading: false);
      if (updated) {
        SnackBarHelper.success(responseModel.message ?? "Profile updated successfully.");
        return true;
      } else {
        SnackBarHelper.error("Failed to refresh profile data.");
        return false;
      }
    } else {
      state = state.copyWith(isLoading: false);
      SnackBarHelper.error(responseModel.message ?? "Failed to update profile.");
      return false;
    }
  }
}
