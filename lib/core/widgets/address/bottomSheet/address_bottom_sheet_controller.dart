import 'dart:async';
import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:flutter/material.dart';

class AddressBottomSheetState {
  final List<AddressData> addresses;
  final bool isLoading;
  final String selectedAddressId;

  AddressBottomSheetState({this.addresses = const [], this.isLoading = false, this.selectedAddressId = ""});

  AddressBottomSheetState copyWith({List<AddressData>? addresses, bool? isLoading, String? selectedAddressId}) {
    return AddressBottomSheetState(addresses: addresses ?? this.addresses, isLoading: isLoading ?? this.isLoading, selectedAddressId: selectedAddressId ?? this.selectedAddressId);
  }
}

class AddressBottomSheetController extends GetxController {
  final _state = AddressBottomSheetState().obs;
  AddressBottomSheetState get state => _state.value;
  set state(AddressBottomSheetState value) => _state.value = value;

  int currentPage = 1;
  int totalPages = 1;
  StreamSubscription? _socketSubscription;

  @override
  void onInit() {
    super.onInit();
    _socketSubscription = Get.find<SocketService>().stream.listen((event) {
      streamUpdate(event);
    });
  }

  @override
  void onClose() {
    _socketSubscription?.cancel();
    super.onClose();
  }

  void init(String selectedId) {
    currentPage = 1;
    totalPages = 1;
    state = AddressBottomSheetState(selectedAddressId: selectedId);
    fetchAddresses();
  }

  void streamUpdate(Map<String, dynamic> event) {
    if (event['event'] == KeyUtil.refreshAddressList) {
      state = state.copyWith(addresses: [], isLoading: false);
      currentPage = 1;
      totalPages = 1;
      fetchAddresses();
    }
    if (event['event'] == KeyUtil.deleteAddress) {
      final deletedId = event['value'] as String? ?? "";
      final updated = state.addresses.where((a) => a.id != deletedId).toList();
      state = state.copyWith(addresses: updated);
      if (updated.isEmpty) {
        currentPage = 1;
        onScrollEnd();
      }
    }
    if (event['event'] == KeyUtil.setDefaultAddress) {
      final defaultId = event['value'] as String? ?? "";
      final updated = state.addresses.map((address) {
        address.setIsDefault = address.id == defaultId;
        return address;
      }).toList();
      state = state.copyWith(addresses: updated);
    }
  }

  void onScrollEnd() {
    if (currentPage < totalPages) {
      currentPage += 1;
      fetchAddresses();
    }
  }

  Future<void> fetchAddresses() async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true);
    try {
      final resp = await ApiCall.get("${UrlApi.address}?page=$currentPage&limit=10");

      final addressModel = AddressModel.fromJson(resp);
      if (addressModel.status == "success") {
        totalPages = (addressModel.data?.pagination?.pages ?? 1).toInt();
        state = state.copyWith(addresses: [...state.addresses, ...addressModel.data?.addresses ?? []]);
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void selectAddress(AddressData address) {
    if (address.id != state.selectedAddressId) {
      Get.find<SocketService>().addEvent({'event': KeyUtil.addressSelected, 'value': address});
    }
    appRouter.pop();
  }
}
