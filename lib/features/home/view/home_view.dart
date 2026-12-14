import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/core/widgets/bottom_nav_bar.dart';
import 'package:drHeals/data/models/homePageLayout.model.dart';
import 'package:drHeals/features/home/widgets/grid_card.dart';
import 'package:drHeals/services/data_service.dart';
import 'package:get/get.dart';
import 'package:drHeals/features/home/controller/home_controller.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/helper/cacheNetworkImage.helper.dart';
import '../../../core/helper/dialog_helper.dart';
import '../../../core/widgets/address/bottomSheet/address_bottom_sheet.dart';
import '../../../services/app_service.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    DateTime? lastBackPressed;
    final appController = Get.find<AppController>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        final now = DateTime.now();
        if (lastBackPressed == null || now.difference(lastBackPressed!) > const Duration(seconds: 2)) {
          lastBackPressed = now;
          SnackBarHelper.exitToast();
          return;
        } else {
          SystemNavigator.pop();
        }
        return;
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: context.colors.surface,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(100),
            child: Obx(() {
              final address = controller.appController.defaultAddress.value;
              if (address.id == null) {
                return AppBarComponent().buildAppBar(
                  titleWidget: Row(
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
                            GestureDetector(
                              onTap: () {
                                if (appController.isGuest) {
                                  DialogHelper.showGuestLoginDialog(context);
                                  return;
                                }
                                appRouter.pushNamed(AppRoutes.myAddresses);
                              },
                              child: Text(
                                "Add Address",
                                style: TextStyle(
                                  color: context.colors.onPrimary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  decoration: TextDecoration.underline,
                                  decorationColor: context.colors.onPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  showBackButton: false,
                  showCartIcon: true,
                );
              }

              final title = "${address.city}, India";
              return AppBarComponent().buildFromConfig(
                AppBarConfig.location(
                  title: title,
                  onTitleTap: () => showAddressBottomSheet(context, selectedId: address.id ?? ""),
                ),
              );
            }),
          ),
          body: ListView(
            padding: EdgeInsets.only(bottom: 100),
            children: [
              //Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(color: context.colors.primaryContainer),
                child: ElevatedButton(
                  onPressed: () {
                    Get.delete<SearchController>();
                    appRouter.pushNamed(AppRoutes.search);
                  },
                  style: ButtonStyle(
                    minimumSize: const WidgetStatePropertyAll(Size(double.infinity, 50)),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: context.colors.outlineVariant, width: 0.3),
                      ),
                    ),
                    backgroundColor: WidgetStatePropertyAll(context.colors.surface),
                    overlayColor: const WidgetStatePropertyAll(Colors.transparent),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: context.colors.onSurfaceVariant, size: 25),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          "Search medicines, brands, etc.",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.titleMedium?.copyWith(color: context.colors.onSurfaceVariant),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Shortcuts 4 grid
              GridView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                primary: false,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 15, crossAxisSpacing: 15, mainAxisExtent: 128),
                children: [
                  GridCard(
                    shortcut: HomeShortcut(
                      title: "Quick Order",
                      subtitle: "Reorder easily",
                      iconImage: AssetUtil.quickOrder(),
                      iconColor: context.colors.onPrimary,
                      iconCardColor: Color(0xFFFFA500),
                      cardColor: const Color(0xFFFFF9EF),
                      onTap: () => controller.onQuickOrderClick(context),
                    ),
                  ),
                  GridCard(
                    shortcut: HomeShortcut(
                      title: 'Track Order',
                      subtitle: 'Real-time updates',
                      iconImage: AssetUtil.trackOrder(),
                      iconColor: context.colors.onPrimary,
                      iconCardColor: Color(0xFF0000A2),
                      cardColor: const Color(0xFFEEF4FF),
                      onTap: () {
                        if (appController.isGuest) {
                          DialogHelper.showGuestLoginDialog(context);
                        } else {
                          appRouter.pushNamed(AppRoutes.myOrders);
                        }
                      },
                    ),
                  ),
                  Obx(() {
                    final dataController = Get.find<DataController>();
                    final isApproved = dataController.isPrescriptionApproved.value;
                    return GridCard(
                      shortcut: HomeShortcut(
                        title: 'Upload Rx',
                        subtitle: 'Get your medicines',
                        iconImage: AssetUtil.document(),
                        iconColor: context.colors.onPrimary,
                        cardColor: const Color(0xFFF0FDFA),
                        badgeText: isApproved ? 'Action Needed' : null,
                        badgeColor: context.colors.error,
                        onTap: () {
                          if (appController.isGuest) {
                            DialogHelper.showGuestLoginDialog(context);
                          } else {
                            appRouter.pushNamed(AppRoutes.uploadPrescription);
                          }
                        },
                        iconCardColor: Color(0xFF01C9AC),
                      ),
                    );
                  }),
                  GridCard(
                    shortcut: HomeShortcut(
                      title: 'Emergency',
                      subtitle: '60 min delivery',
                      iconImage: AssetUtil.error(),
                      iconColor: context.colors.onPrimary,
                      iconCardColor: Color(0xFFFF3B3B),
                      cardColor: const Color(0xFFFFF1F2),
                      isEmergency: true,
                      onTap: () async {
                        final phone = appController.appConfig.sosNumber;
                        if (phone != null && phone.isNotEmpty) {
                          final Uri url = Uri(scheme: 'tel', path: phone);
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url);
                          } else {
                            SnackBarHelper.error("Could not launch dialer");
                          }
                        } else {
                          SnackBarHelper.error("Support contact not available");
                        }
                      },
                    ),
                  ),
                ],
              ),
              //Carousel Banners from backend
              Obx(() {
                final dataController = Get.find<DataController>();
                final dataState = dataController.state;
                if (!dataState.isLayoutInitialized) {
                  return Center(
                    child: Padding(padding: const EdgeInsets.symmetric(vertical: 50), child: LoadingPage.listLoading()),
                  );
                } else {
                  return ListView.builder(
                    primary: false,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: dataState.homePageLayouts.length,
                    itemBuilder: (context, index) {
                      final HomePageLayoutData data = dataState.homePageLayouts[index];
                      final Future<Widget?>? cardFuture = data.cardFuture;
                      return FutureBuilder(
                        future: cardFuture,
                        builder: (_, snapshot) {
                          if (snapshot.connectionState == ConnectionState.done) {
                            return snapshot.data ?? SizedBox.shrink();
                          } else {
                            return Center(
                              child: Padding(padding: const EdgeInsets.symmetric(vertical: 20), child: LoadingPage.listLoading()),
                            );
                          }
                        },
                      );
                    },
                  );
                }
              }),

              Obx(() {
                final dataController = Get.find<DataController>();
                if (dataController.state.homePageLayouts.isEmpty) {
                  return FutureBuilder(
                    future: dataController.fetchHomePageLayouts(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: Padding(padding: const EdgeInsets.symmetric(vertical: 50), child: LoadingPage.listLoading()),
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  );
                }
                return const SizedBox.shrink();
              }),
              const SizedBox(height: 20),
            ],
          ),

          floatingActionButton: Obx(() {
            final dataController = Get.find<DataController>();
            final cartItems = dataController.cartItems;
            final cartCount = appController.state.cartCount;

            if (cartCount == 0 || cartItems.isEmpty) {
              return const SizedBox.shrink();
            }

            final latestProduct = cartItems.last.productId;
            final imageUrl = latestProduct?.imagesAndMedia?.thumbnailImage ?? "";

            return GestureDetector(
              onTap: () => appRouter.pushNamed(AppRoutes.cart),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: context.colors.primary,
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: [BoxShadow(color: context.colors.primary.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 2))],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      clipBehavior: Clip.antiAlias,
                      child: imageUrl.isNotEmpty ? CacheNetworkImageHelper.getImage(imageUrl, 48, 48) : Icon(Icons.shopping_cart_outlined, color: context.colors.primary, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "View cart",
                          style: context.textStyles.titleMedium?.copyWith(color: context.colors.onPrimary, fontWeight: FontWeight.w500, fontSize: 14, height: 1.1),
                        ),
                        Text(
                          "$cartCount ${cartCount > 1 ? 'Items' : 'Item'}",
                          style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onPrimary.withValues(alpha: 0.9), fontWeight: FontWeight.w400, fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    // Chevron icon
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: context.colors.onPrimary.withValues(alpha: 0.3), width: 1),
                      ),
                      child: Icon(Icons.chevron_right_rounded, color: context.colors.onPrimary, size: 24),
                    ),
                  ],
                ),
              ),
            );
          }),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          bottomNavigationBar: BottomNavBarComponent(activeIndex: 0),
        ),
      ),
    );
  }
}
