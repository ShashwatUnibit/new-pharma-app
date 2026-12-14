import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/routes/app_router.dart';
import '../../../../core/api/call.api.dart';
import '../../../../core/api/url.api.dart';
import '../../../../core/routes/app_router_name.dart';
import '../../../../data/models/order.model.dart';

class MyOrdersController extends GetxController {
  RxList<OrderData> orderList = <OrderData>[].obs;
  int currentPage = 1;
  int futurePage = 1;
  RxBool isLoading = false.obs;
  RxString selectedStatus = "All".obs;
  List<String> statusList = ["All", "Pending", "Processing", "Shipped", "In Transit", "Out for Delivery", "Delivered", "Cancelled", "Returned"];
  ScrollController statusScrollController = ScrollController();

  void changeStatus(int index, BuildContext context) {
    if (selectedStatus.value == statusList[index]) return;
    selectedStatus.value = statusList[index];
    currentPage = 1;
    futurePage = 1;
    orderList.clear();
    fetchOrders();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      double screenWidth = MediaQuery.of(context).size.width;
      double itemWidth = 100.0;
      double offset = (index * itemWidth) - (screenWidth / 2) + (itemWidth / 2);

      statusScrollController.animateTo(
        offset.clamp(statusScrollController.position.minScrollExtent, statusScrollController.position.maxScrollExtent),

        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  void onScrollEnd() {
    if (futurePage > currentPage) {
      currentPage = futurePage;
      fetchOrders();
    }
  }

  Future<void> fetchOrders() async {
    String api = "${UrlApi.orders}?page=$currentPage&limit=10";
    if (selectedStatus.value != "All") {
      api += "&status=${selectedStatus.value}";
    }
    isLoading.value = true;
    var resp = await ApiCall.get(api);
    isLoading.value = false;

    OrderModel orderModel = OrderModel.fromJson(resp);
    if (orderModel.status == "success") {
      orderList.addAll(orderModel.data?.orders ?? []);
      orderList.refresh();
      if (orderModel.data?.orders != null && orderModel.data?.orders?.isNotEmpty == true) futurePage++;
    }
  }

  void navigateToOrderDetails(String orderId) {
    appRouter.pushNamed(AppRoutes.orderDetails, extra: {'orderId': orderId}).then((value) {
      currentPage = 1;
      futurePage = 1;
      orderList.clear();
      fetchOrders();
    });
  }
}
