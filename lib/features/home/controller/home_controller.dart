import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:logger/logger.dart';
import '../../../core/api/call.api.dart';
import '../../../core/api/url.api.dart';
import '../../../core/helper/dialog_helper.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/routes/app_router_name.dart';
import '../../../data/models/order.model.dart';
import '../../../data/models/response.model.dart';

class HomeController extends GetxController {
  final _state = Rx<Map<String, List<ProductData>>>({});
  Map<String, List<ProductData>> get state => _state.value;
  set state(Map<String, List<ProductData>> value) => _state.value = value;
  Rx<OrderData> orderData = OrderData().obs;
  late final SocketService socketService;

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

  void upsertCardProducts(String layoutId, List<ProductData> products) {
    state = {...state, layoutId: products};
  }

  void streamUpdate(Map<String, dynamic> event) {
    final key = event['key'];
    final eventName = event['event'];

    if (eventName == KeyUtil.addressSelected) {
      if (event['value'] is AddressData) {
        defaultAddress.value = event['value'];
      }
    }

    if (key != KeyUtil.wishAction) return;

    final productId = event['data']?['productId'] ?? '';
    final wishId = event['data']?['wishId'] ?? '';
    if (productId.isEmpty) return;

    bool touched = false;
    final updated = <String, List<ProductData>>{};

    state.forEach((layoutId, products) {
      final newProducts = products.map((product) {
        if (product.id == productId) {
          touched = true;
          if (product.dynamicAttributes == null) {
            product.setDynamicAttributes = DynamicAttributes();
          }
          product.dynamicAttributes?.setIsInWishlist = wishId;
        }
        return product;
      }).toList();
      updated[layoutId] = newProducts;
    });

    if (touched) {
      LoggerUtil.instance.i('StoreHomeController: wish update for product $productId -> $wishId');
      state = updated;
    }
  }

  onQuickOrderClick(BuildContext context) async {
    if (appController.isGuest) {
      DialogHelper.showGuestLoginDialog(context);
    } else {
      getRecentOrders();
    }
  }

  getRecentOrders() async {
    var resp = await ApiCall.get("${UrlApi.orders}?page=1&limit=1&status=Delivered");
    OrderModel orderModel = OrderModel.fromJson(resp);
    if (orderModel.status == "success" && orderModel.data?.orders != null) {
      if (orderModel.data!.orders![0].products != null) {
        for (var product in orderModel.data!.orders![0].products!) {
          await addToCart(product.productId!, product.quantity!.toInt());
        }
      }
      appRouter.pushNamed(AppRoutes.cart);
    } else {
      appRouter.pushNamed(AppRoutes.cart);
    }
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
