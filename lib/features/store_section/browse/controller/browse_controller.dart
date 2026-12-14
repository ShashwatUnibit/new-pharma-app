import 'dart:async';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/const/enum.const.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/core/widgets/filter_product/filter_bottom_sheet.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:flutter/material.dart';

class BrowseController extends GetxController {
  final isLoading = false.obs;
  final sortType = "none".obs;
  final filterQuery = "".obs;
  final RxList<ProductData> products = <ProductData>[].obs;

  final selectedDiscount = 0.obs;
  final selectedRating = 0.obs;

  int currentPage = 1;
  int futurePage = 1;
  String query = "";
  StreamSubscription? _socketSubscription;

  void onInitialize() {
    super.onInit();
    _socketSubscription = Get.find<SocketService>().stream.listen((event) {
      LoggerUtil.instance.i("BrowsePage- Socket Event: $event");
      streamUpdate(event);
    });
  }

  @override
  void onClose() {
    _socketSubscription?.cancel();
    super.onClose();
  }

  void init(String query) {
    this.query = query;
    reset();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    String apiUrl = UrlApi.products;
    apiUrl += "?page=$currentPage&limit=10";

    if (query.isNotEmpty) apiUrl += query.replaceAll("?", "&");

    if (sortType.value != "none") apiUrl += "&sortBy=${sortType.value}";
    if (filterQuery.value.isNotEmpty) apiUrl += filterQuery.value;
    LoggerUtil.instance.i('Fetching products from: $apiUrl');
    isLoading.value = true;
    try {
      final resp = await ApiCall.get(apiUrl);
      ProductModel productModel = ProductModel.fromJson(resp);
      if (productModel.status == ApiStatus.success.name) {
        products.addAll(productModel.data?.products ?? []);
        futurePage++;
      }
    } on Exception catch (e) {
      LoggerUtil.instance.e('Error fetching products: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void onPageEnd() {
    if (futurePage > currentPage) {
      currentPage = futurePage;
      fetchProducts();
    }
  }

  void filter(BuildContext context) {
    FilterBottomSheetComponent.show(
      context,
      discount: selectedDiscount,
      rating: selectedRating,
      onReset: () {
        resetFilters();
        applyFilters();
      },
      onApply: () {
        applyFilters();
      },
    );
  }

  void applyFilters() {
    reset();
    filterQuery.value = "";
    List<String> filters = [];
    if (selectedDiscount.value != 0) {
      filters.add("discount_${selectedDiscount.value}");
    }
    if (selectedRating.value != 0) {
      filters.add("star_${selectedRating.value}");
    }

    if (filters.isNotEmpty) {
      filterQuery.value = "&filter=${filters.join(",")}";
    }

    LoggerUtil.instance.i('Applied filter query: ${filterQuery.value}');
    fetchProducts();
  }

  void resetFilters() {
    selectedDiscount.value = 0;
    selectedRating.value = 0;
  }

  void changeSortFilter(String sort) {
    sortType.value = sort;
    reset();
    fetchProducts();
  }

  void reset() {
    currentPage = 1;
    futurePage = 1;
    products.clear();
  }

  void streamUpdate(Map<String, dynamic> event) {
    if (event["key"] == KeyUtil.wishAction) {
      String affectedProductId = event["data"]["productId"] ?? "";
      String wishId = event["data"]["wishId"] ?? "";

      for (var product in products) {
        if (product.id == affectedProductId) {
          if (product.dynamicAttributes == null) {
            product.setDynamicAttributes = DynamicAttributes();
          }
          product.dynamicAttributes?.setIsInWishlist = wishId;
        }
      }
      products.refresh();
    }
  }
}
