import 'package:drHeals/services/app_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../routes/app_router.dart';
import '../routes/app_router_name.dart';
import '../theme/app_tokens.dart';
import '../utils/theme.util.dart';

class BottomNavBarComponent extends StatelessWidget {
  BottomNavBarComponent({super.key, required this.activeIndex});

  final int activeIndex;
  final AppController appController = Get.find<AppController>();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(top: BorderSide(color: colors.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 9, 4, 13),
          child: Row(
            children: [
              buildNavItem(context, Symbols.home_rounded, "Home", 0, () => appRouter.goNamed(AppRoutes.home)),
              buildNavItem(context, Symbols.receipt_long_rounded, "Orders", 1, () {
                if (appController.isGuest) {
                  appRouter.pushNamed(AppRoutes.login);
                  return;
                }
                appRouter.goNamed(AppRoutes.myOrders);
              }),
              buildNavItem(context, Symbols.favorite_rounded, "Wishlist", 2, () {
                if (appController.isGuest) {
                  appRouter.pushNamed(AppRoutes.login);
                  return;
                }
                appRouter.goNamed(AppRoutes.wishList, extra: {"fromProfile": false});
              }),
              buildNavItem(context, Symbols.person_rounded, "Profile", 3, () {
                if (appController.isGuest) {
                  appRouter.pushNamed(AppRoutes.login);
                  return;
                }
                appRouter.goNamed(AppRoutes.profileMenu);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildNavItem(BuildContext context, IconData icon, String text, int index, VoidCallback onTap) {
    final colors = context.appColors;
    final selected = activeIndex == index;
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 3,
            children: [
              Container(
                width: 56,
                height: 30,
                decoration: BoxDecoration(
                  color: selected ? colors.primaryContainer : null,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  icon,
                  size: AppSizes.iconL,
                  fill: selected ? 1 : 0,
                  color: selected ? colors.onPrimaryContainer : colors.onSurfaceVariant,
                ),
              ),
              Text(
                text,
                maxLines: 1,
                style: context.textStyles.labelMedium?.copyWith(
                  letterSpacing: 0,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? colors.onSurface : colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
