import 'dart:async';
import 'dart:convert';
import 'package:drHeals/core/payment/payment_status_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
import '../../data/models/payment.model.dart';
import '../../services/app_service.dart';
import '../const/app.const.dart';
import '../helper/snackbar_helper.dart';
import '../routes/app_router.dart';
import '../routes/app_router_name.dart';
import '../utils/logger.util.dart';

enum PaymentServiceStatus { idle, initializing, ready, failed }

class PaymentServiceState {
  final PaymentServiceStatus status;
  final String initializedUserId;

  const PaymentServiceState({this.status = PaymentServiceStatus.idle, this.initializedUserId = ''});

  bool get isInitializing => status == PaymentServiceStatus.initializing;
  bool get isReady => status == PaymentServiceStatus.ready;
  bool get hasFailed => status == PaymentServiceStatus.failed;

  PaymentServiceState copyWith({PaymentServiceStatus? status, String? initializedUserId}) {
    return PaymentServiceState(status: status ?? this.status, initializedUserId: initializedUserId ?? this.initializedUserId);
  }
}

class PaymentService extends Notifier<PaymentServiceState> {
  Future<bool>? _initializationFuture;

  @override
  PaymentServiceState build() {
    return const PaymentServiceState();
  }

  Future<bool> prewarmForUser(String userId, {bool force = false}) {
    if (userId.isEmpty) {
      state = state.copyWith(status: PaymentServiceStatus.failed, initializedUserId: '');
      return Future.value(false);
    }

    final shouldRefresh = force || state.initializedUserId != userId || state.hasFailed;
    if (shouldRefresh) {
      _initializationFuture = null;
    }

    return _initializationFuture ??= _initialize(userId);
  }

  Future<bool> ensureReadyForUser(String userId) async {
    if (state.isReady && state.initializedUserId == userId) {
      return true;
    }
    return prewarmForUser(userId, force: state.initializedUserId != userId);
  }

  void reset() {
    _initializationFuture = null;
    state = const PaymentServiceState();
  }

  Future<bool> _initialize(String userId) async {
    state = state.copyWith(status: PaymentServiceStatus.initializing, initializedUserId: userId);

    try {
      final isInitialized = await PhonePePaymentSdk.init('PRODUCTION', AppConst.phonpeMerchantId, userId, false);

      final isReady = isInitialized == true;
      state = state.copyWith(status: isReady ? PaymentServiceStatus.ready : PaymentServiceStatus.failed, initializedUserId: userId);
      LoggerUtil.instance.logInfo('PhonePe SDK initialized: $isReady for userId: $userId');

      if (!isReady) {
        _initializationFuture = null;
      }
      return isReady;
    } catch (error) {
      LoggerUtil.instance.logError('PhonePe SDK initialization failed: $error');
      state = state.copyWith(status: PaymentServiceStatus.failed, initializedUserId: userId);
      _initializationFuture = null;
      return false;
    }
  }

  Future<void> phonePePayment(PaymentData paymentData, num amount) async {
    Map<String, dynamic> payload = {
      "orderId": paymentData.orderId ?? "",
      "merchantId": AppConst.phonpeMerchantId,
      "token": paymentData.token ?? "",
      "paymentMode": {"type": "PAY_PAGE"},
    };
    final userId = Get.find<AppController>().state.userData.id ?? "";
    if (userId.isEmpty) {
      SnackBarHelper.error('Unable to start payment. Please login again.');
      return;
    }

    // EventService.instance.logPaymentPageOpen(amount);
    final response = await startTransaction(request: jsonEncode(payload), appSchema: "AstroHora", userId: userId);
    if (!ref.mounted) return;
    await _handleTransactionResponse(response, amount);
  }

  Future<Map<dynamic, dynamic>?> startTransaction({required String request, required String appSchema, required String userId}) async {
    final isReady = await ensureReadyForUser(userId);
    if (!isReady) {
      throw StateError('PhonePe SDK not initialized');
    }

    return PhonePePaymentSdk.startTransaction(request, appSchema);
  }

  Future<void> _handleTransactionResponse(Map<dynamic, dynamic>? response, num amount) async {
    LoggerUtil.instance.logInfo("PhonePe transaction response: $response");
    if (!ref.mounted) return;

    if (response == null) {
      SnackBarHelper.error('Payment failed or was cancelled');
      return;
    }

    if (response['status'] == 'SUCCESS') {
      PaymentStatusBottomSheet.show(
        status: PaymentStatus.success,
        onClose: () {
          appRouter.goNamed(
            AppRoutes.orderConfirmation,
          );
        },
      );
      // EventService.instance.logRechargeSuccessEvent(amount);
    } else {
      // EventService.instance.logRechargeFailureEvent(amount, response.toString());
      PaymentStatusBottomSheet.show(status: PaymentStatus.failed);
    }
  }
}

final paymentServiceProvider = NotifierProvider<PaymentService, PaymentServiceState>(() => PaymentService());
