import 'package:drHeals/services/app_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../routes/app_router.dart';
import '../routes/app_router_name.dart';
import '../utils/asset.util.dart';
import '../utils/theme.util.dart';

class BottomNavBarComponent extends StatelessWidget {
  BottomNavBarComponent({super.key, required this.activeIndex});

  final int activeIndex;
  final AppController appController = Get.find<AppController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        margin: const EdgeInsets.only(top: 0),
        decoration: BoxDecoration(
          color: context.colors.surface,
          border: Border(top: BorderSide(color: context.colors.outline.withValues(alpha: .5))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            buildNavItem(context, AssetUtil.homeIcon(), "Home", 0, () => appRouter.goNamed(AppRoutes.home)),
            buildNavItem(context, AssetUtil.myOrderIcon(), "Orders", 1, () {
              if (appController.isGuest) {
                appRouter.pushNamed(AppRoutes.login);
                return;
              }
              appRouter.goNamed(AppRoutes.myOrders);
            }),
            buildNavItem(context, AssetUtil.wishIcon(), "Wishlist", 2, () {
              if (appController.isGuest) {
                appRouter.pushNamed(AppRoutes.login);
                return;
              }
              appRouter.goNamed(AppRoutes.wishList, extra: {"fromProfile": false});
            }),
            buildNavItem(context, AssetUtil.profileIcon(), "Profile", 3, () {
              if (appController.isGuest) {
                appRouter.pushNamed(AppRoutes.login);
                return;
              }
              appRouter.goNamed(AppRoutes.profileMenu);
            }),
          ],
        ),
      ),
    );
  }

  MaterialButton buildNavItem(BuildContext context, String icon, String text, int index, Function()? onTap) {
    return MaterialButton(
      onPressed: onTap,
      minWidth: 0,
      padding: EdgeInsets.symmetric(horizontal: 25),
      visualDensity: VisualDensity.compact,
      highlightColor: Colors.transparent,
      // splashColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(100))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(icon, height: 20, width: 20, color: activeIndex == index ? context.theme.colorScheme.primary : context.theme.colorScheme.onSurfaceVariant),
          SizedBox(height: 5),
          Text(
            text,
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: activeIndex == index ? context.theme.colorScheme.primary : context.theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
