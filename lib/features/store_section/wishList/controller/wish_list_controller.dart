import 'dart:async';
import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/core/widgets/product/product_card_controller.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:drHeals/data/models/wish.model.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:logger/logger.dart';

class WishListController extends GetxController {
  RxList<WishData> wishList = <WishData>[].obs;
  RxBool isLoading = false.obs;
  RxBool showAddAllToCartButton = false.obs;
  int currentPage = 1;
  int futurePage = 1;
  StreamSubscription? _socketSubscription;

  void onInitialize() {
    super.onInit();
    LoggerUtil.instance.i("Initializing WishListController");
    _subscribeToSocket();
    fetchWishList();
  }

  @override
  void onClose() {
    _socketSubscription?.cancel();
    super.onClose();
  }

  void _subscribeToSocket() {
    _socketSubscription = Get.find<SocketService>().stream.listen((event) {
      LoggerUtil.instance.i("WishListPage - Socket Event: $event");
      streamUpdate(event);
    });
  }

  Future<void> fetchWishList() async {
    isLoading.value = true;
    try {
      var resp = await ApiCall.get("${UrlApi.wishList}?page=$currentPage&limit=10");
      isLoading.value = false;
      WishModel wishModel = WishModel.fromJson(resp);
      if (wishModel.status == "success") {
        wishList.addAll(wishModel.data!.wishlistItems ?? []);
        futurePage++;
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching wish list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void onScrollEnd() {
    if (futurePage > currentPage) {
      currentPage = futurePage;
      fetchWishList();
    }
  }

  void addToCart(WishData item) {
    Get.find<ProductCardController>().addToCart(item.productId?.id ?? "", 1);
  }

  Future<void> removeFromWishList(WishData item) async {
    LoadingPage.show();
    await Get.find<ProductCardController>().removeFromWishList(item.id ?? "", item.productId?.id ?? "");
    LoadingPage.close();
  }

  void navigateToProductDetails(String productId) {
    if (productId.isEmpty) return;
    appRouter.pushNamed(AppRoutes.productDetails, extra: {"productId": productId});
  }

  void streamUpdate(Map<String, dynamic> event) {
    if (event["key"] == KeyUtil.cartAction) {
      String affectedProductId = event["data"]["productId"] ?? "";
      for (var item in wishList) {
        if (item.productId?.id == affectedProductId) {
          item.productId?.dynamicAttributes?.setIsInCart = true;
          wishList.refresh();
          break;
        }
      }
    }

    if (event["key"] == KeyUtil.wishAction) {
      String affectedProductId = event["data"]["productId"] ?? "";
      String affectedWishId = event["data"]["wishId"] ?? "";
      if (affectedWishId.isEmpty) {
        wishList.removeWhere((item) => item.productId?.id == affectedProductId);
        if (wishList.isEmpty) {
          currentPage = 1;
          futurePage = 1;
          fetchWishList();
        }
      }
    }
  }
}
