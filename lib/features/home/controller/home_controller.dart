import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/services/data_service.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/api/call.api.dart';
import '../../../core/api/url.api.dart';
import '../../../core/helper/dialog_helper.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/routes/app_router_name.dart';
import '../../../data/models/order.model.dart';
import '../../../data/models/response.model.dart';

class HomeController extends GetxController {
  Rx<OrderData> orderData = OrderData().obs;
  late final SocketService socketService;

  final RxBool isQuickOrdering = false.obs;
  final RxBool isRefreshing = false.obs;

  final Rxn<AddressData> defaultAddress = Rxn<AddressData>();

  StreamSubscription? _socketSubscription;
  AppController appController = Get.find<AppController>();

  @override
  void onInit() {
    super.onInit();
    _socketSubscription = Get.find<SocketService>().stream.listen((event) {
      streamUpdate(event);
    });
    socketService = Get.find<SocketService>();
  }

  @override
  void onClose() {
    _socketSubscription?.cancel();
    super.onClose();
  }

  void streamUpdate(Map<String, dynamic> event) {
    final eventName = event['event'];

    if (eventName == KeyUtil.addressSelected) {
      if (event['value'] is AddressData) {
        defaultAddress.value = event['value'];
      }
    }
  }

  onQuickOrderClick(BuildContext context) async {
    if (appController.isGuest) {
      DialogHelper.showGuestLoginDialog(context);
    } else {
      getRecentOrders();
    }
  }

  /// Pull to refresh and the offline banner's Retry.
  Future<void> reload() async {
    if (isRefreshing.value) return;
    isRefreshing.value = true;
    try {
      final dataController = Get.find<DataController>();
      final loaded = await dataController.fetchHomePageLayouts();
      if (!loaded && !dataController.layoutFailed.value && !appController.offline.value) {
        SnackBarHelper.error("Something went wrong");
      }
    } finally {
      isRefreshing.value = false;
    }
  }

  getRecentOrders() async {
    if (isQuickOrdering.value) return;
    isQuickOrdering.value = true;
    VoidCallback? closeToast;
    try {
      var resp = await ApiCall.get("${UrlApi.orders}?page=1&limit=1&status=Delivered");
      OrderModel orderModel = OrderModel.fromJson(resp);
      final orders = orderModel.data?.orders ?? [];
      final hasOrder = orderModel.status == "success" && orders.isNotEmpty;
      final products = hasOrder ? orders.first.products : null;
      if (products != null && products.isNotEmpty) {
        final count = products.length;
        closeToast = SnackBarHelper.progress(
          "Adding $count ${count == 1 ? 'item' : 'items'} from your last order…",
          icon: Symbols.replay_rounded,
        );
        for (var product in products) {
          await addToCart(product.productId!, product.quantity!.toInt());
        }
      }
    } catch (e) {
      LoggerUtil.instance.logError("Quick order failed: $e");
      SnackBarHelper.error("Something went wrong");
      return;
    } finally {
      closeToast?.call();
      isQuickOrdering.value = false;
    }
    appRouter.pushNamed(AppRoutes.cart);
  }

  Future<void> addToCart(String productId, int quantity) async {
    Map<String, dynamic> data = {"productId": productId, "quantity": quantity};

    var resp = await ApiCall.post(UrlApi.cart, data);

    final response = ResponseModel.fromJson(resp);
    if (response.status == "success") {
      socketService.streamController.add({
        "key": KeyUtil.cartAction,
        "data": {"productId": productId},
      });
      Get.find<AppController>().fetchCartCount();
    }
  }
}
