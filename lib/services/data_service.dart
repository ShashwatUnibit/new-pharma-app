import 'dart:async';
import 'package:drHeals/core/const/app.const.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/article.model.dart';
import 'package:drHeals/data/models/card1.model.dart';
import 'package:drHeals/data/models/carousel.model.dart';
import 'package:drHeals/data/models/category.model.dart';
import 'package:drHeals/data/models/homePageLayout.model.dart';
import 'package:drHeals/data/models/strip.model.dart';
import 'package:drHeals/features/home/widgets/card1_component.dart';
import 'package:drHeals/features/home/widgets/carousel_component.dart';
import 'package:drHeals/features/home/widgets/category_component.dart';
import 'package:drHeals/features/home/widgets/article_card_component.dart';
import 'package:drHeals/features/home/widgets/home_review_card_component.dart';
import 'package:drHeals/features/home/widgets/home_review_video_card_component.dart';
import 'package:drHeals/features/home/widgets/strip_component.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:flutter/material.dart';

import '../data/models/cart.model.dart';
import '../data/models/homeReview.model.dart';
import '../data/models/prescriptionOrder.model.dart';
import 'app_service.dart';

class DataState {
  List<HomePageLayoutData> homePageLayouts;
  bool isLayoutInitialized;
  DataState({required this.homePageLayouts, this.isLayoutInitialized = false});

  DataState copyWith({List<HomePageLayoutData>? homePageLayouts, bool? isLayoutInitialized}) {
    return DataState(homePageLayouts: homePageLayouts ?? this.homePageLayouts, isLayoutInitialized: isLayoutInitialized ?? this.isLayoutInitialized);
  }
}

class DataController extends GetxController {
  final _state = DataState(homePageLayouts: []).obs;
  DataState get state => _state.value;
  set state(DataState value) => _state.value = value;

  Timer? _prescriptionTimer;
  final Rx<PrescriptionOrderData> prescriptionOrderData = PrescriptionOrderData().obs;
  final RxBool isPrescriptionApproved = false.obs;

  @override
  void onInit() {
    super.onInit();
    _listenToCartActions();
  }

  @override
  void onClose() {
    stopPrescriptionPolling();
    super.onClose();
  }

  void startPrescriptionPolling() {
    stopPrescriptionPolling();
    fetchPrescription();
    _prescriptionTimer = Timer.periodic(const Duration(seconds: 15), (_) {
      fetchPrescription();
    });
  }

  void stopPrescriptionPolling() {
    _prescriptionTimer?.cancel();
    _prescriptionTimer = null;
  }

  Future<void> fetchPrescription() async {
    try {
      if (Get.isRegistered<AppController>()) {
        final appController = Get.find<AppController>();
        if (appController.isGuest || AppConst.authToken.isEmpty) {
          isPrescriptionApproved.value = false;
          return;
        }
      }
      var resp = await ApiCall.get(UrlApi.getPrescription);
      PrescriptionOrderModel prescriptionOrderModel = PrescriptionOrderModel.fromJson(resp);
      if (prescriptionOrderModel.status == "success" && prescriptionOrderModel.data != null) {
        prescriptionOrderData.value = prescriptionOrderModel.data!;
        if (prescriptionOrderModel.data!.status == "approved") {
          isPrescriptionApproved.value = true;
        } else {
          isPrescriptionApproved.value = false;
        }
      } else {
        isPrescriptionApproved.value = false;
      }
    } catch (e) {
      Logger().e("Error fetching prescription: $e");
      isPrescriptionApproved.value = false;
    }
  }

  void init() {
    stopPrescriptionPolling();
    state = DataState(homePageLayouts: []);
    layoutFailed.value = false;
    cartItems.clear();
    isPrescriptionApproved.value = false;
    prescriptionOrderData.value = PrescriptionOrderData();
  }

  void _listenToCartActions() {
    Get.find<SocketService>().stream.listen((event) {
      if (event["key"] == KeyUtil.cartAction) {
        fetchCartItems();
      }
    });
  }

  // -----------CART DATA----------
  RxList<CartData> cartItems = <CartData>[].obs;

  // -----------HOME PAGE LAYOUTS----------
  /// True when the layout request failed and there is nothing older to show.
  final RxBool layoutFailed = false.obs;
  bool _isFetchingLayouts = false;

  /// Returns false when the request failed. Blocks already on the page are kept in that case.
  Future<bool> fetchHomePageLayouts() async {
    if (_isFetchingLayouts) return true;
    _isFetchingLayouts = true;
    layoutFailed.value = false;
    var loaded = false;
    try {
      final resp = await ApiCall.get(UrlApi.homeLayout);
      final homePageLayoutModel = HomePageLayoutModel.fromJson(resp);
      if (homePageLayoutModel.status == "success") {
        state = state.copyWith(homePageLayouts: homePageLayoutModel.data ?? []);
        initializePageLayouts();
        loaded = true;
      }
    } catch (e) {
      LoggerUtil.instance.logError("Error fetching home layout: $e");
    } finally {
      _isFetchingLayouts = false;
    }
    if (!loaded && !state.isLayoutInitialized) layoutFailed.value = true;
    return loaded;
  }

  void initializePageLayouts() {
    final List<HomePageLayoutData> processedList = state.homePageLayouts.map((data) {
      Future<Widget?> future = getCard(data: data);
      data.setCardFuture = future;
      return data;
    }).toList();
    state = state.copyWith(homePageLayouts: processedList, isLayoutInitialized: true);
  }

  Future<Widget?> getCard({required HomePageLayoutData data}) async {
    switch (data.type) {
      case "text":
        return await getStripWidget(data.apiEndpoint ?? "");
      case "hero":
        return await getCarouselWidget(data.apiEndpoint ?? "");
      case "categories":
        return await getCategoryWidget(data.apiEndpoint ?? "", data);
      case "tag":
        return await getCard1Widget(data.apiEndpoint ?? "", data);
      case "video_review":
        return await getVideoReviewsWidget(data.apiEndpoint ?? "", data);
      case "text_review":
        return await getReviewsWidget(data.apiEndpoint ?? "", data);
      case "articles":
        return await getArticlesWidget(data.apiEndpoint ?? "", data);
      default:
        return Future.value(const SizedBox.shrink());
    }
  }

  // -----------CART DATA----------
  Future<void> fetchCartItems() async {
    var resp = await ApiCall.get("${UrlApi.cart}?addedByAdmin=false");
    CartModel cartModel = CartModel.fromJson(resp);
    cartItems.clear();
    if (cartModel.status == "success") {
      cartItems.addAll(cartModel.data ?? []);
    }
    return;
  }

  bool isInCart(String productId) {
    return cartItems.any((item) => item.productId?.id == productId);
  }

  Future<Widget> getStripWidget(String endPoint) async {
    if (endPoint.startsWith("/")) {
      endPoint = endPoint.substring(1);
    }
    var resp = await ApiCall.get("${UrlApi.homeData}/$endPoint");
    LoggerUtil.instance.e(resp);
    StripModel stripLayoutModel = StripModel.fromJson(resp);
    if (stripLayoutModel.status == "success") {
      return StripComponent(stripData: stripLayoutModel.data!);
    }

    return const SizedBox.shrink();
  }

  Future<Widget> getCarouselWidget(String endPoint) async {
    if (endPoint.startsWith("/")) {
      endPoint = endPoint.substring(1);
    }
    var resp = await ApiCall.get("${UrlApi.homeData}/$endPoint");
    LoggerUtil.instance.i(resp);
    CarouselModel stripCarouselModel = CarouselModel.fromJson(resp);
    if (stripCarouselModel.status == "success") {
      return CarouselComponent(carouselData: stripCarouselModel.data!);
    }
    return const SizedBox.shrink();
  }

  Future<Widget> getCategoryWidget(String endPoint, HomePageLayoutData data) async {
    if (endPoint.startsWith("/")) {
      endPoint = endPoint.substring(1);
    }
    var resp = await ApiCall.get("${UrlApi.homeData}/$endPoint");
    LoggerUtil.instance.i(resp);
    CategoryModel categoryModel = CategoryModel.fromJson(resp);
    if (categoryModel.status == "success") {
      List<BaseCategoryItem> categories = [];
      categories.addAll(categoryModel.data?.categoryGroups ?? []);
      categories.addAll(categoryModel.data?.categories ?? []);
      return CategoryComponent(categories: categories, data: data);
    }

    return const SizedBox.shrink();
  }

  Future<Widget> getCard1Widget(String endPoint, HomePageLayoutData data) async {
    if (endPoint.startsWith("/")) {
      endPoint = endPoint.substring(1);
    }
    var resp = await ApiCall.get("${UrlApi.homeData}/$endPoint");
    Card1Model stripCard1Model = Card1Model.fromJson(resp);
    if (stripCard1Model.status == "success") {
      return Card1Component(products: stripCard1Model.data?.products ?? [], data: data);
    }
    return const SizedBox.shrink();
  }

  Future<Widget> getReviewsWidget(String endPoint, HomePageLayoutData data) async {
    if (endPoint.startsWith("/")) {
      endPoint = endPoint.substring(1);
    }
    var resp = await ApiCall.get("${UrlApi.homeData}/$endPoint");
    HomeReviewModel homeReviewModel = HomeReviewModel.fromJson(resp);
    if (homeReviewModel.status == "success") {
      return HomeReviewCardComponent(reviews: homeReviewModel.data ?? [], data: data);
    }
    return const SizedBox.shrink();
  }

  Future<Widget> getVideoReviewsWidget(String endPoint, HomePageLayoutData data) async {
    if (endPoint.startsWith("/")) {
      endPoint = endPoint.substring(1);
    }
    var resp = await ApiCall.get("${UrlApi.homeData}/$endPoint");
    HomeReviewModel homeReviewModel = HomeReviewModel.fromJson(resp);
    if (homeReviewModel.status == "success") {
      return HomeReviewVideoCardComponent(reviews: homeReviewModel.data ?? [], data: data);
    }
    return const SizedBox.shrink();
  }

  Future<Widget> getArticlesWidget(String endPoint, HomePageLayoutData data) async {
    if (endPoint.startsWith("/")) {
      endPoint = endPoint.substring(1);
    }
    try {
      var resp = await ApiCall.get("${UrlApi.homeData}/$endPoint");
      LoggerUtil.instance.e("Articles Response: $resp");

      ArticleModel articleModel = ArticleModel.fromJson(resp);
      if (articleModel.status == "success") {
        return ArticleCardComponent(data: data, articles: articleModel.data ?? []);
      }
    } catch (e) {
      LoggerUtil.instance.logError("Error in getArticlesWidget: $e");
    }
    return const SizedBox.shrink();
  }
}
