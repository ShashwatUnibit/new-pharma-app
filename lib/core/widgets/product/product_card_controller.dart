import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/response.model.dart';
import '../../../features/store_section/product_details/controller/product_details_controller.dart';
import '../../../services/app_service.dart';
import '../../../services/socket_service.dart';

class ProductCardController extends GetxController {
  late final SocketService socketService;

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
}
