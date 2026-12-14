import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_scroll_shadow/flutter_scroll_shadow.dart';
import 'package:get/get.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import '../../../../core/helper/loading_helper.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/routes/app_router_name.dart';
import '../../../../core/widgets/bottom_nav_bar.dart';
import '../components/myOrderCard.component.dart';
import '../controller/myOrders.controller.dart';

class MyOrdersView extends StatelessWidget {
  MyOrdersView({super.key});

  final MyOrdersController controller = MyOrdersController();

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorScheme;
    controller.fetchOrders();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        appRouter.pushNamed(AppRoutes.home);
        return;
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          // appBar: AppBarComponent().buildAppBar(title: "My Orders"),
          body: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  border: Border(bottom: BorderSide(color: colors.outline)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      child: Text(
                        "My Orders",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: context.theme.colorScheme.onSurface),
                      ),
                    ),

                    // -----------Filter Buttons----------
                    SizedBox(
                      height: 30,
                      child: ListView.separated(
                        controller: controller.statusScrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.statusList.length,
                        separatorBuilder: (context, index) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          String status = controller.statusList[index];
                          return Obx(() {
                            bool selected = controller.selectedStatus.value == status;
                            return Semantics(
                              label: "order_status_filter_${index + 1}",
                              value: status,
                              button: true,
                              selected: selected,
                              excludeSemantics: true,
                              child: MaterialButton(
                                onPressed: () => controller.changeStatus(index, context),
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                                color: selected ? colors.primary : colors.outlineVariant,
                                splashColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                elevation: 0,
                                highlightElevation: 0,
                                child: Text(
                                  status,
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: selected ? colors.onPrimary : colors.onSurfaceVariant),
                                ),
                              ),
                            );
                          });
                        },
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),

              // ----------Orders List----------
              Expanded(
                child: Obx(
                  () => !controller.isLoading.value && controller.orderList.isEmpty
                      ? Semantics(
                          label: "no_orders_message",
                          excludeSemantics: true,
                          child: Center(
                            child: Text("No orders found.", style: TextStyle(fontSize: 16, color: colors.onSurfaceVariant)),
                          ),
                        )
                      : ScrollShadow(
                          color: colors.shadow,
                          child: LazyLoadScrollView(
                            onEndOfPage: controller.onScrollEnd,
                            isLoading: controller.isLoading.value,
                            child: ListView(
                              padding: EdgeInsets.zero,
                              children: [
                                ListView.separated(
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                  shrinkWrap: true,
                                  primary: false,
                                  physics: NeverScrollableScrollPhysics(),
                                  separatorBuilder: (context, index) => const SizedBox(height: 10),
                                  itemCount: controller.orderList.length,
                                  itemBuilder: (context, index) {
                                    final order = controller.orderList[index];
                                    return Semantics(
                                      label: "order_item_${index + 1}",
                                      container: true,
                                      explicitChildNodes: true,
                                      child: MyOrderCard(onOrderClick: controller.navigateToOrderDetails, order: order),
                                    );
                                  },
                                ),
                                Visibility(
                                  visible: controller.isLoading.value,
                                  child: Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: LoadingPage.listLoading()),
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: BottomNavBarComponent(activeIndex: 1),
        ),
      ),
    );
  }
}
