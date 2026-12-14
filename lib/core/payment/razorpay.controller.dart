import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/data_service.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/data/models/walletRecharge.model.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../../data/models/placeOrder.model.dart';
import '../const/app.const.dart';
import '../helper/snackbar_helper.dart';
import '../routes/app_router.dart';
import '../routes/app_router_name.dart';

class RazorpayController extends GetxController {
  late Razorpay _razorpay;
  PlaceOrderData? placeOrderData;
  String? deliveryTime;

  @override
  void onInit() {
    super.onInit();
    _razorpay = Razorpay();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _onSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _onError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _onWallet);
  }

  void openCheckout({required PlaceOrderData placeOrder, required String contactNumber, String? deliveryTime}) {
    placeOrderData = placeOrder;
    this.deliveryTime = deliveryTime;

    final options = {
      // 'id': placeOrder.id ?? "",
      'key': placeOrderData?.id ?? "",
      'amount': (placeOrder.paymentSummary?.paymentGatewayAmount ?? 0) * 100, // ₹ → paise
      'currency': "INR",
      'order_id': placeOrder.gatewayPaymentData?.orderId ?? "",
      'name': AppConst.legalName,
      'description': 'Order Payment',
      'prefill': {'contact': contactNumber},
    };

    _razorpay.open(options);
  }

  void openWalletRecharge({required WalletRechargeData walletRechargeData, required String contactNumber}) {
    final options = {
      'key': walletRechargeData.id,
      'amount': (walletRechargeData.amount ?? 0) * 100, // ₹ → paise
      'currency': "INR",
      'order_id': walletRechargeData.orderId,
      'name': AppConst.legalName,
      'description': 'Order Payment',
      'prefill': {'contact': contactNumber},
    };

    _razorpay.open(options);
  }

  void _onSuccess(PaymentSuccessResponse response) {
    if (placeOrderData != null) {
      placeOrderData?.setOrderStatus = "paid";

      // Clear cart state & refresh
      final dataController = Get.find<DataController>();
      final appController = Get.find<AppController>();
      dataController.cartItems.clear();
      appController.state = appController.state.copyWith(cartCount: 0);
      appController.fetchCartCount();
      dataController.fetchCartItems();

      appRouter.goNamed(AppRoutes.orderConfirmation, extra: {'orderId': placeOrderData?.OID ?? '', 'deliveryTime': deliveryTime ?? ''});
    } else {
      appRouter.goNamed(AppRoutes.profileMenu);
    }
    return;
  }

  void _onError(PaymentFailureResponse response) {
    if (response.message == "undefined") {
      SnackBarHelper.error("Payment not complete");
    } else {
      SnackBarHelper.error(response.message ?? "Payment failed");
    }
    //  FacebookService.instance.logEvent(
    //   name: "razorpay_payment_failed",
    //   parameters: {
    //     "order_id": placeOrderData?.orderId ?? "",
    //     "amount": (placeOrderData?.paymentSummary?.paymentGatewayAmount ?? 0).toDouble(),
    //     "payment_method": "Razorpay",
    //     "error_code": response.code,
    //     "error_message": response.message,
    //   },
    // );
    placeOrderData?.setOrderStatus = "payment_failed";
    appRouter.goNamed(AppRoutes.home);
  }

  void _onWallet(ExternalWalletResponse response) {}

  @override
  void onClose() {
    _razorpay.clear();
    super.onClose();
  }
}
