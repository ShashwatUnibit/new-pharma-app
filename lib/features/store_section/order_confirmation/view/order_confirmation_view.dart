import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/features/store_section/checkout/controller/checkout_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderConfirmationView extends StatelessWidget {
  const OrderConfirmationView({super.key, required this.orderId, required this.deliveryTime});

  final String orderId;
  final String deliveryTime;

  @override
  Widget build(BuildContext context) {
    Get.delete<CheckoutController>();
    final colors = context.colors;
    LoggerUtil.instance.d("Order Confirmation - Order ID: $orderId, Delivery Time: $deliveryTime");
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          appRouter.goNamed(AppRoutes.home);
        }
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: colors.surface,
          body: Center(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: colors.primaryContainer,
                boxShadow: [BoxShadow(color: colors.onSurface.withValues(alpha: .1), blurRadius: 6, offset: const Offset(0, 3))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(AssetUtil.success(), height: 80, width: 80),
                  const SizedBox(height: 10),
                  Text(
                    deliveryTime.isEmpty ? "Booking Placed Successfully!" : "Order Placed Successfully!",
                    style: context.textStyles.titleLarge?.copyWith(color: colors.primary),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    deliveryTime.isEmpty
                        ? "Thank you for your booking. Our team will be get in touch with you soon."
                        : "Thank you for your order. Your order has been confirmed and will be delivered soon.",
                    style: context.textStyles.titleMedium?.copyWith(color: colors.onSurfaceVariant),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: colors.surface),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Order ID", style: context.textStyles.titleMedium?.copyWith(fontSize: 14, color: colors.onSurfaceVariant)),
                            Text("OD$orderId", style: context.textStyles.titleMedium?.copyWith(fontSize: 14, color: colors.primary)),
                          ],
                        ),
                        if (deliveryTime.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Estimated Delivery",
                                style: context.textStyles.titleMedium?.copyWith(fontSize: 14, color: colors.onSurfaceVariant),
                              ),
                              Text(deliveryTime, style: context.textStyles.titleMedium?.copyWith(fontSize: 14, color: colors.primary)),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  MainButton(
                    text: "Track Order",
                    onPressed: () => appRouter.goNamed(AppRoutes.myOrders),
                    preIcon: Icons.local_shipping_outlined,
                  ),
                  const SizedBox(height: 10),
                  MainButton(
                    text: "Continue Shopping",
                    onPressed: () => appRouter.goNamed(AppRoutes.home),
                    buttonColor: Colors.transparent,
                    onButtonColor: colors.primary,
                    borderColor: colors.primary,
                  ),
                  TextButton(
                    onPressed: () => appRouter.goNamed(AppRoutes.home),
                    child: Text("Go to Home", style: context.textStyles.titleMedium?.copyWith(color: colors.onSurfaceVariant)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
