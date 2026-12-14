import 'dart:async';
import 'package:carousel_slider/carousel_controller.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/data/models/EstimateDelivery.model.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/const/enum.const.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/core/widgets/product/product_card_controller.dart';
import 'package:drHeals/data/models/cart.model.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:drHeals/data/models/productDetails.model.dart' hide Descriptions, PricingAndOffers, ImagesAndMedia;
import 'package:drHeals/data/models/review.model.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import '../../../../services/socket_service.dart';
import '../../checkout/controller/checkout_controller.dart';

class ProductDetailsState {
  int currentCarouselIndex;
  ProductDetailsData? productDetails;
  int quantity;
  List<ReviewData> reviews;
  List<ProductData> relatedProducts;
  List<ProductData> substituteProductList;
  String selectedInfoTab;

  ProductDetailsState({
    this.currentCarouselIndex = 0,
    this.productDetails,
    this.quantity = 0,
    this.reviews = const [],
    this.relatedProducts = const [],
    this.selectedInfoTab = "Description",
    this.substituteProductList = const [],
  });

  ProductDetailsState copyWith({
    int? currentCarouselIndex,
    ProductDetailsData? productDetails,
    int? quantity,
    List<ReviewData>? reviews,
    List<ProductData>? relatedProducts,
    String? selectedInfoTab,
    List<ProductData>? substituteProductList,
  }) {
    return ProductDetailsState(
      currentCarouselIndex: currentCarouselIndex ?? this.currentCarouselIndex,
      productDetails: productDetails ?? this.productDetails,
      quantity: quantity ?? this.quantity,
      reviews: reviews ?? this.reviews,
      relatedProducts: relatedProducts ?? this.relatedProducts,
      selectedInfoTab: selectedInfoTab ?? this.selectedInfoTab,
      substituteProductList: substituteProductList ?? this.substituteProductList,
    );
  }
}

class ProductDetailsController extends GetxController {
  final String productId;
  RxString estimateDeliveryDate = "".obs;
  RxString estimateDeliveryTime = "".obs;
  ProductDetailsController(this.productId);

  var productDetailsState = ProductDetailsState().obs;
  ProductDetailsState get state => productDetailsState.value;
  set state(ProductDetailsState value) => productDetailsState.value = value;

  final CarouselSliderController carouselController = CarouselSliderController();
  final ScrollController scrollController = ScrollController();
  final TextEditingController pincodeController = TextEditingController();
  StreamSubscription? _socketSubscription;

  @override
  void onInit() {
    super.onInit();
    fetchProductDetails(productId);
    _subscribeToSocket();
  }

  @override
  void onClose() {
    _socketSubscription?.cancel();
    scrollController.dispose();
    pincodeController.dispose();
    super.onClose();
  }

  void _subscribeToSocket() {
    _socketSubscription = Get.find<SocketService>().stream.listen((event) {
      LoggerUtil.instance.i("ProductDetails - Socket Event: $event");
      streamUpdate(event);
    });
  }

  void updateCarouselIndex(int index, BuildContext context) {
    state = state.copyWith(currentCarouselIndex: index);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) return;
      double screenWidth = context.width;
      double itemWidth = 60.0;
      double offset = (index * itemWidth) - (screenWidth / 2) + (itemWidth / 2);

      scrollController.animateTo(
        offset.clamp(scrollController.position.minScrollExtent, scrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  void selectImage(int index) {
    carouselController.jumpToPage(index);
    state = state.copyWith(currentCarouselIndex: index);
  }

  void changeTab(String tab) {
    state = state.copyWith(selectedInfoTab: tab);
  }

  Future<void> fetchProductDetails(String productId) async {
    try {
      final resp = await ApiCall.get("${UrlApi.products}/$productId");
      LoggerUtil.instance.logError(resp);
      ProductDetailsModel productDetailsModel = ProductDetailsModel.fromJson(resp);
      if (productDetailsModel.status == ApiStatus.success.name) {
        state = state.copyWith(productDetails: productDetailsModel.data, quantity: productDetailsModel.data?.inventory?.minOrderQuantity?.toInt() ?? 1);
        state = state.copyWith(substituteProductList: productDetailsModel.data?.substituteIds);
        getReviews();
        getRelatedProducts(state.productDetails?.categoryIds?[0] ?? "");
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching product details: $e");
    }
  }

  void increaseQuantity() {
    if (state.quantity + 1 > (state.productDetails?.inventory?.stockQuantity ?? 1)) {
      return;
    }

    if (state.quantity >= (state.productDetails?.inventory?.maxOrderQuantity ?? 1)) {
      state = state.copyWith(quantity: (state.productDetails?.inventory?.maxOrderQuantity ?? 1).toInt());
      return;
    }
    state = state.copyWith(quantity: state.quantity + 1);
  }

  void decreaseQuantity() {
    if (state.quantity <= (state.productDetails?.inventory?.minOrderQuantity ?? 1)) {
      state = state.copyWith(quantity: (state.productDetails?.inventory?.minOrderQuantity ?? 1).toInt());
      return;
    }
    state = state.copyWith(quantity: state.quantity - 1);
  }

  Future<void> checkPincodeAvailability() async {
    String pincode = pincodeController.text.trim();
    estimateDeliveryDate.value = "";
    estimateDeliveryTime.value = "";
    if (pincode.isEmpty) {
      SnackBarHelper.error("Please enter a pincode to check availability.");
      return;
    }
    if (pincode.length < 6) {
      SnackBarHelper.error("Please enter a valid pincode.");
      return;
    }
    LoadingPage.show();
    var resp = await ApiCall.get("${UrlApi.estimateDeliveryTime}/$pincode");
    LoadingPage.close();
    Logger().e(resp);
    EstimateDeliveryModel estimateDeliveryModel = EstimateDeliveryModel.fromJson(resp);
    if (estimateDeliveryModel.status == "success" && estimateDeliveryModel.data != null) {
      estimateDeliveryDate.value = estimateDeliveryModel.data!.estimatedDate!;
      if (estimateDeliveryModel.data!.deliveryTime != null) {
        estimateDeliveryTime.value = "${estimateDeliveryModel.data!.deliveryTime!.time}:00 ${estimateDeliveryModel.data!.deliveryTime!.unit}";
      }
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  void buyNow() {
    String variantId = "";
    CartData cartData = CartData(
      productId: ProductData(
        descriptions: Descriptions(title: state.productDetails?.descriptions?.name ?? ""),
        pricingAndOffers: PricingAndOffers(
          price: state.productDetails?.pricingAndOffers?.price?.toInt() ?? 0,
          discount: state.productDetails?.pricingAndOffers?.discount?.toInt() ?? 0,
          discountPercentage: state.productDetails?.pricingAndOffers?.discountPercentage?.toInt() ?? 0,
        ),
        imagesAndMedia: ImagesAndMedia(thumbnailImage: state.productDetails?.imagesAndMedia?.thumbnailImage),
      ),
      variantId: variantId.isNotEmpty ? variantId : null,
      quantity: state.quantity,
    );

    Get.delete<CheckoutController>();
    appRouter.pushNamed(
      AppRoutes.checkout,
      extra: {
        "productId": productId,
        "cartItems": [cartData],
        "quantity": state.quantity,
      },
    );
  }

  void addToCart() {
    Get.find<ProductCardController>().addToCart(productId, state.quantity);
  }

  void goToCart() {
    appRouter.pushNamed(AppRoutes.cart);
  }

  Future<void> getReviews() async {
    var resp = await ApiCall.get("${UrlApi.productReview}/$productId");
    Logger().e(resp);
    ReviewModel reviewModel = ReviewModel.fromJson(resp);
    if (reviewModel.status == "success") {
      state = state.copyWith(reviews: reviewModel.data?.reviews ?? []);
    }
  }

  void goToAllReviews() {
    appRouter.pushNamed(AppRoutes.allReviews, extra: {"id": productId});
  }

  Future<void> getRelatedProducts(String categoryId) async {
    try {
      final resp = await ApiCall.get("${UrlApi.products}?categoryIds=$categoryId&limit=10");
      LoggerUtil.instance.logError(resp);
      ProductModel productModel = ProductModel.fromJson(resp);
      if (productModel.status == ApiStatus.success.name) {
        state = state.copyWith(relatedProducts: productModel.data?.products ?? []);
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching related products: $e");
    }
  }

  void streamUpdate(Map<String, dynamic> event) {
    if (event["key"] == KeyUtil.wishAction) {
      String affectedProductId = event["data"]["productId"] ?? "";
      String wishId = event["data"]["wishId"] ?? "";
      if (affectedProductId == productId) {
        ProductDetailsData? productDetails = state.productDetails;
        if (productDetails != null && productDetails.dynamicAttributes == null) {
          productDetails.setDynamicAttributes = DynamicAttributes();
        }
        productDetails?.dynamicAttributes?.setIsInWishlist = wishId;
        state = state.copyWith(productDetails: productDetails);
      }
    }
    if (event["key"] == KeyUtil.cartAction) {
      // Handled by DataController reactively in the view
    }
  }
}
