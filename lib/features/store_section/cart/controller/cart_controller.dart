import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/cart.model.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/data_service.dart';

import '../../../../core/helper/dialog_helper.dart';
import '../../checkout/controller/checkout_controller.dart';

class CartController extends GetxController {
  AppController appController = Get.find<AppController>();
  RxList<CartData> cartItems = <CartData>[].obs;
  RxDouble totalAmount = 0.0.obs;
  RxDouble subtotalAmount = 0.0.obs;
  RxDouble savingsAmount = 0.0.obs;
  RxDouble taxableAmount = 0.0.obs;
  RxDouble sgstAmount = 0.0.obs;
  RxDouble cgstAmount = 0.0.obs;
  RxDouble totalTaxAmount = 0.0.obs;
  RxDouble platformFeeAmount = 0.0.obs;
  RxDouble productDiscountOnlyAmount = 0.0.obs;
  RxDouble shippingFees = 0.0.obs;
  RxBool showButton = false.obs;
  RxBool addedByAdmin = false.obs;
  RxBool hasFetchedCartItems = false.obs;
  RxBool isLoading = false.obs;

  @override
  void onReady() {
    super.onReady();
    if (!hasFetchedCartItems.value) {
      fetchCartItems(showLoadingDialog: false);
    }
  }

  @override
  void onClose() {
    cartItems.clear();
    hasFetchedCartItems.value = false;
    super.onClose();
  }

  Future<void> fetchCartItems({bool showLoadingDialog = true}) async {
    try {
      if (showLoadingDialog) {
        LoadingPage.show();
      } else {
        isLoading.value = true;
      }
      var resp = await ApiCall.get("${UrlApi.cart}?addedByAdmin=${addedByAdmin.value}");
      LoggerUtil.instance.i(resp);
      CartModel cartModel = CartModel.fromJson(resp);
      if (cartModel.status == "success") {
        cartItems.clear();
        cartItems.addAll(cartModel.data ?? []);
        if (appController.defaultAddress.value.id != null) {
          await fetchShippingFee();
        } else {
          calculateAmount();
        }
      } else {
        hasFetchedCartItems.value = true;
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching cart items: $e");
      hasFetchedCartItems.value = true;
    } finally {
      if (showLoadingDialog) {
        LoadingPage.close();
      } else {
        isLoading.value = false;
      }
    }
    return;
  }

  Future<void> fetchShippingFee() async {
    final addressId = appController.defaultAddress.value.id;
    if (addressId == null) {
      calculateAmount();
      return;
    }

    String api = UrlApi.shippingFee;
    Map<String, dynamic> payload = {
      "addressId": addressId,
      "products": cartItems.map((item) => {"id": item.productId?.id ?? "", "quantity": item.quantity ?? 1}).toList(),
    };
    try {
      final resp = await ApiCall.post(api, payload);
      final responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == "success") {
        shippingFees.value = (responseModel.data ?? 0).toDouble();
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching shipping fee in cart: $e");
    } finally {
      calculateAmount();
    }
  }

  void calculateAmount() {
    num currentSubtotal = 0; // sellingPrice * quantity
    num currentProductDiscount = 0; // discount * quantity
    num currentTaxable = 0; // taxablePrice * quantity
    num currentSGST = 0; // (taxablePrice * quantity * sgst) / 100
    num currentCGST = 0; // (taxablePrice * quantity * cgst) / 100
    num currentTotalTax = 0; // (sellingPrice - taxablePrice) * quantity

    for (final item in cartItems) {
      final sellingPrice = item.productId?.pricingAndOffers?.sellingPrice ?? 0;
      final discount = item.productId?.pricingAndOffers?.discount ?? 0;
      final taxablePrice = item.productId?.pricingAndOffers?.taxablePrice ?? 0;
      final sgstPercentage = item.productId?.pricingAndOffers?.sgst ?? 0;
      final cgstPercentage = item.productId?.pricingAndOffers?.cgst ?? 0;
      final qty = item.quantity ?? 0;

      currentSubtotal += sellingPrice * qty;
      currentProductDiscount += discount * qty;
      currentTaxable += taxablePrice * qty;
      currentSGST += (taxablePrice * qty * sgstPercentage) / 100;
      currentCGST += (taxablePrice * qty * cgstPercentage) / 100;
      currentTotalTax += (sellingPrice - taxablePrice) * qty;
    }

    final freeDeliveryThreshold = appController.appConfig.freeDeliveryOn ?? 0;
    final platformFee = appController.appConfig.platformFee ?? 0;

    double currentShipping = 0;
    if (currentSubtotal >= freeDeliveryThreshold && freeDeliveryThreshold > 0) {
      currentShipping = 0;
    } else if (shippingFees.value > 0) {
      currentShipping = shippingFees.value;
    } else {
      final rates = appController.appConfig.shippingRates ?? [];
      for (var rate in rates) {
        if (currentSubtotal >= (rate.startRange ?? 0) && currentSubtotal <= (rate.endRange ?? double.infinity)) {
          currentShipping = rate.shippingRate?.toDouble() ?? 0;
          break;
        }
      }
    }

    num intermediateTotal = currentSubtotal + platformFee + (appController.defaultAddress.value.id != null ? currentShipping : 0);
    if (intermediateTotal < 0) intermediateTotal = 0;

    subtotalAmount.value = currentSubtotal.toDouble();
    productDiscountOnlyAmount.value = currentProductDiscount.toDouble();
    savingsAmount.value = currentProductDiscount.toDouble();
    taxableAmount.value = currentTaxable.toDouble();
    sgstAmount.value = currentSGST.toDouble();
    cgstAmount.value = currentCGST.toDouble();
    totalTaxAmount.value = currentTotalTax.toDouble();
    platformFeeAmount.value = platformFee.toDouble();
    shippingFees.value = currentShipping;
    totalAmount.value = intermediateTotal.toDouble();
  }

  void increaseQuantity(int index, String id) {
    num newQuantity = (cartItems[index].quantity ?? 0) + 1;

    final maxOrderQty = cartItems[index].productId?.inventory?.maxOrderQuantity;
    final stockQty = cartItems[index].productId?.inventory?.stockQuantity;

    if (maxOrderQty != null && newQuantity > maxOrderQty) {
      SnackBarHelper.error("Cannot exceed maximum order quantity of $maxOrderQty");
      return;
    }
    if (stockQty != null && newQuantity > stockQty) {
      SnackBarHelper.error("Cannot exceed available stock of $stockQty");
      return;
    }

    updateQuantity(id, newQuantity, index);
  }

  void decreaseQuantity(int index, String id) {
    num newQuantity = (cartItems[index].quantity ?? 0) - 1;
    final minOrderQty = cartItems[index].productId?.inventory?.minOrderQuantity ?? 1;

    if (newQuantity < minOrderQty) {
      return;
    }
    updateQuantity(id, newQuantity, index);
  }

  Future<void> updateQuantity(String id, num quantity, int index) async {
    Map<String, dynamic> data = {"quantity": quantity};

    try {
      LoadingPage.show();
      var resp = await ApiCall.put("${UrlApi.cart}/$id", data);
      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == "success") {
        cartItems[index].setQuantity = quantity;
        cartItems.refresh();
        await fetchShippingFee();
        calculateAmount();
      } else {
        SnackBarHelper.error(responseModel.message ?? "Failed to update address");
      }
    } catch (e) {
      LoggerUtil.instance.e("Error updating quantity: $e");
      SnackBarHelper.error("Failed to update quantity");
      return;
    } finally {
      LoadingPage.close();
    }

    return;
  }

  Future<void> removeAllFromCart() async {
    try {
      LoadingPage.show();
      var resp = await ApiCall.delete(UrlApi.cart);

      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == "success") {
        cartItems.clear();
        Get.find<AppController>().fetchCartCount();
        Get.find<DataController>().cartItems.clear();
      } else {
        SnackBarHelper.error(responseModel.message ?? "Failed to remove items from cart");
      }
    } catch (e) {
      LoggerUtil.instance.e("Error removing item from cart: $e");
      SnackBarHelper.error("Failed to remove item from cart");
      return;
    } finally {
      LoadingPage.close();
    }

    return;
  }

  Future<void> removeFromCart(int index) async {
    cartItems.refresh();
    String cartId = cartItems[index].id ?? "";
    try {
      LoadingPage.show();
      var resp = await ApiCall.delete("${UrlApi.cart}/$cartId");

      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == "success") {
        cartItems.removeAt(index);
        cartItems = cartItems;
        showButton = RxBool(cartItems.isNotEmpty);
        calculateAmount();
        Get.find<AppController>().fetchCartCount();
        Get.find<DataController>().cartItems.removeWhere((item) => item.id == cartId);
      } else {
        SnackBarHelper.error(responseModel.message ?? "Failed to remove item from cart");
      }
    } catch (e) {
      LoggerUtil.instance.e("Error removing item from cart: $e");
      SnackBarHelper.error("Failed to remove item from cart");
      return;
    } finally {
      LoadingPage.close();
    }

    return;
  }

  void proceedToCheckout(BuildContext context) {
    if (appController.isGuest) {
      DialogHelper.showGuestLoginDialog(context);
      return;
    }
    Get.delete<CheckoutController>();
    appRouter.pushNamed(AppRoutes.checkout, extra: {"cartItems": cartItems});
  }

  void navigateToProductDetails(String productId) {
    if (productId.isEmpty) return;
    appRouter.pushNamed(AppRoutes.productDetails, extra: {"productId": productId});
  }

  // ----------Utility Functions----------
  bool increaseQtyStatus(num? maxQty, num? stockQty, num qty) {
    num nextQty = qty + 1;
    if (maxQty != null && nextQty > maxQty) return false;
    if (stockQty != null && nextQty > stockQty) return false;
    return true;
  }

  bool decreaseQtyStatus(num? minQty, num? stockQty, num qty) {
    num nextQty = qty - 1;
    num effectiveMinQty = minQty ?? 1;
    if (nextQty < effectiveMinQty) return false;
    return true;
  }
}
