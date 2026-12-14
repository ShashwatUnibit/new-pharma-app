import 'dart:async';
import 'package:drHeals/data/models/prescriptionCart.model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:logger/logger.dart';
import 'package:dio/dio.dart' as dio;
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/data/models/prescriptionOrder.model.dart';
import 'package:drHeals/data/models/updatePic.model.dart';
import 'package:drHeals/services/socket_service.dart';
import '../../../core/api/call.api.dart';
import '../../../core/api/url.api.dart';
import '../../../core/helper/loading_helper.dart';
import '../../../core/payment/razorpay.controller.dart';
import '../../../core/utils/logger.util.dart';
import '../../../data/models/clearPrescription.model.dart';
import '../../../data/models/coupon.model.dart';
import '../../../data/models/placeOrder.model.dart';
import '../../../data/models/response.model.dart';
import '../../../data/models/shipping.model.dart';
import '../../../services/app_service.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import '../../store_section/checkout/widgets/all_coupon_bottom_sheet.dart';

class PrescriptionController extends GetxController {
  final PageController pageController = PageController();
  final ImagePicker _picker = ImagePicker();
  final Rx<AddressData> selectedAddress = AddressData().obs;
  final RxBool isLoading = true.obs;

  RxDouble totalAmount = 0.0.obs;
  RxDouble totalCost = 0.0.obs;
  StreamSubscription? _socketSubscription;
  final Rx<PrescriptionOrderData> prescriptionOrderData = PrescriptionOrderData().obs;
  RxList<PrescriptionCartData> cartItems = <PrescriptionCartData>[].obs;

  final RxInt rxSelectedTab = 0.obs;
  final rxUploadedImages = <XFile>[].obs;
  final AppController appController = Get.find<AppController>();

  // Checkout State
  final RxList<CouponData> couponList = <CouponData>[].obs;
  final RxBool isCouponLoading = false.obs;
  final RxString appliedCouponId = ''.obs;
  final RxString appliedCouponCode = ''.obs;
  final RxInt selectedPaymentMethod = 1.obs;
  final RxBool useWalletBalance = false.obs;
  final Rxn<ShippingData> shippingData = Rxn<ShippingData>();
  final RxString shippingError = ''.obs;
  final RxDouble discountAmount = 0.0.obs;
  final RxDouble cashbackAmount = 0.0.obs;
  final RxDouble platformFeeAmount = 0.0.obs;
  final RxDouble walletBalanceUsed = 0.0.obs;
  final RxDouble subTotalAmount = 0.0.obs;
  final RxDouble productDiscountOnlyAmount = 0.0.obs;
  final RxDouble taxableAmount = 0.0.obs;
  final RxDouble sgstAmount = 0.0.obs;
  final RxDouble cgstAmount = 0.0.obs;
  final RxDouble totalTaxAmount = 0.0.obs;
  final RxDouble shippingFees = 0.0.obs;
  final RxDouble couponDiscountAmount = 0.0.obs;
  final RxBool isFreeDelivery = false.obs;
  final RxBool isPrescriptionRequired = false.obs;

  void onInitialize() {
    getDefaultAddress();
    _socketSubscription = Get.find<SocketService>().stream.listen((event) {
      if (event['event'] == KeyUtil.addressSelected) {
        Logger().e(event);
        selectedAddress.value = event['value'] as AddressData;
      } else if (event['event'] == KeyUtil.setDefaultAddress || event['event'] == KeyUtil.refreshAddressList || event['event'] == KeyUtil.editAddress) {
        getDefaultAddress();
      } else if (event['event'] == KeyUtil.deleteAddress) {
        if (selectedAddress.value.id == event['value']) {
          getDefaultAddress();
        }
      }
    });
  }

  @override
  void onClose() {
    pageController.dispose();
    _socketSubscription?.cancel();
    scrollController.dispose();
    super.onClose();
  }

  // Checkout State
  final rxOrderFor = "myself".obs; // myself, other
  final patientNameController = TextEditingController();
  final rxPaymentMethod = "online".obs; // online, cod, wallet

  final ScrollController scrollController = ScrollController();
  final TextEditingController couponController = TextEditingController();

  void onTabChanged(int index) {
    rxSelectedTab.value = index;
    pageController.animateToPage(index, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  Future<void> getDefaultAddress() async {
    final resp = await ApiCall.get(UrlApi.defaultAddress);
    Logger().e(resp);
    ResponseModel responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success" && responseModel.data != null) {
      final addressData = AddressData.fromJson(responseModel.data);
      selectedAddress.value = addressData;
    } else {
      selectedAddress.value = AddressData();
    }
  }

  Future<void> fetchShippingFee() async {
    String api = UrlApi.shippingFee;

    final currentItems = cartItems;
    if (currentItems.isEmpty) {
      shippingFees.value = 0.0;
      calculateAmounts();
      return;
    }

    Map<String, dynamic> productDetailsForDelivery = {
      "addressId": selectedAddress.value.id ?? '',
      "products": currentItems.map((item) => {"id": item.productId?.id ?? item.productId?.sId ?? "", "quantity": item.quantity ?? 1}).toList(),
    };
    try {
      // LoadingPage.show();
      Logger().e(productDetailsForDelivery);
      final resp = await ApiCall.post(api, productDetailsForDelivery);

      Logger().e(resp);

      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == "success") {
        shippingFees.value = (responseModel.data as num?)?.toDouble() ?? 0.0;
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

  Future<void> pickImage(ImageSource source) async {
    if (rxUploadedImages.length >= 5) {
      SnackBarHelper.error("Maximum 5 files allowed");
      return;
    }
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        rxUploadedImages.add(image);
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  Future<void> pickPDF() async {
    if (rxUploadedImages.length >= 5) {
      SnackBarHelper.error("Maximum 5 files allowed");
      return;
    }
    try {
      final FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);
      if (result != null && result.files.single.path != null) {
        rxUploadedImages.add(XFile(result.files.single.path!));
      }
    } catch (e) {
      debugPrint("Error picking PDF: $e");
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < rxUploadedImages.length) {
      rxUploadedImages.removeAt(index);
    }
  }

  void selectAddress(AddressData address) {
    selectedAddress.value = address;
  }

  void increaseQuantity(int index, String id) {
    final currentItems = cartItems;
    if (index < 0 || index >= currentItems.length) return;

    final currentQty = currentItems[index].quantity ?? 0;

    num newQuantity = currentQty + 1;

    final maxOrderQty = currentItems[index].productId?.inventory?.maxOrderQuantity;
    final stockQty = currentItems[index].productId?.inventory?.stockQuantity;

    if (maxOrderQty != null && newQuantity > maxOrderQty) {
      SnackBarHelper.error("Cannot exceed maximum order quantity of $maxOrderQty");
      return;
    }
    if (stockQty != null && newQuantity > stockQty) {
      SnackBarHelper.error("Cannot exceed available stock of $stockQty");
      return;
    }

    updateQuantityToServer(id, newQuantity, index);
  }

  void decreaseQuantity(int index, String id) {
    final currentItems = cartItems;
    if (index < 0 || index >= currentItems.length) return;

    final currentQty = currentItems[index].quantity ?? 0;

    Logger().e(currentItems.length);
    if (currentItems.length <= 1 && currentQty <= 1) {
      SnackBarHelper.error("At least 1 product with 1 quantity should be in the cart");
      return;
    }
    if (currentQty <= 1) {
      removeFromCart(index);
      return;
    }

    num newQuantity = currentQty - 1;
    final minOrderQty = currentItems[index].productId?.inventory?.minOrderQuantity ?? 1;

    if (newQuantity < minOrderQty) {
      return;
    }
    updateQuantityToServer(id, newQuantity, index);
  }

  Future<void> removeFromCart(int index) async {
    final currentItems = cartItems;
    if (index < 0 || index >= currentItems.length) return;

    String cartId = currentItems[index].id ?? currentItems[index].sId ?? "";
    try {
      LoadingPage.show();
      var resp = await ApiCall.delete("${UrlApi.cart}/$cartId");

      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == "success") {
        currentItems.removeAt(index);
        currentItems.refresh();
        fetchCoupon();
        calculateAmounts();
        fetchShippingFee();
        Get.find<AppController>().fetchCartCount();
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

  Future<void> updateQuantityToServer(String id, num quantity, int index) async {
    final currentItems = cartItems;
    if (index < 0 || index >= currentItems.length) return;

    Map<String, dynamic> data = {"quantity": quantity.toInt()};

    Logger().e(data);

    try {
      LoadingPage.show();
      var resp = await ApiCall.put("${UrlApi.cart}/$id", data);
      Logger().e(resp);
      ResponseModel responseModel = ResponseModel.fromJson(resp);
      if (responseModel.status == "success") {
        currentItems[index].setQuantity = quantity;
        if (responseModel.data != null && responseModel.data is Map && responseModel.data['quantity'] != null) {
          currentItems[index].setQuantity = responseModel.data['quantity'];
        }
        currentItems.refresh();
        fetchCoupon();
        calculateAmounts();
      } else {
        SnackBarHelper.error(responseModel.message ?? "Failed to update quantity");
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

  bool increaseQtyStatus(num? maxQty, num? stockQty, num qty) {
    num nextQty = qty + 1;
    if (maxQty != null && nextQty > maxQty) return false;
    if (stockQty != null && nextQty > stockQty) return false;
    return true;
  }

  bool decreaseQtyStatus(num? minQty, num? stockQty, num qty) {
    final currentItems = cartItems;
    if (currentItems.length == 1 && currentItems[0].quantity == 1) {
      return false;
    }
    num nextQty = qty - 1;
    num effectiveMinQty = minQty ?? 1;
    if (nextQty < effectiveMinQty) {
      return currentItems.length > 1;
    }
    return true;
  }

  double get deliveryFee => 0.0;

  Future<void> submitPrescription() async {
    if (rxUploadedImages.isEmpty) {
      SnackBarHelper.error("Please upload at least one prescription image");
      return;
    }
    if (selectedAddress.value.id == null) {
      SnackBarHelper.error("Please select a delivery address");
      return;
    }

    try {
      LoadingPage.show();
      List<String> uploadedUrls = [];

      for (var xFile in rxUploadedImages) {
        bool isPdf = xFile.name.toLowerCase().endsWith('.pdf');
        var formData = {isPdf ? "pdfs" : "images": await dio.MultipartFile.fromFile(xFile.path, filename: xFile.name)};

        var uploadResp = await ApiCall.postForm(UrlApi.uploadImage, formData);
        Logger().i(uploadResp);
        UpdatePicModel uploadModel = UpdatePicModel.fromJson(uploadResp);

        if (uploadModel.status == "success" && uploadModel.data != null) {
          if (isPdf && uploadModel.data!.pdfs != null && uploadModel.data!.pdfs!.isNotEmpty) {
            uploadedUrls.add(uploadModel.data!.pdfs![0]);
          } else if (!isPdf && uploadModel.data!.images != null && uploadModel.data!.images!.isNotEmpty) {
            uploadedUrls.add(uploadModel.data!.images![0]);
          } else {
            LoadingPage.close();
            SnackBarHelper.error("Failed to retrieve uploaded file URL");
            return;
          }
        } else {
          LoadingPage.close();
          SnackBarHelper.error(uploadModel.message ?? "Failed to upload file");
          return;
        }
      }

      if (uploadedUrls.isEmpty) {
        LoadingPage.close();
        SnackBarHelper.error("Image upload failed");
        return;
      }

      var body = {"imgUrls": uploadedUrls, "addressId": selectedAddress.value.id};

      Logger().e(body);

      var resp = await ApiCall.post(UrlApi.uploadPrescription, body);
      Logger().i(resp);
      ResponseModel responseModel = ResponseModel.fromJson(resp);

      LoadingPage.close();
      if (responseModel.status == "success") {
        SnackBarHelper.success("Prescription submitted successfully!");
        rxUploadedImages.clear();
        pageController.animateToPage(1, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      } else {
        SnackBarHelper.error(responseModel.message ?? "Failed to submit prescription");
      }
    } catch (e) {
      LoadingPage.close();
      Logger().e(e);
      SnackBarHelper.error("An unexpected error occurred");
    }
  }

  Future<void> fetchPrescription() async {
    try {
      isLoading.value = true;
      var resp = await ApiCall.get(UrlApi.getPrescription);
      Logger().e(resp);
      PrescriptionOrderModel prescriptionOrderModel = PrescriptionOrderModel.fromJson(resp);
      if (prescriptionOrderModel.status == "success") {
        prescriptionOrderData.value = prescriptionOrderModel.data!;
        if (prescriptionOrderModel.data!.status == "approved") {
          fetchCartItems(showLoadingDialog: false);
        }
      }
      isLoading.value = false;
    } catch (e) {
      Logger().e("Error fetching prescription: $e");
      isLoading.value = false;
    }
  }

  Future<void> clearPrescription(String prescriptionId) async {
    try {
      isLoading.value = true;
      var resp = await ApiCall.put("${UrlApi.clearPrescription}/$prescriptionId", {});
      Logger().e("${UrlApi.clearPrescription}/$prescriptionId");
      Logger().e(resp);
      ClearPrescriptionModel clearPrescriptionModel = ClearPrescriptionModel.fromJson(resp);
      if (clearPrescriptionModel.status == "success") {
        SnackBarHelper.success("Prescription cleared successfully");
        prescriptionOrderData.value = clearPrescriptionModel.data!;
        cartItems.clear();
        calculateAmounts();
      } else {
        SnackBarHelper.error(clearPrescriptionModel.message ?? "Failed to clear prescription");
      }
    } catch (e) {
      Logger().e("Error clearing prescription: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCartItems({bool showLoadingDialog = true}) async {
    try {
      if (showLoadingDialog) LoadingPage.show();
      var resp = await ApiCall.get("${UrlApi.cart}?addedByAdmin=true");
      LoggerUtil.instance.i(resp);
      PrescriptionCartModel prescriptionCartModel = PrescriptionCartModel.fromJson(resp);
      if (prescriptionCartModel.status == "success") {
        cartItems.assignAll(prescriptionCartModel.data ?? []);
        fetchCoupon();
        calculateAmounts();
        await fetchShippingFee();
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching cart items: $e");
    } finally {
      if (showLoadingDialog) LoadingPage.close();
    }
  }

  Future<void> fetchCoupon() async {
    if (isCouponLoading.value) return;
    try {
      isCouponLoading.value = true;
      Map<String, dynamic> productDetailsForCoupon = {};
      List<Map<String, dynamic>> products = [];

      for (var item in cartItems) {
        products.add({
          "id": item.productId?.id ?? item.productId?.sId ?? "",
          "quantity": item.quantity ?? 1,
          "discountPercentage": item.productId?.pricingAndOffers?.discountPercentage ?? 0,
        });
      }
      productDetailsForCoupon["products"] = products;

      var response = await ApiCall.post(UrlApi.couponByProducts, productDetailsForCoupon);
      Logger().e(response);
      couponList.clear();
      CouponModel couponModel = CouponModel.fromJson(response);
      if (couponModel.status == "success") {
        final coupons = couponModel.data ?? [];
        couponList.assignAll(coupons);
        calculateAmounts();
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching coupon: $e");
    } finally {
      isCouponLoading.value = false;
    }
  }

  void applyCoupon(int index) {
    if (index < 0 || index >= couponList.length) return;
    final coupon = couponList[index];
    if (canApply(coupon)) {
      appliedCouponCode.value = coupon.code ?? '';
      appliedCouponId.value = coupon.sId ?? '';
      calculateAmounts();
      SnackBarHelper.success("Coupon applied successfully");
    } else {
      SnackBarHelper.error("Coupon cannot be applied: Min purchase ₹${coupon.minPurchaseAmount ?? 0} required");
    }
  }

  Future<void> applyCouponCode() async {
    final code = couponController.text.trim();
    if (code.isEmpty) return;
    LoadingPage.show();
    final resp = await ApiCall.get("${UrlApi.couponByCode}/$code");
    LoadingPage.close();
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

  Future<void> removeCoupon() async {
    appliedCouponId.value = '';
    appliedCouponCode.value = '';
    calculateAmounts();
  }

  void viewAllCoupons(BuildContext context) {
    AllCouponsBottomSheetComponent.show(context: context, couponList: couponList, appliedCouponId: appliedCouponId, applyCoupon: applyCoupon);
  }

  void calculateAmounts() {
    num currentSubtotal = 0; // sellingPrice * quantity
    num currentProductDiscount = 0; // discount * quantity
    num currentTaxable = 0; // taxablePrice * quantity
    num currentSGST = 0; // (taxablePrice * quantity * sgst) / 100
    num currentCGST = 0; // (taxablePrice * quantity * cgst) / 100
    num currentTotalTax = 0; // (sellingPrice - taxablePrice) * quantity

    for (final item in cartItems) {
      final pricing = item.productId?.pricingAndOffers;
      final discount = pricing?.discount ?? 0;
      final sellingPrice = pricing?.sellingPrice ?? 0;
      final taxablePrice = pricing?.taxablePrice ?? 0;
      final sgstPercentage = pricing?.sgst ?? 0;
      final cgstPercentage = pricing?.cgst ?? 0;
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

    num intermediateTotal = currentSubtotal == 0 ? 0 : currentSubtotal + platformFee + shippingFee + codCharge - couponDiscount;
    if (intermediateTotal < 0) intermediateTotal = 0;

    double walletDeduction = 0;
    if (useWalletBalance.value) {
      final availableWallet = appController.state.userData.wallet ?? 0;
      walletDeduction = (availableWallet > intermediateTotal) ? intermediateTotal.toDouble() : availableWallet.toDouble();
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
    totalCost.value = intermediateTotal.toDouble();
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

  Future<void> placeOrder() async {
    if (selectedAddress.value.id == null) {
      SnackBarHelper.error("Please select an address");
      return;
    }

    try {
      LoadingPage.show();
      final appService = Get.find<AppController>();
      final isMyself = rxOrderFor.value == "myself";
      final pName = isMyself ? (appService.state.userData.username ?? "") : patientNameController.text;

      final paymentOptions = appService.state.appConfig.paymentMethodOptions ?? [];
      final rawPaymentMethod = paymentOptions.isNotEmpty && selectedPaymentMethod.value < paymentOptions.length ? paymentOptions[selectedPaymentMethod.value].paymentMethod ?? "" : "";

      if (!isMyself && pName.isEmpty) {
        SnackBarHelper.error("Please enter the other patients name");
        return;
      }

      final data = <String, dynamic>{
        "paymentMethod": rawPaymentMethod.toLowerCase(),
        "addressId": selectedAddress.value.id ?? '',
        "walletAmountUsed": useWalletBalance.value,
        "orderFor": isMyself ? "myself" : "others",
        "patientName": pName,
        // "hasPrescription": false,
        // "prescriptionId": prescriptionOrderData.value.id,
        "addedByAdmin": true,
      };

      if (appliedCouponId.value.isNotEmpty) data['couponId'] = appliedCouponId.value;

      Logger().e(data);

      final resp = await ApiCall.post(UrlApi.orders, data);
      Logger().e(resp);
      final placeOrderModel = PlaceOrderModel.fromJson(resp);
      if (placeOrderModel.status == "success") {
        cartItems.clear();
        appService.fetchCartCount();
        if (useWalletBalance.value) {
          appService.fetchUserProfile();
        }
        final pgUsed = appController.appConfig.pGUsed;
        appliedCouponId.value = "";
        appliedCouponCode.value = "";
        if (pgUsed == "RAZORPAY" && placeOrderModel.data?.paymentSummary?.paymentMethod != "cod" && placeOrderModel.data?.gatewayPaymentData != null) {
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
        SnackBarHelper.error(placeOrderModel.message ?? "Failed to place order");
      }
    } catch (e) {
      Logger().e("Place Order Error: $e");
      SnackBarHelper.error("An error occurred while placing the order");
    } finally {
      LoadingPage.close();
    }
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
