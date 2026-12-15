import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/cart.model.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:drHeals/services/data_service.dart';
import '../../../features/store_section/product_details/controller/product_details_controller.dart';
import '../../../services/app_service.dart';
import '../../../services/socket_service.dart';

class ProductCardController extends GetxController {
  late final SocketService socketService;

  /// Products with a cart request in flight from a product row card.
  final RxSet<String> busyProducts = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    socketService = Get.find<SocketService>();
  }

  void onCardClick(String productId) {
    Get.delete<ProductDetailsController>();
    if (productId.isEmpty) return;
    appRouter.pushNamed(AppRoutes.productDetails, extra: {"productId": productId});
  }

  Future<void> addToWishList(String productId, {String? variantId}) async {
    if (productId.isEmpty) return;

    Map<String, dynamic> data = {};
    if (variantId != null && variantId.isNotEmpty) {
      data["variantId"] = variantId;
    }
    var resp = await ApiCall.put("${UrlApi.wishList}/$productId", data);
    LoggerUtil.instance.i("Add to WishList Response: $resp");
    final response = ResponseModel.fromJson(resp);
    if (response.status == "success") {
      socketService.streamController.add({
        "key": KeyUtil.wishAction,
        "data": {"productId": productId, "wishId": response.data ?? ""},
      });
    } else {
      SnackBarHelper.error(response.message ?? "Something went wrong");
    }
  }

  Future<void> removeFromWishList(String wishId, String productId) async {
    if (wishId.isEmpty) return;
    var resp = await ApiCall.delete("${UrlApi.wishList}/$wishId");
    final response = ResponseModel.fromJson(resp);
    if (response.status == "success") {
      socketService.streamController.add({
        "key": KeyUtil.wishAction,
        "data": {"productId": productId, "wishId": ""},
      });
    } else {
      SnackBarHelper.error(response.message ?? "Something went wrong");
    }
  }

  Future<void> addToCart(String productId, int quantity) async {
    Map<String, dynamic> data = {"productId": productId, "quantity": quantity};

    LoadingPage.show();
    var resp = await ApiCall.post(UrlApi.cart, data);
    LoadingPage.close();

    final response = ResponseModel.fromJson(resp);

    if (response.status == "success") {
      socketService.streamController.add({
        "key": KeyUtil.cartAction,
        "data": {"productId": productId},
      });
      Get.find<AppController>().fetchCartCount();
    } else {
      SnackBarHelper.error(response.message ?? "Something went wrong");
    }
  }

  /// Adds one item without the blocking loader; the card shows the progress itself.
  Future<void> addFromCard(String productId) async {
    if (productId.isEmpty || !busyProducts.add(productId)) return;
    try {
      final resp = await ApiCall.post(UrlApi.cart, {"productId": productId, "quantity": 1});
      final response = ResponseModel.fromJson(resp);
      if (response.status == "success") {
        await Get.find<DataController>().fetchCartItems();
        socketService.streamController.add({
          "key": KeyUtil.cartAction,
          "data": {"productId": productId},
        });
        Get.find<AppController>().fetchCartCount();
      } else {
        SnackBarHelper.error(response.message);
      }
    } catch (e) {
      LoggerUtil.instance.logError("Error adding to cart: $e");
      SnackBarHelper.error(null);
    } finally {
      busyProducts.remove(productId);
    }
  }

  /// Sets the quantity of a cart line at once and puts it back when the request fails. Zero removes the line.
  Future<void> changeQuantity(CartData item, num quantity) async {
    final productId = item.productId?.id ?? "";
    final maxQuantity = item.productId?.inventory?.maxOrderQuantity;
    final stock = item.productId?.inventory?.stockQuantity;
    if (maxQuantity != null && quantity > maxQuantity) {
      SnackBarHelper.error("Cannot exceed maximum order quantity of $maxQuantity");
      return;
    }
    if (stock != null && quantity > stock) {
      SnackBarHelper.error("Cannot exceed available stock of $stock");
      return;
    }
    if (!busyProducts.add(productId)) return;

    final cartItems = Get.find<DataController>().cartItems;
    final previous = item.quantity ?? 1;
    final url = "${UrlApi.cart}/${item.id}";
    String? error;
    if (quantity > 0) {
      item.setQuantity = quantity;
      cartItems.refresh();
    }
    try {
      final resp = quantity > 0 ? await ApiCall.put(url, {"quantity": quantity}) : await ApiCall.delete(url);
      final response = ResponseModel.fromJson(resp);
      if (response.status != "success") error = response.message ?? "Failed to update quantity";
    } catch (e) {
      LoggerUtil.instance.logError("Error updating quantity: $e");
      error = "Failed to update quantity";
    } finally {
      busyProducts.remove(productId);
    }
    if (error != null) {
      item.setQuantity = previous;
      cartItems.refresh();
      SnackBarHelper.error(error);
      return;
    }
    if (quantity == 0) cartItems.removeWhere((line) => line.id == item.id);
    Get.find<AppController>().fetchCartCount();
  }
}
