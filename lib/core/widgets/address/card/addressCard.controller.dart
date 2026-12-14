import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/widgets/address/add/add_address.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:flutter/material.dart';

import '../../../../services/socket_service.dart';

class AddressCardController extends GetxController {
  Future<void> updateAddress(BuildContext context, AddressData addressData) async {
    await showAddAddressDialog(context, addressData: addressData);
  }

  Future<void> deleteAddress(String addressId) async {
    LoadingPage.show();
    final resp = await ApiCall.delete("${UrlApi.address}/$addressId");
    LoadingPage.close();

    final responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      Get.find<SocketService>().addEvent({"event": KeyUtil.deleteAddress, "value": addressId});
      SnackBarHelper.success("Address deleted successfully.");
    } else {
      SnackBarHelper.error(responseModel.message ?? "Failed to delete address. Please try again.");
    }
  }

  Future<void> setDefaultAddress(String addressId) async {
    LoadingPage.show();
    final resp = await ApiCall.put("${UrlApi.defaultAddress}/$addressId", {});
    LoadingPage.close();

    final responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      Get.find<SocketService>().addEvent({"event": KeyUtil.setDefaultAddress, "value": addressId});
    } else {
      SnackBarHelper.error(responseModel.message ?? "Failed to update default address. Please try again.");
    }
  }
}
