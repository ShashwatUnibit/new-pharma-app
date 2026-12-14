import 'dart:async';
import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/core/widgets/address/add/add_address.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:flutter/material.dart';


class MyAddressesState {
  List<AddressData> addressesList;
  bool isLoading;
  MyAddressesState({this.addressesList = const [], this.isLoading = false});
  MyAddressesState copyWith({List<AddressData>? addressesList, bool? isLoading}) {
    return MyAddressesState(addressesList: addressesList ?? this.addressesList, isLoading: isLoading ?? this.isLoading);
  }
}

class MyAddressesController extends GetxController {
  final _state = MyAddressesState().obs;
  MyAddressesState get state => _state.value;
  set state(MyAddressesState value) => _state.value = value;

  int currentPage = 1;
  int totalPages = 1;

  StreamSubscription? _socketSubscription;

  @override
  void onInit() {
    super.onInit();
    _socketSubscription = Get.find<SocketService>().stream.listen((event) {
      streamUpdate(event);
    });
    fetchAddresses();
  }

  @override
  void onClose() {
    _socketSubscription?.cancel();
    super.onClose();
  }

  void streamUpdate(Map<String, dynamic> event) {
    if (event['event'] == KeyUtil.refreshAddressList) {
      currentPage = 1;
      state = state.copyWith(addressesList: []);
      fetchAddresses();
    }
    if (event['event'] == KeyUtil.deleteAddress) {
      String deletedAddressId = event['value'];
      List<AddressData> addressesList = List.from(state.addressesList);
      addressesList.removeWhere((address) => address.id == deletedAddressId);
      state = state.copyWith(addressesList: addressesList);
      if (addressesList.isEmpty) {
        currentPage = 0;
        onScrollEnd();
      }
    }
    if (event['event'] == KeyUtil.setDefaultAddress) {
      String defaultAddressId = event['value'];
      List<AddressData> addressesList = List.from(state.addressesList);
      for (var address in addressesList) {
        if (address.id == defaultAddressId) {
          address.setIsDefault = true;
        } else {
          address.setIsDefault = false;
        }
      }
      state = state.copyWith(addressesList: addressesList);
    }
  }

  Future<void> fetchAddresses() async {
    try {
      state = state.copyWith(isLoading: true);
      var resp = await ApiCall.get("${UrlApi.address}?page=$currentPage&limit=10");

      AddressModel addressModel = AddressModel.fromJson(resp);
      if (addressModel.status == "success") {
        state = state.copyWith(addressesList: [...state.addressesList, ...?addressModel.data?.addresses]);
        totalPages = (addressModel.data?.pagination?.pages ?? 1).toInt();
      }
    } catch (e) {
      LoggerUtil.instance.e("MyAddressesController.fetchAddresses error: $e");
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void onScrollEnd() {
    if (currentPage < totalPages && !state.isLoading) {
      currentPage += 1;
      fetchAddresses();
    }
  }

  void addNewAddress(BuildContext context) {
    showAddAddressDialog(context);
  }

  void editAddress(BuildContext context, AddressData addressData) {
    showAddAddressDialog(context, addressData: addressData);
  }
}
