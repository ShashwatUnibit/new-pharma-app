import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:drHeals/core/const/app.const.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../../services/app_service.dart';

class AddAddressState {
  String selectedType;
  bool setDefault;

  AddAddressState({this.selectedType = 'Home', this.setDefault = false});

  AddAddressState copyWith({String? selectedType, bool? setDefault}) {
    return AddAddressState(selectedType: selectedType ?? this.selectedType, setDefault: setDefault ?? this.setDefault);
  }
}

class AddAddressController extends GetxController {
  final _state = AddAddressState().obs;
  AddAddressState get state => _state.value;
  set state(AddAddressState value) => _state.value = value;
  final AppController appController = Get.find<AppController>();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController landmarkController = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void loadAddress(AddressData? address) {
    formKey.currentState?.reset();
    fullNameController.text = address?.fullName ?? '';
    phoneController.text = address?.mobile ?? '';
    addressController.text = address?.completeAddress ?? '';
    landmarkController.text = address?.landmark ?? '';
    pincodeController.text = address?.pinCode ?? '';
    cityController.text = address?.city ?? '';
    stateController.text = address?.state ?? '';

    if (address == null) {
      state = state.copyWith(selectedType: 'Home', setDefault: false);
    } else {
      final selectedType = (address.addressCategory?.toLowerCase() == 'work') ? 'Work' : 'Home';
      state = state.copyWith(selectedType: selectedType, setDefault: address.isDefault ?? false);
    }
  }

  void selectType(String type) => state = state.copyWith(selectedType: type);

  void toggleDefault() => state = state.copyWith(setDefault: !state.setDefault);

  Future<void> saveAddress() async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    final fullName = fullNameController.text.trim();
    final phone = phoneController.text.trim();
    final address = addressController.text.trim();
    final landmark = landmarkController.text.trim();
    final pincode = pincodeController.text.trim();
    final city = cityController.text.trim();
    final stateStr = stateController.text.trim();

    Map<String, dynamic> addressData = {
      "addressType": state.selectedType.toLowerCase(),
      "fullName": fullName,
      "mobile": phone,
      "completeAddress": address,
      "city": city,
      "state": stateStr,
      "pinCode": pincode,
      "isDefault": state.setDefault,
    };

    if (appController.defaultAddress.value.id == null) {
      addressData["isDefault"] = true;
    }

    if (landmark.isNotEmpty) {
      addressData["landmark"] = landmark;
    }

    try {
      var resp = await ApiCall.post(UrlApi.address, addressData);
      LoggerUtil.instance.e(resp);
      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == "success") {
        appRouter.pop();
        Get.find<SocketService>().addEvent({"event": KeyUtil.refreshAddressList, "value": null});
        SnackBarHelper.success("Address added successfully.");
      } else {
        SnackBarHelper.error("${responseModel.message} 104" ?? "Failed to add address. Please try again.");
      }
    } catch (e) {
      appRouter.pop();
      Logger().e(e);
    } finally {
      LoadingPage.close();
    }
  }

  Future<void> updateAddress(String addressId) async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    final fullName = fullNameController.text.trim();
    final phone = phoneController.text.trim();
    final address = addressController.text.trim();
    final landmark = landmarkController.text.trim();
    final pincode = pincodeController.text.trim();
    final city = cityController.text.trim();
    final stateStr = stateController.text.trim();

    Map<String, dynamic> addressData = {};

    if (state.selectedType.toLowerCase() != "") {
      addressData["addressType"] = state.selectedType.toLowerCase();
    }
    if (fullName.isNotEmpty) {
      addressData["fullName"] = fullName;
    }
    if (phone.isNotEmpty) {
      addressData["mobile"] = phone;
    }
    if (address.isNotEmpty) {
      addressData["completeAddress"] = address;
    }
    if (landmark.isNotEmpty) {
      addressData["landmark"] = landmark;
    }
    if (city.isNotEmpty) {
      addressData["city"] = city;
    }
    if (stateStr.isNotEmpty) {
      addressData["state"] = stateStr;
    }
    if (pincode.isNotEmpty) {
      addressData["pinCode"] = pincode;
    }
    // if (state.setDefault) {
    //   addressData["isDefault"] = state.setDefault;
    // }

    try {
      var resp = await ApiCall.put("${UrlApi.address}/$addressId", addressData);
      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == "success") {
        AddressData updatedAddress = AddressData(
          id: addressId,
          addressCategory: state.selectedType.toLowerCase(),
          fullName: fullName,
          mobile: phone,
          completeAddress: address,
          landmark: landmark,
          city: city,
          state: stateStr,
          pinCode: pincode,
          isDefault: state.setDefault,
        );
        appRouter.pop();
        Get.find<SocketService>().addEvent({"event": KeyUtil.refreshAddressList, "value": null});
        Get.find<SocketService>().addEvent({"event": KeyUtil.editAddress, "value": addressId, "data": updatedAddress});
        SnackBarHelper.success("Address updated successfully.");
      } else {
        SnackBarHelper.error(responseModel.message ?? "Failed to update address. Please try again.");
      }
    } catch (e) {
      SnackBarHelper.error("An error occurred. Please try again.");
      LoggerUtil.instance.logError(("An error occurred. Please try again. $e"));
    } finally {
      LoadingPage.close();
    }
  }

  useCurrentLocation() async {
    try {
      LoadingPage.show();
      Position? position = await getCurrentPosition();
      if (position != null) {
        LoadingPage.show();
        await getAddressFromCoordinates(position.latitude, position.longitude);
      }
    } catch (e) {
      LoadingPage.close();
      LoggerUtil.instance.logError(e.toString());
      SnackBarHelper.error("Failed to get current location.");
    } finally {
      LoadingPage.close();
    }
  }

  Future<Position?> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      SnackBarHelper.error("Location services are disabled. Please enable them.");
      await Geolocator.openLocationSettings();
      return null;
    }

    // Check location permission.
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        SnackBarHelper.error("Location permissions are denied.");
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      SnackBarHelper.error("Location permissions are permanently denied. Please enable them in settings.");
      await Geolocator.openAppSettings();
      return null;
    }

    // All good, get the current position.
    return await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.best));
  }

  // In add_address_controller.dart
  Future<void> getAddressFromCoordinates(double latitude, double longitude) async {
    try {
      final String url = "https://maps.googleapis.com/maps/api/geocode/json?latlng=$latitude,$longitude&key=${AppConst.googleMapsApiKey}";

      final response = await Dio().get(url);

      if (response.statusCode == 200 && response.data["status"] == "OK") {
        final results = response.data["results"] as List;
        if (results.isNotEmpty) {
          final firstResult = results[0];
          addressController.text = firstResult["formatted_address"] ?? "";

          final components = firstResult["address_components"] as List;
          for (var component in components) {
            final types = component["types"] as List;
            if (types.contains("locality") || types.contains("sublocality")) {
              cityController.text = component["long_name"] ?? "";
            }
            if (types.contains("administrative_area_level_1")) {
              stateController.text = component["long_name"] ?? "";
            }
            if (types.contains("postal_code")) {
              pincodeController.text = component["long_name"] ?? "";
            }
          }
        }
      } else {
        LoggerUtil.instance.logError("Google Geocoding API Error: ${response.data["status"]} - ${response.data["error_message"]}");
      }
    } catch (e) {
      LoggerUtil.instance.logError("Error in getAddressFromCoordinates: $e");
    }
  }

  @override
  void onClose() {
    fullNameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    landmarkController.dispose();
    pincodeController.dispose();
    cityController.dispose();
    stateController.dispose();
    super.onClose();
  }
}
