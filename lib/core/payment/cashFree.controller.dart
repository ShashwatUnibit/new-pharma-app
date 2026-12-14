
import 'package:drHeals/core/payment/payment_status_dialog.dart';
import 'package:flutter_cashfree_pg_sdk/api/cferrorresponse/cferrorresponse.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpayment/cfwebcheckoutpayment.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpaymentgateway/cfpaymentgatewayservice.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfsession/cfsession.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfenums.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfexceptions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/payment.model.dart';
import '../const/app.const.dart';
import '../const/enum.const.dart';
import '../helper/snackbar_helper.dart';

class CashFreeController extends Notifier<void> {
  final CFPaymentGatewayService cfPaymentGatewayService = CFPaymentGatewayService();
  num? _amount;

  @override
  void build() {
    // cfPaymentGatewayService.setCallback(verifyPayment, onError);
  }

  void webCheckout(PaymentData paymentData, num amount) {
    _amount = amount;
    if (paymentData.orderId == null || paymentData.paymentId == null) {
      SnackBarHelper.error("Invalid payment data");
      return;
    }
    try {
      var session = createSession(paymentData.orderId ?? "", paymentData.paymentId ?? "");
      var cfWebCheckout = CFWebCheckoutPaymentBuilder().setSession(session!).build();
      // EventService.instance.logPaymentPageOpen(amount);
      cfPaymentGatewayService.doPayment(cfWebCheckout);
    } on CFException catch (e) {
      // print(e.message);
    }
  }

  CFSession? createSession(String orderId, String paymentSessionId) {
    try {
      String oid = orderId;
      String psi = paymentSessionId;
      var session = CFSessionBuilder()
          .setEnvironment(AppConst.env == Env.development ? CFEnvironment.SANDBOX : CFEnvironment.PRODUCTION)
          .setOrderId(oid)
          .setPaymentSessionId(psi)
          .build();
      return session;
    } on CFException catch (e) {
      // print(e.message);
    }
    return null;
  }

  // Future<void> verifyPayment(String orderId) async {
  //   try {
  //     LoadingPage.show();
  //     final resp = await ApiCall.get("${UrlApi.checkPaymentStatus}/$orderId");
  //     LoadingPage.close();
  //
  //     ResponseModel model = ResponseModel.fromJson(resp);
  //     if (model.status == ApiStatus.success.name && model.data["state"] != null) {
  //       CashFreeOrderState state = CashFreeOrderState.fromString(model.data["state"]);
  //       switch (state) {
  //         case CashFreeOrderState.active:
  //           pending();
  //           break;
  //         case CashFreeOrderState.terminatedRequested:
  //           pending();
  //           break;
  //         case CashFreeOrderState.paid:
  //           success();
  //           break;
  //         case CashFreeOrderState.expired:
  //           error(errorMessage: "Payment session expired");
  //           break;
  //         case CashFreeOrderState.terminated:
  //           error(errorMessage: "Payment failed or expired");
  //           break;
  //       }
  //     } else {
  //       error(errorMessage: model.message ?? "Failed to verify payment");
  //     }
  //   } finally {
  //     LoadingPage.close();
  //   }
  // }

  void onError(CFErrorResponse errorResponse, String orderId) {
    error(errorMessage: errorResponse.getMessage() ?? "Unknown error");
  }

  void success() {

    // EventService.instance.logRechargeSuccessEvent(_amount ?? 0);
  }

  void error({required String errorMessage}) {
    // EventService.instance.logRechargeFailureEvent(_amount ?? 0, errorMessage);
    PaymentStatusBottomSheet.show(status: PaymentStatus.failed);
  }

  void pending() {
    PaymentStatusBottomSheet.show(status: PaymentStatus.pending);
    // EventService.instance.logRechargePendingEvent(_amount ?? 0);
  }
}

final cashFreeControllerProvider = NotifierProvider<CashFreeController, void>(() => CashFreeController());
