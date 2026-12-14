import 'dart:async';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/core/widgets/address/bottomSheet/address_bottom_sheet.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:drHeals/data/models/cart.model.dart';
import 'package:drHeals/data/models/coupon.model.dart';
import 'package:drHeals/data/models/placeOrder.model.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:drHeals/data/models/shipping.model.dart';
import 'package:drHeals/features/store_section/checkout/widgets/all_coupon_bottom_sheet.dart';
import 'package:flutter/material.dart';
import '../../../../services/app_service.dart';
import '../../../../services/data_service.dart';
import '../../../../services/socket_service.dart';
import '../../../../core/payment/razorpay.controller.dart';

class CheckoutController extends GetxController {
  final Rxn<AddressData> selectedAddress = Rxn<AddressData>();
  final RxList<CartData> checkoutItems = <CartData>[].obs;
  final RxList<CouponData> couponList = <CouponData>[].obs;
  final RxBool isCouponLoading = false.obs;
  final RxDouble shippingFees = 0.0.obs;
  final RxString appliedCouponId = ''.obs;
  final RxString appliedCouponCode = ''.obs;
  final RxInt selectedPaymentMethod = 1.obs;
  final RxBool useWalletBalance = false.obs;
  final Rxn<ShippingData> shippingData = Rxn<ShippingData>();
  final RxString shippingError = ''.obs;
  final RxDouble subTotalAmount = 0.0.obs;
  final RxDouble taxableAmount = 0.0.obs;
  final RxDouble sgstAmount = 0.0.obs;
  final RxDouble cgstAmount = 0.0.obs;
  final RxDouble totalTaxAmount = 0.0.obs;
  final RxDouble discountAmount = 0.0.obs;
  final RxDouble productDiscountOnlyAmount = 0.0.obs;
  final RxDouble couponDiscountAmount = 0.0.obs;
  final RxDouble cashbackAmount = 0.0.obs;
  final RxDouble platformFeeAmount = 0.0.obs;
  final RxDouble totalAmount = 0.0.obs;
  final RxBool isFreeDelivery = false.obs;
  final RxnString productId = RxnString();
  final RxnInt quantity = RxnInt();
  final RxString orderFor = "Myself".obs;
  final TextEditingController patientNameController = TextEditingController();
  final RxBool isPrescriptionRequired = false.obs;
  final RxBool dontHavePrescription = false.obs;
  final RxList<XFile> prescriptionImages = <XFile>[].obs;
  final RxDouble walletBalanceUsed = 0.0.obs;
  final AppController appController = Get.find<AppController>();

  final ScrollController scrollController = ScrollController();
  final TextEditingController couponController = TextEditingController();
  StreamSubscription? _socketSubscription;

  @override
  void onInit() {
    super.onInit();
    resetData();
    Future.microtask(() {
      getDefaultAddress();
      fetchAvailableCouponForProducts();
      calculateAmounts();
    });
    _socketSubscription = Get.find<SocketService>().stream.listen((event) {
      streamUpdate(event);
    });
  }

  void resetData() {
    selectedAddress.value = null;
    checkoutItems.clear();
    couponList.clear();
    shippingFees.value = 0.0;
    appliedCouponId.value = '';
    appliedCouponCode.value = '';
    selectedPaymentMethod.value = 1;
    useWalletBalance.value = false;
    shippingData.value = null;
    shippingError.value = '';
    subTotalAmount.value = 0.0;
    taxableAmount.value = 0.0;
    sgstAmount.value = 0.0;
    cgstAmount.value = 0.0;
    totalTaxAmount.value = 0.0;
    discountAmount.value = 0.0;
    productDiscountOnlyAmount.value = 0.0;
    couponDiscountAmount.value = 0.0;
    cashbackAmount.value = 0.0;
    platformFeeAmount.value = 0.0;
    totalAmount.value = 0.0;
    isFreeDelivery.value = false;
    productId.value = null;
    quantity.value = null;
    orderFor.value = "Myself";
    patientNameController.clear();
    isPrescriptionRequired.value = false;
    dontHavePrescription.value = false;
    prescriptionImages.clear();
    walletBalanceUsed.value = 0.0;
    couponController.clear();
  }

  @override
  void onClose() {
    _socketSubscription?.cancel();
    scrollController.dispose();
    super.onClose();
  }

  void getIsPrescriptionRequired(List<CartData> cartItems) {
    for (final item in cartItems) {
      if (item.productId?.descriptions?.isPrescriptionRequired ?? false) {
        isPrescriptionRequired.value = true;
        return;
      }
    }
  }

  Future<void> pickPrescriptionImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();
    if (images.isNotEmpty) {
      prescriptionImages.addAll(images);
    }
  }

  void removePrescriptionImage(int index) {
    if (index >= 0 && index < prescriptionImages.length) {
      prescriptionImages.removeAt(index);
    }
  }

  void toggleWalletUsage() {
    final paymentOptions = appController.state.appConfig.paymentMethodOptions ?? [];
    final selectedMethodName = paymentOptions.isNotEmpty && selectedPaymentMethod.value < paymentOptions.length ? paymentOptions[selectedPaymentMethod.value].paymentMethod?.toLowerCase() ?? "" : "";

    if (selectedMethodName == "cod") {
      SnackBarHelper.error("Wallet balance cannot be used with Cash on Delivery");
      return;
    }

    useWalletBalance.value = !useWalletBalance.value;
    calculateAmounts();
  }

  void streamUpdate(Map<String, dynamic> event) {
    LoggerUtil.instance.i("Checkout Socket Event: $event");
    if (event['event'] == KeyUtil.addressSelected) {
      final AddressData addressData = event['value'];
      selectedAddress.value = addressData;
      fetchShippingFee();
    }
    if (event['event'] == KeyUtil.deleteAddress) {
      final String affectedId = event['value'] ?? '';
      if (selectedAddress.value?.id == affectedId) {
        selectedAddress.value = null;
        shippingData.value = null;
        shippingError.value = '';
      }
    } else if (event['event'] == KeyUtil.setDefaultAddress || event['event'] == KeyUtil.refreshAddressList) {
      getDefaultAddress();
      fetchShippingFee();
    }

    if (event['event'] == KeyUtil.editAddress) {
      final String affectedId = event['value'] ?? '';
      final AddressData updatedAddress = event['data'];
      if (selectedAddress.value?.id == affectedId) {
        selectedAddress.value = updatedAddress;
        fetchShippingFee();
      }
    }
  }

  Future<void> getDefaultAddress() async {
    final resp = await ApiCall.get(UrlApi.defaultAddress);
    Logger().e(resp);
    final responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      final addressData = AddressData.fromJson(responseModel.data);
      selectedAddress.value = addressData;
      await fetchShippingFee();
    }
  }

  Future<void> changeAddress(BuildContext context) async {
    await showAddressBottomSheet(context, selectedId: selectedAddress.value?.id ?? '');
  }

  Future<void> fetchShippingFee() async {
    if (selectedAddress.value == null) return;

    String api = UrlApi.shippingFee;

    Map<String, dynamic> productDetailsForDelivery = {
      "addressId": selectedAddress.value?.id ?? '',
      "products": checkoutItems.map((item) => {"id": item.productId?.id ?? "", "quantity": item.quantity ?? 1}).toList(),
    };
    try {
      // LoadingPage.show();
      final resp = await ApiCall.post(api, productDetailsForDelivery);

      Logger().e(resp);

      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == "success") {
        shippingFees.value = responseModel.data.toDouble() ?? 0;
        calculateAmounts();
      } else {
        shippingData.value = ShippingData();
        shippingError.value = responseModel.message ?? "Failed to fetch shipping fee";
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching shipping fee: $e");
    } finally {
      // LoadingPage.close();
    }
  }

  Future<void> fetchAvailableCouponForProducts() async {
    if (isCouponLoading.value) return;
    try {
      isCouponLoading.value = true;
      Map<String, dynamic> productDetailsForCoupon = {};
      List<Map<String, dynamic>> products = [];

      for (var item in checkoutItems) {
        products.add({"id": item.productId?.id ?? "", "quantity": item.quantity ?? 1, "discountPercentage": item.productId?.pricingAndOffers?.discountPercentage ?? 0});
      }
      productDetailsForCoupon["products"] = products;
      var response = await ApiCall.post(UrlApi.couponByProducts, productDetailsForCoupon);
      Logger().e(response);
      CouponModel couponModel = CouponModel.fromJson(response);
      if (couponModel.status == "success") {
        final coupons = couponModel.data ?? [];
        couponList.assignAll(coupons);
        // calculateAmounts();
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching available coupons: $e");
    } finally {
      isCouponLoading.value = false;
    }
  }

  Future<void> applyCouponCode() async {
    final code = couponController.text.trim();
    if (code.isEmpty) return;
    final resp = await ApiCall.get("${UrlApi.couponByCode}/$code");
    Logger().e(resp);
    final responseModel = ResponseModel.fromJson(resp);
    couponController.clear();
    if (responseModel.status == "success") {
      final coupon = CouponData.fromJson(responseModel.data);
      if (canApply(coupon)) {
        appliedCouponId.value = coupon.sId ?? '';
        appliedCouponCode.value = coupon.code ?? '';
        calculateAmounts();
        SnackBarHelper.success("Coupon applied successfully");
      } else {
        SnackBarHelper.error("Coupon cannot be applied");
      }
    } else {
      SnackBarHelper.error(responseModel.message ?? "Failed to apply coupon");
    }
  }

  void viewAllCoupons(BuildContext context) {
    AllCouponsBottomSheetComponent.show(context: context, couponList: couponList, appliedCouponId: appliedCouponId, applyCoupon: applyCoupon);
  }

  void applyCoupon(int index) {
    if (index < 0 || index >= couponList.length) return;
    final coupon = couponList[index];
    if (canApply(coupon)) {
      appliedCouponCode.value = coupon.code ?? '';
      appliedCouponId.value = coupon.sId ?? '';
      calculateAmounts();
    }
  }

  Future<void> removeCoupon() async {
    appliedCouponId.value = '';
    appliedCouponCode.value = '';
    calculateAmounts();
  }

  void calculateAmounts() {
    num currentSubtotal = 0; // sellingPrice * quantity
    num currentProductDiscount = 0; // discount * quantity
    num currentTaxable = 0; // taxablePrice * quantity
    num currentSGST = 0; // (taxablePrice * quantity * sgst) / 100
    num currentCGST = 0; // (taxablePrice * quantity * cgst) / 100
    num currentTotalTax = 0; // (sellingPrice - taxablePrice) * quantity

    for (final item in checkoutItems) {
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

    num couponDiscount = 0;
    final coupon = couponList.where((c) => c.sId == appliedCouponId.value).firstOrNull;
    if (coupon != null) {
      if (coupon.discountType == "PERCENTAGE") {
        num tempDiscount = (currentSubtotal * (coupon.discountValue ?? 0) / 100);
        if (tempDiscount > (coupon.maxDiscountAmount ?? 0)) {
          tempDiscount = coupon.maxDiscountAmount ?? 0;
        }
        couponDiscount = tempDiscount;
      } else if (coupon.discountType == "FLAT") {
        couponDiscount = (coupon.discountValue ?? 0);
      }
    }

    final platformFee = appController.appConfig.platformFee ?? 0;
    final shippingFee = shippingFees.value;

    final paymentOptions = appController.state.appConfig.paymentMethodOptions ?? [];
    final selectedMethodName = paymentOptions.isNotEmpty && selectedPaymentMethod.value < paymentOptions.length ? paymentOptions[selectedPaymentMethod.value].paymentMethod?.toLowerCase() ?? "" : "";
    final isCODSelected = selectedMethodName == "cod";
    final codCharge = isCODSelected ? (appController.appConfig.codCharge ?? 0) : 0;

    num intermediateTotal = currentSubtotal + platformFee + shippingFee + codCharge - couponDiscount;
    if (intermediateTotal < 0) intermediateTotal = 0;

    num walletDeduction = 0;
    if (useWalletBalance.value) {
      final availableWallet = appController.state.userData.wallet ?? 0;
      walletDeduction = (availableWallet >= intermediateTotal) ? intermediateTotal : availableWallet;
    }

    subTotalAmount.value = currentSubtotal.toDouble();
    productDiscountOnlyAmount.value = currentProductDiscount.toDouble();
    discountAmount.value = (currentProductDiscount + couponDiscount).toDouble();
    taxableAmount.value = currentTaxable.toDouble();
    sgstAmount.value = currentSGST.toDouble();
    cgstAmount.value = currentCGST.toDouble();
    totalTaxAmount.value = currentTotalTax.toDouble();
    couponDiscountAmount.value = couponDiscount.toDouble();
    platformFeeAmount.value = platformFee.toDouble();
    walletBalanceUsed.value = walletDeduction.toDouble();
    totalAmount.value = (intermediateTotal - walletDeduction).toDouble();
  }

  bool canApply(CouponData coupon) {
    if (subTotalAmount.value < (coupon.minPurchaseAmount ?? 0)) {
      return false;
    } else {
      return true;
    }
  }

  void selectPaymentMethod(int index) {
    final paymentOptions = Get.find<AppController>().state.appConfig.paymentMethodOptions ?? [];
    if (paymentOptions.isEmpty || index >= paymentOptions.length) return;
    if (!(paymentOptions[index].status ?? false)) return;

    final newMethodName = paymentOptions[index].paymentMethod?.toLowerCase() ?? "";
    if (newMethodName == "cod" && useWalletBalance.value) {
      SnackBarHelper.error("Cash on Delivery cannot be used with Wallet balance");
      return;
    }

    selectedPaymentMethod.value = index;
    calculateAmounts();
  }

  Future<void> placeOrder() async {
    if (selectedAddress.value == null) {
      SnackBarHelper.error("Please select an address");
      return;
    }
    if (isPrescriptionRequired.value && !dontHavePrescription.value && prescriptionImages.isEmpty) {
      SnackBarHelper.error("Please upload prescription or Select don't have a prescription");
      return;
    }
    if (shippingError.value.isNotEmpty) {
      SnackBarHelper.error("Cannot place order due to shipping error");
      return;
    }

    LoadingPage.show();

    try {
      List<String> prescriptionUrls = [];
      bool hasPrescription = !dontHavePrescription.value;

      if (hasPrescription && prescriptionImages.isNotEmpty) {
        for (var image in prescriptionImages) {
          try {
            var imageData = {"images": await dio.MultipartFile.fromFile(image.path, filename: image.path.split('/').last)};
            var resp = await ApiCall.postForm(UrlApi.uploadImage, imageData);
            ResponseModel responseModel = ResponseModel.fromJson(resp);
            if (responseModel.status == "success") {
              final url = responseModel.data["images"] != null && (responseModel.data["images"] as List).isNotEmpty ? responseModel.data["images"][0] : null;
              if (url != null) prescriptionUrls.add(url);
            }
          } catch (e) {
            LoggerUtil.instance.e("Prescription Upload Error: $e");
          }
        }
      }

      final appController = Get.find<AppController>();
      final isMyself = orderFor.value == "Myself";
      final pName = isMyself ? (appController.state.userData.username ?? "") : patientNameController.text;

      final paymentOptions = appController.state.appConfig.paymentMethodOptions ?? [];
      final rawPaymentMethod = paymentOptions.isNotEmpty && selectedPaymentMethod.value < paymentOptions.length ? paymentOptions[selectedPaymentMethod.value].paymentMethod ?? "" : "";

      final data = <String, dynamic>{
        "paymentMethod": rawPaymentMethod.toLowerCase(),
        "addressId": selectedAddress.value?.id ?? '',
        "walletAmountUsed": useWalletBalance.value,
        "orderFor": isMyself ? "myself" : "others",
        "patientName": pName,
        "hasPrescription": hasPrescription,
        "prescriptionUrl": prescriptionUrls,
        "addedByAdmin": false,
      };

      if (appliedCouponId.value.isNotEmpty) data['couponId'] = appliedCouponId.value;

      String apiUrl = UrlApi.orders;
      LoggerUtil.instance.i(apiUrl);
      LoggerUtil.instance.i(data);

      final resp = await ApiCall.post(apiUrl, data);
      LoadingPage.close();
      Logger().e(resp);
      final placeOrderModel = PlaceOrderModel.fromJson(resp);
      if (useWalletBalance.value) {
        appController.fetchUserProfile();
      }
      if (placeOrderModel.status == "success") {
        final appController = Get.find<AppController>();
        appController.fetchCartCount();
        final dataController = Get.find<DataController>();
        for (var item in checkoutItems) {
          dataController.cartItems.removeWhere((cartItem) => cartItem.productId?.id == item.productId?.id);
        }
        dataController.fetchCartItems();
        appliedCouponId.value = "";
        appliedCouponCode.value = "";
        final pgUsed = appController.appConfig.pGUsed;
        if (pgUsed == "RAZORPAY" && placeOrderModel.data?.paymentSummary?.paymentMethod != "cod" && totalAmount.value > 0) {
          final razorpayController = Get.put(RazorpayController());
          razorpayController.openCheckout(
            placeOrder: placeOrderModel.data!,
            contactNumber: appController.state.userData.mobile ?? "",
            deliveryTime: getDeliveryTimeRangeText(shippingData.value?.estimatedDeliveryTimeInDaysRange),
          );
        } else {
          appRouter.goNamed(
            AppRoutes.orderConfirmation,
            extra: {'orderId': placeOrderModel.data?.OID ?? '', 'deliveryTime': getDeliveryTimeRangeText(shippingData.value?.estimatedDeliveryTimeInDaysRange)},
          );
        }
      } else {
        LoggerUtil.instance.e("Place Order Error: ${placeOrderModel.message}");
        SnackBarHelper.error(placeOrderModel.message ?? "Failed to place order");
      }
    } catch (e) {
      LoggerUtil.instance.e("Place Order Error: $e");
      SnackBarHelper.error("An error occurred while placing the order");
    } finally {
      LoadingPage.close();
    }
  }

  void viewPriceDetails() {
    scrollController.animateTo(scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  String getDeliveryTimeRangeText(EstimatedDeliveryTimeInDaysRange? range) {
    String text = "";
    if (range == null) return text;
    if (range.min == null || range.max == null) return text;
    num minDay = range.min!;
    num maxDay = range.max!;
    if (minDay == maxDay) {
      text = "$minDay days";
    } else {
      text = "$minDay - $maxDay days";
    }
    return text;
  }
}
