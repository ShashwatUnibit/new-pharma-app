import 'package:get/get.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/app_bar_controller.dart';
import 'package:flutter/material.dart';

enum AppBarActionType { addAllToCart, cart, cartBadge, wallet, profile }

class AppBarConfig {
  const AppBarConfig({this.title, this.titleWidget, this.showBackButton = true, this.showLogo = false, this.actions = const [], this.height = 100, this.showLocationInTitle = false, this.onTitleTap});

  final String? title;
  final Widget? titleWidget;
  final bool showBackButton;
  final bool showLogo;
  final List<AppBarActionType> actions;
  final double height;
  final bool showLocationInTitle;
  final VoidCallback? onTitleTap;

  const AppBarConfig.home()
    : title = null,
      titleWidget = null,
      showBackButton = false,
      showLogo = true,
      actions = const [AppBarActionType.cart],
      height = 100,
      showLocationInTitle = false,
      onTitleTap = null;

  const AppBarConfig.sectionTitle({required String this.title, this.actions = const []})
    : titleWidget = null,
      showBackButton = true,
      showLogo = false,
      height = 100,
      showLocationInTitle = false,
      onTitleTap = null;

  const AppBarConfig.location({required this.title, this.titleWidget, this.showBackButton = false, this.onTitleTap})
    : showLogo = false,
      actions = const [AppBarActionType.cartBadge],
      height = 100,
      showLocationInTitle = true;
}

class AppBarComponent {
  AppBarComponent({this.showRadius = true});
  final bool showRadius;
  PreferredSize buildFromConfig(AppBarConfig config) {
    return PreferredSize(
      preferredSize: Size.fromHeight(config.height),
      child: Builder(
        builder: (context) {
          return ClipRRect(
            borderRadius: showRadius
                ? BorderRadiusGeometry.only(bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12))
                : BorderRadiusGeometry.only(bottomLeft: Radius.circular(0), bottomRight: Radius.circular(0)),
            child: SizedBox(
              height: config.height,
              child: AppBar(
                backgroundColor: context.colors.primary,
                scrolledUnderElevation: 0,
                title: _buildTitle(context, config),
                leading: _buildLeading(context, config.showBackButton),
                automaticallyImplyLeading: false,
                actions: [for (final action in config.actions) _buildAction(context, action), const SizedBox(width: 10)],
              ),
            ),
          );
        },
      ),
    );
  }

  PreferredSize buildAppBar({
    String? title,
    Widget? titleWidget,
    bool showBackButton = true,
    bool showLogo = false,
    bool showProfileIcon = false,
    bool showWallet = false,
    bool showWishListIcon = false,
    bool showCartIcon = false,
    bool showAddAllToCartButton = false,
    VoidCallback? onTitleTap,
  }) {
    final actions = <AppBarActionType>[
      if (showAddAllToCartButton) AppBarActionType.addAllToCart,
      if (showCartIcon) AppBarActionType.cart,
      if (showWallet) AppBarActionType.wallet,
      if (showProfileIcon) AppBarActionType.profile,
    ];

    return buildFromConfig(AppBarConfig(title: title, titleWidget: titleWidget, showBackButton: showBackButton, showLogo: showLogo, actions: actions, onTitleTap: onTitleTap));
  }

  Widget? _buildTitle(BuildContext context, AppBarConfig config) {
    if (config.titleWidget != null) {
      return config.titleWidget;
    }

    if (config.showLocationInTitle) {
      return InkWell(
        onTap: config.onTitleTap,
        splashColor: context.colors.onPrimary.withValues(alpha: 0.1),
        highlightColor: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(color: context.colors.onPrimary.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(18)),
                child: Icon(Icons.location_on_outlined, color: context.colors.onPrimary, size: 30),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Deliver to",
                      style: TextStyle(color: context.colors.onPrimary, fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            config.title ?? "- -",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: context.colors.onPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline,
                              decorationColor: context.colors.onPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 3),
                        Icon(Icons.keyboard_arrow_down_rounded, color: context.colors.onPrimary, size: 24),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (config.showLogo) {
      return Image.asset(AssetUtil.logo(), height: 75, width: 75, alignment: Alignment.center);
    }

    if (config.title == null) {
      return null;
    }

    return Text(
      config.title!,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: context.colors.onPrimary),
    );
  }

  Widget? _buildLeading(BuildContext context, bool showBackButton) {
    if (!Navigator.canPop(context) || !showBackButton) {
      return null;
    }

    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Semantics(
        label: "Back Button",
        button: true,
        child: MaterialButton(
          onPressed: () => appRouter.pop(),
          padding: EdgeInsets.zero,
          visualDensity: VisualDensity.compact,
          minWidth: 0,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          elevation: 0,
          highlightElevation: 0,
          child: Icon(Icons.arrow_back, size: 22, color: context.colors.onPrimary),
        ),
      ),
    );
  }

  Widget _buildAction(BuildContext context, AppBarActionType actionType) {
    final appBarController = Get.find<AppBarController>();

    switch (actionType) {
      case AppBarActionType.addAllToCart:
        return const SizedBox.shrink();
      case AppBarActionType.cart:
        return Obx(() {
          int cartCount = appBarController.cartCount.value;
          return SizedBox(
            width: 50,
            height: 45,
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                IconButton(
                  onPressed: () => appRouter.pushNamed(AppRoutes.cart),
                  style: IconButton.styleFrom(
                    minimumSize: Size(40, 40),
                    fixedSize: Size(40, 40),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                    visualDensity: VisualDensity.compact,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: Icon(Icons.shopping_cart_outlined, size: 24, color: context.colors.onPrimary),
                ),
                if (cartCount > 0)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      constraints: BoxConstraints(minWidth: 20, minHeight: 20),
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(color: Colors.redAccent, borderRadius: BorderRadius.circular(12)),
                      alignment: Alignment.center,
                      child: Text(
                        cartCount > 99 ? '99+' : '$cartCount',
                        style: context.textStyles.titleSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 11),
                      ),
                    ),
                  ),
              ],
            ),
          );
        });
      case AppBarActionType.cartBadge:
        return Obx(() {
          int cartCount = appBarController.cartCount.value;
          return Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  onPressed: () => appRouter.pushNamed(AppRoutes.cart),
                  style: IconButton.styleFrom(
                    minimumSize: Size(40, 40),
                    fixedSize: Size(40, 40),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                    visualDensity: VisualDensity.compact,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: Icon(Icons.shopping_cart_outlined, size: 24, color: context.colors.onPrimary),
                ),
                if (cartCount > 0)
                  Positioned(
                    right: -2,
                    top: -1,
                    child: Container(
                      constraints: BoxConstraints(minWidth: 20, minHeight: 20),
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(color: Colors.redAccent, borderRadius: BorderRadius.circular(12)),
                      alignment: Alignment.center,
                      child: Text(
                        cartCount > 99 ? '99+' : '$cartCount',
                        style: context.textStyles.titleSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 11),
                      ),
                    ),
                  ),
              ],
            ),
          );
        });
      case AppBarActionType.wallet:
        return Obx(() {
          final walletBalance = appBarController.walletBalance.value;
          return ElevatedButton.icon(
            onPressed: () => appRouter.pushNamed(AppRoutes.wallet),
            style: ElevatedButton.styleFrom(
              minimumSize: Size(100, 42),
              backgroundColor: context.colors.primaryContainer.withValues(alpha: 0.1),
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.symmetric(horizontal: 5),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
              elevation: 0,
            ),
            iconAlignment: IconAlignment.end,
            icon: Container(
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(color: context.colors.secondary, borderRadius: BorderRadius.circular(100)),
              child: Icon(Icons.add, size: 15, color: context.colors.primary),
            ),
            label: Row(
              children: [
                Image.asset(AssetUtil.walletIcon(), height: 16, width: 16, color: context.colors.onPrimary),
                SizedBox(width: 4),
                Text(NumberUtil.formatNumber(walletBalance), style: context.textStyles.titleSmall?.copyWith(fontSize: 14, color: context.colors.onPrimary)),
              ],
            ),
          );
        });
      case AppBarActionType.profile:
        return Obx(() {
          final profilePicture = appBarController.profilePicture.value;
          return Row(
            children: [
              SizedBox(width: 3),
              IconButton(
                onPressed: () => appRouter.pushNamed(AppRoutes.profileMenu),
                style: IconButton.styleFrom(
                  minimumSize: Size(50, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  padding: EdgeInsets.zero,
                  backgroundColor: Colors.amber,
                ),
                icon: profilePicture.isNotEmpty
                    ? CacheNetworkImageHelper.getImage(profilePicture, 40, 40, borderRadius: 100)
                    : Image.asset(AssetUtil.profileIcon(), height: 20, width: 20, color: context.colors.primary),
              ),
            ],
          );
        });
    }
  }
}
