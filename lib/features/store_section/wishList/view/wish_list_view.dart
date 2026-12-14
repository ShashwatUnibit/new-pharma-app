import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/features/store_section/wishList/controller/wish_list_controller.dart';
import 'package:drHeals/features/store_section/wishList/widgets/wish_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scroll_shadow/flutter_scroll_shadow.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import '../../../../core/helper/snackbar_helper.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/routes/app_router_name.dart';
import '../../../../core/widgets/bottom_nav_bar.dart';

class WishListView extends StatelessWidget {
  WishListView({super.key, required this.fromProfile});

  final WishListController myWishListController = WishListController();
  final bool fromProfile;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    myWishListController.onInitialize();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (fromProfile) {
          appRouter.goNamed(AppRoutes.profileMenu);
          return;
        }
        appRouter.goNamed(AppRoutes.home);
        return;
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: context.colors.surface,
          appBar: AppBarComponent().buildAppBar(title: "My Wishlist", showAddAllToCartButton: true, showCartIcon: true),
          body: ScrollShadow(
            color: colors.onSurface.withValues(alpha: 0.05),
            child: Obx(() {
              return LazyLoadScrollView(
                onEndOfPage: () => myWishListController.onScrollEnd(),
                isLoading: myWishListController.isLoading.value,
                child: ListView(
                  children: [
                    myWishListController.wishList.isEmpty && !myWishListController.isLoading.value
                        ? Padding(
                            padding: const EdgeInsets.symmetric(vertical: 250),
                            child: Center(
                              child: Column(
                                children: [
                                  Icon(Icons.favorite_border_outlined, size: 60, color: colors.outlineVariant),
                                  const SizedBox(height: 10),
                                  Text("Your wishlist is empty.", style: TextStyle(fontSize: 16, color: colors.onSurfaceVariant)),
                                ],
                              ),
                            ),
                          )
                        : ListView.separated(
                            shrinkWrap: true,
                            primary: false,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                            itemCount: myWishListController.wishList.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final item = myWishListController.wishList[index];
                              return WishCard(item: item, controller: myWishListController);
                            },
                          ),
                    Visibility(
                      visible: myWishListController.isLoading.value,
                      child: Padding(padding: const EdgeInsets.symmetric(vertical: 20), child: LoadingPage.listLoading()),
                    ),
                  ],
                ),
              );
            }),
          ),
          bottomNavigationBar: BottomNavBarComponent(activeIndex: 2),
        ),
      ),
    );
  }
}
