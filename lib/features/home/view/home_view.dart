import 'package:drHeals/core/design_system/arc_spinner.dart';
import 'package:drHeals/core/design_system/error_state_card.dart';
import 'package:drHeals/core/design_system/floating_cart_bar.dart';
import 'package:drHeals/core/design_system/offline_banner.dart';
import 'package:drHeals/core/helper/dialog_helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/bottom_nav_bar.dart';
import 'package:drHeals/features/home/controller/home_controller.dart';
import 'package:drHeals/features/home/widgets/home_header.dart';
import 'package:drHeals/features/home/widgets/home_skeleton.dart';
import 'package:drHeals/features/home/widgets/quick_tile.dart';
import 'package:drHeals/features/home/widgets/upload_rx_card.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/data_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final HomeController controller = Get.put(HomeController());
  final AppController appController = Get.find<AppController>();
  final DataController dataController = Get.find<DataController>();
  DateTime? _lastBackPressed;

  void _onBack() {
    final now = DateTime.now();
    if (_lastBackPressed == null || now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
      _lastBackPressed = now;
      SnackBarHelper.exitToast();
    } else {
      SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) => _onBack(),
      child: Obx(() {
        final offline = appController.offline.value;
        final brightness = Theme.of(context).brightness;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          // The offline banner is inverse, so the status bar icons are too.
          value: offline
              ? context.plainSystemBars.copyWith(
                  statusBarIconBrightness: brightness,
                  statusBarBrightness: brightness == Brightness.dark ? Brightness.light : Brightness.dark,
                )
              : context.plainSystemBars,
          child: Scaffold(
            body: Column(
              children: [
                Container(
                  height: MediaQuery.paddingOf(context).top,
                  color: offline ? colors.onSurface : colors.primaryContainer,
                ),
                if (offline) OfflineBanner(onRetry: controller.reload),
                Expanded(
                  child: RefreshIndicator.noSpinner(
                    onRefresh: controller.reload,
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Stack(
                        children: [
                          Container(
                            height: 150,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [colors.primaryContainer, colors.surface],
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              const HomeHeader(),
                              const _OrDivider(),
                              _buildShortcuts(context),
                              _buildServerBlocks(),
                              const _HelpPrompt(),
                              // Keeps the last block clear of the floating cart bar.
                              const SizedBox(height: 145),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            floatingActionButton: const FloatingCartBar(),
            floatingActionButtonLocation: const _CartBarLocation(),
            bottomNavigationBar: BottomNavBarComponent(activeIndex: 0),
          ),
        );
      }),
    );
  }

  Widget _buildShortcuts(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Column(
        spacing: AppSpacing.s3,
        children: [
          Obx(
            () => UploadRxCard(
              actionNeeded: dataController.isPrescriptionApproved.value,
              onTap: () => _openGated(context, AppRoutes.uploadPrescription),
            ),
          ),
          Row(
            spacing: AppSpacing.s2,
            children: [
              Expanded(
                child: Obx(
                  () => QuickTile(
                    icon: Symbols.replay_rounded,
                    title: 'Quick Order',
                    subtitle: 'Reorder easily',
                    loading: controller.isQuickOrdering.value,
                    onTap: () => controller.onQuickOrderClick(context),
                  ),
                ),
              ),
              Expanded(
                child: QuickTile(
                  icon: Symbols.local_shipping_rounded,
                  title: 'Track Order',
                  subtitle: 'Real-time updates',
                  onTap: () => _openGated(context, AppRoutes.myOrders),
                ),
              ),
              Expanded(
                child: QuickTile(
                  icon: Symbols.emergency_rounded,
                  title: 'Emergency',
                  subtitle: '60 min delivery',
                  badge: 'Bangalore Only',
                  emergency: true,
                  onTap: _callEmergency,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildServerBlocks() {
    return Obx(() {
      final state = dataController.state;
      if (dataController.layoutFailed.value) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 14, AppSpacing.screenPadding, 0),
          child: ErrorStateCard(
            title: 'Couldn’t load your home page',
            message: 'Something went wrong while loading offers and products. Your cart is safe.',
            onRetry: dataController.fetchHomePageLayouts,
          ),
        );
      }
      if (!state.isLayoutInitialized) {
        // Also covers a login or logout that reset the data while this page stayed open.
        WidgetsBinding.instance.addPostFrameCallback((_) => dataController.fetchHomePageLayouts());
        return const HomeSkeleton();
      }
      return Column(
        children: [
          if (controller.isRefreshing.value) const _RefreshDisc(),
          for (final block in state.homePageLayouts)
            FutureBuilder<Widget?>(
              key: ValueKey(block.id),
              future: block.cardFuture,
              builder: (context, snapshot) {
                // A refresh keeps the previous content on screen until the new one arrives.
                if (snapshot.connectionState != ConnectionState.done && !snapshot.hasData) {
                  return HomeBlockSkeleton(type: block.type);
                }
                return snapshot.data ?? const SizedBox.shrink();
              },
            ),
        ],
      );
    });
  }

  void _openGated(BuildContext context, String route) {
    if (appController.isGuest) {
      DialogHelper.showGuestLoginDialog(context);
    } else {
      appRouter.pushNamed(route);
    }
  }

  Future<void> _callEmergency() async {
    final phone = appController.appConfig.sosNumber;
    if (phone == null || phone.isEmpty) {
      SnackBarHelper.error("Support contact not available");
      return;
    }
    final url = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      SnackBarHelper.error("Could not launch dialer");
    }
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final line = Expanded(child: Container(height: 1, color: colors.outline.withValues(alpha: 0.6)));
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 14, AppSpacing.screenPadding, 13),
      child: Row(
        spacing: 6,
        children: [
          line,
          Text('OR', style: context.textStyles.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
          line,
        ],
      ),
    );
  }
}

class _RefreshDisc extends StatelessWidget {
  const _RefreshDisc();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Refreshing',
      // The disc hangs 8 into the top gap of the first block.
      child: SizedBox(
        height: 44,
        child: OverflowBox(
          alignment: Alignment.topCenter,
          maxHeight: 52,
          child: Container(
            width: 40,
            height: 40,
            margin: const EdgeInsets.only(top: AppSpacing.s3),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.appColors.surface,
              shape: BoxShape.circle,
              boxShadow: context.appShadows.s2,
            ),
            child: const ArcSpinner(),
          ),
        ),
      ),
    );
  }
}

class _HelpPrompt extends StatelessWidget {
  const _HelpPrompt();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 28, AppSpacing.screenPadding, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => appRouter.pushNamed(AppRoutes.helpAndSupport),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'Need a little help?',
                    style: context.textStyles.displayMedium?.copyWith(letterSpacing: 0, color: colors.primaryContainer),
                  ),
                ),
                Text(
                  'Tell us what you’re looking for ›',
                  style: context.textStyles.titleSmall?.copyWith(fontSize: 15, height: 20 / 15, color: colors.primary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Full width, 12 above the bottom navigation.
class _CartBarLocation extends FloatingActionButtonLocation {
  const _CartBarLocation();

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry geometry) {
    return Offset(0, geometry.contentBottom - geometry.floatingActionButtonSize.height - AppSpacing.s3);
  }
}
