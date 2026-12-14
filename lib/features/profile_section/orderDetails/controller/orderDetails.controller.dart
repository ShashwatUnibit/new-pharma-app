import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import '../../../../core/api/call.api.dart';
import '../../../../core/api/url.api.dart';
import '../../../../core/helper/loading_helper.dart';
import '../../../../core/helper/pdf.helper.dart';
import '../../../../core/helper/snackbar_helper.dart';
import '../../../../core/utils/logger.util.dart';
import '../../../../data/models/cart.model.dart';
import '../../../../data/models/myReview.model.dart';
import '../../../../data/models/orderDetails.model.dart';
import '../../../../data/models/response.model.dart';
import '../../../../services/app_service.dart';
import '../../../../services/socket_service.dart';
import '../../../store_section/checkout/controller/checkout_controller.dart';

class OrderDetailsController extends GetxController {
  OrderDetailsData orderDetailsData = OrderDetailsData();
  String orderId = "";
  RxBool isLoading = false.obs;
  Rx<MyReviewData> myReviewData = MyReviewData().obs;
  late final SocketService socketService;
  RxList<Products> productList = <Products>[].obs;
  List<String> listOfReorder = [];
  List<String> reOrderProductIdList = [];
  RxList<CartData> cartItems = <CartData>[].obs;

  // Summary Variables
  final RxDouble subTotalAmount = 0.0.obs;
  final RxDouble taxableAmount = 0.0.obs;
  final RxDouble sgstAmount = 0.0.obs;
  final RxDouble cgstAmount = 0.0.obs;
  final RxDouble totalTaxAmount = 0.0.obs;
  final RxDouble discountAmount = 0.0.obs;
  final RxDouble productDiscountOnlyAmount = 0.0.obs;
  final RxDouble couponDiscountAmount = 0.0.obs;
  final RxDouble platformFeeAmount = 0.0.obs;
  final RxDouble totalAmount = 0.0.obs;
  final RxDouble walletBalanceUsed = 0.0.obs;
  final RxDouble shippingFees = 0.0.obs;

  final AppController appController = Get.find<AppController>();

  void init(String orderId) {
    if (this.orderId == orderId) return;
    this.orderId = orderId;
    fetchOrderDetails();
  }

  Future<void> fetchOrderDetails() async {
    isLoading.value = true;
    var resp = await ApiCall.get("${UrlApi.orders}/$orderId");
    isLoading.value = false;
    OrderDetailsModel orderDetailsModel = OrderDetailsModel.fromJson(resp);
    if (orderDetailsModel.status == "success") {
      orderDetailsData = orderDetailsModel.data ?? OrderDetailsData();
      productList.value = orderDetailsData.products ?? [];
      calculateAmounts();
      if (orderDetailsData.orderStatus == "Delivered") {
        for (Products product in productList) {
          MyReviewData? myReviewData = await getMyReview(product.productId?.id ?? '');
          product.setMyReviewData = myReviewData;
        }
        productList.refresh();
      }
    }
  }

  Future<MyReviewData?> getMyReview(String productId) async {
    var resp = await ApiCall.get("${UrlApi.myProductReview}/$productId");
    MyReviewModel myReviewModel = MyReviewModel.fromJson(resp);
    if (myReviewModel.status == "success") {
      myReviewData.value = myReviewModel.data!;
      return myReviewModel.data;
    } else {
      return null;
    }
  }

  void addReview({required String productId}) {
    appRouter.pushNamed(AppRoutes.addReview, extra: {'itemId': productId}).then((value) {
      if (value == true) {
        fetchOrderDetails();
      }
    });
  }

  Future<void> cancelOrder(String reason) async {
    if (reason.isEmpty) {
      SnackBarHelper.error("Please enter reason for cancellation");
      return;
    }
    LoadingPage.show();
    var resp = await ApiCall.patch("${UrlApi.orders}/$orderId/cancel", {"reason": reason});
    LoadingPage.close();
    ResponseModel responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      fetchOrderDetails();
    } else {
      SnackBarHelper.error(responseModel.message ?? "Something went wrong");
    }
  }

  Future<void> returnOrder(String reason) async {
    if (reason.isEmpty) {
      SnackBarHelper.error("Please enter reason for return");
      return;
    }
    LoadingPage.show();
    var resp = await ApiCall.patch("${UrlApi.orders}/$orderId/return", {"reason": reason});
    LoadingPage.close();
    ResponseModel responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      fetchOrderDetails();
    } else {
      SnackBarHelper.error(responseModel.message ?? "Something went wrong");
    }
  }

  void downloadInvoice() {
    PDFHelper.generateInvoicePDF(orderDetailsData);
  }

  onReorderClick() async {
    reOrderProductIdList.clear();

    // 1. Fetch current cart items to see what's already there
    await fetchCartItems(showLoadingDialog: false);

    for (Products products in productList) {
      final pid = products.productId?.id ?? '';
      if (pid.isEmpty) continue;

      // Check if this product is already in cart
      final existingCartItem = cartItems.where((element) => element.productId?.id == pid).firstOrNull;

      if (existingCartItem != null) {
        // Already in cart, just store its ID
        reOrderProductIdList.add(existingCartItem.id ?? '');
      } else {
        // Not in cart, add it
        await addToCart(pid, products.quantity?.toInt() ?? 0, showLoading: false);
      }
    }

    // 2. Fetch cart items again to get the final list (including newly added items)
    await fetchCartItems(showLoadingDialog: false);

    List<CartData> reorderItems = cartItems.where((item) => reOrderProductIdList.contains(item.id)).toList();

    if (reorderItems.isNotEmpty) {
      Get.find<AppController>().fetchCartCount();
      Get.delete<CheckoutController>();
      appRouter.pushNamed(AppRoutes.checkout, extra: {"cartItems": reorderItems});
    } else {
      SnackBarHelper.error("Failed to prepare reorder items");
    }
  }

  //Add to cart
  Future<void> addToCart(String productId, int quantity, {bool showLoading = true}) async {
    Map<String, dynamic> data = {"productId": productId, "quantity": quantity};

    if (showLoading) LoadingPage.show();
    var resp = await ApiCall.post(UrlApi.cart, data);
    if (showLoading) LoadingPage.close();

    final response = ResponseModel.fromJson(resp);
    if (response.status == "success") {
      reOrderProductIdList.add(response.data as String);
    } else {
      SnackBarHelper.error(response.message ?? "Something went wrong");
    }
  }

  //Fetch Cart Item
  Future<void> fetchCartItems({bool showLoadingDialog = true}) async {
    try {
      if (showLoadingDialog) {
        LoadingPage.show();
      } else {
        isLoading.value = true;
      }
      var resp = await ApiCall.get("${UrlApi.cart}?addedByAdmin=false");
      LoggerUtil.instance.i(resp);
      CartModel cartModel = CartModel.fromJson(resp);
      if (cartModel.status == "success") {
        cartItems.clear();
        cartItems.addAll(cartModel.data ?? []);
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching cart items: $e");
    } finally {
      if (showLoadingDialog) {
        LoadingPage.close();
      } else {
        isLoading.value = false;
      }
    }
    return;
  }

  void navigateToProductDetails(String productId, String variantId) {
    if (productId.isEmpty) return;
    appRouter.pushNamed(AppRoutes.productDetails, extra: {"productId": productId, "variantId": variantId});
  }

  void calculateAmounts() {
    num currentSubtotal = 0; // sellingPrice * quantity
    num currentProductDiscount = 0; // discount * quantity
    num currentTaxable = 0; // taxablePrice * quantity
    num currentSGST = 0; // (taxablePrice * quantity * sgst) / 100
    num currentCGST = 0; // (taxablePrice * quantity * cgst) / 100
    num currentTotalTax = 0; // (sellingPrice - taxablePrice) * quantity

    for (final item in productList) {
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

    final summary = orderDetailsData.paymentSummary;
    couponDiscountAmount.value = (summary?.couponDiscount ?? 0).toDouble();
    shippingFees.value = (summary?.shippingFee ?? 0).toDouble();
    walletBalanceUsed.value = (summary?.walletPayment ?? 0).toDouble();
    totalAmount.value = (summary?.paymentGatewayAmount ?? 0).toDouble();
    platformFeeAmount.value = appController.appConfig.platformFee?.toDouble() ?? 0.0;
    if (platformFeeAmount.value < 0) platformFeeAmount.value = 0;

    subTotalAmount.value = currentSubtotal.toDouble();
    productDiscountOnlyAmount.value = currentProductDiscount.toDouble();
    discountAmount.value = (summary?.discountTotal ?? 0).toDouble();
    taxableAmount.value = currentTaxable.toDouble();
    sgstAmount.value = currentSGST.toDouble();
    cgstAmount.value = currentCGST.toDouble();
    totalTaxAmount.value = currentTotalTax.toDouble();
  }
}
