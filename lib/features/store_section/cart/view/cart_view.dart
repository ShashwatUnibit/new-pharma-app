import 'package:get/get.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:drHeals/core/widgets/dialog/confirmation_dialog.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/data/models/cart.model.dart';
import 'package:drHeals/features/store_section/cart/controller/cart_controller.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/asset.util.dart';
import '../../../../core/utils/theme.util.dart';

class CartView extends StatelessWidget {
  CartView({super.key, this.addedByAdmin = false});

  final bool addedByAdmin;
  final CartController cartController = CartController();

  @override
  Widget build(BuildContext context) {
    cartController.addedByAdmin.value = addedByAdmin;
    cartController.fetchShippingFee();
    cartController.fetchCartItems(showLoadingDialog: false);
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (didPop) {
          Get.delete<CartController>();
        }
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            surfaceTintColor: Colors.white,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1.0),
              child: Container(color: const Color(0xFFE2E8F0), height: 1.0),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF1E293B)),
              onPressed: () => appRouter.pop(),
            ),
            title: Obx(() {
              final count = cartController.cartItems.length;
              return Text(
                "My Cart ($count)",
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18, color: Color(0xFF1E293B)),
              );
            }),
            actions: [
              TextButton(
                onPressed: () {
                  if (cartController.cartItems.isNotEmpty) {
                    showAddressActionConfirmationDialog(
                      context,
                      title: "Remove All Items",
                      content: "Are you sure you want to completely clear your cart?",
                      onConfirm: () {
                        cartController.removeAllFromCart();
                      },
                    );
                  }
                },
                child: const Text(
                  "Remove All",
                  style: TextStyle(color: Color(0xFFEF4444), fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: Obx(() {
            if (cartController.isLoading.value) {
              return Center(child: CircularProgressIndicator(color: context.colors.primary));
            }

            if (cartController.cartItems.isEmpty) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 100),
                  const Icon(Icons.shopping_cart_outlined, size: 80, color: Color(0xFFCBD5E1)),
                  const SizedBox(height: 10),
                  const Text(
                    "Your cart is empty",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Color(0xFF1E293B)),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                    child: Text(
                      "Looks like you haven't added anything to your cart yet.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Color(0xFF64748B)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  MainButton(text: "Shop Now", onPressed: () => appRouter.pushNamed(AppRoutes.home), width: 120, height: 45),
                ],
              );
            }

            return Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      // --- Cart Items ---
                      ...cartController.cartItems.asMap().entries.map((entry) {
                        final int index = entry.key;
                        final CartData item = entry.value;
                        return Padding(padding: const EdgeInsets.only(bottom: 12), child: _buildCartItemCard(context, cartController, item, index));
                      }),

                      // --- Order Summary ---
                      const SizedBox(height: 8),
                      Obx(() {
                        return Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Order Summary",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                              ),
                              const SizedBox(height: 16),
                              _priceRow(context, "Subtotal", "₹${NumberUtil.truncateToDecimal(cartController.subtotalAmount.value)}", isMuted: true),
                              // _priceRow("Savings", "-₹${NumberUtil.truncateToDecimal(cartController.productDiscountOnlyAmount.value)}", highlight: true),
                              // _priceRow(
                              //   context,
                              //   "Taxable Amount",
                              //   "₹${NumberUtil.truncateToDecimal(cartController.taxableAmount.value)}",
                              //   isMuted: true,
                              // ),
                              // _priceRow(context, "SGST", "₹${NumberUtil.truncateToDecimal(cartController.sgstAmount.value)}", isMuted: true),
                              // _priceRow(context, "CGST", "₹${NumberUtil.truncateToDecimal(cartController.cgstAmount.value)}", isMuted: true),
                              // _priceRow(context, "Total Tax", "₹${NumberUtil.truncateToDecimal(cartController.totalTaxAmount.value)}", isMuted: true),
                              _priceRow(
                                context,
                                "Delivery Fee",
                                cartController.appController.defaultAddress.value.id == null
                                    ? "Add Address"
                                    : (cartController.shippingFees.value == 0)
                                    ? "FREE"
                                    : "₹${NumberUtil.truncateToDecimal(cartController.shippingFees.value)}",
                                highlight: cartController.shippingFees.value == 0,
                                onValueTap: cartController.appController.defaultAddress.value.id == null
                                    ? () => appRouter.pushNamed(AppRoutes.myAddresses)
                                    : null,
                              ),
                              if (cartController.platformFeeAmount.value > 0)
                                _priceRow(
                                  context,
                                  "Platform Fee",
                                  "₹${NumberUtil.truncateToDecimal(cartController.platformFeeAmount.value)}",
                                  highlight: true,
                                ),
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                child: Divider(color: Color(0xFFE2E8F0), height: 1),
                              ),
                              _priceRow(
                                context,
                                "Total",
                                "₹${NumberUtil.truncateToDecimal(cartController.totalAmount.value)}",
                                isTotal: true,
                                highlightTotalVal: true,
                              ),
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),

                // --- Bottom Button Box ---
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, -4))],
                  ),
                  child: SafeArea(
                    top: false,
                    child: MainButton(
                      text: "Proceed to Checkout",
                      onPressed: () => cartController.proceedToCheckout(context),
                      width: double.infinity,
                      height: 50,
                      borderRadius: 12,
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildCartItemCard(BuildContext context, CartController cartController, CartData item, int index) {
    final bool canDecrease = cartController.decreaseQtyStatus(
      item.productId?.inventory?.minOrderQuantity,
      item.productId?.inventory?.stockQuantity,
      item.quantity ?? 0,
    );
    final bool canIncrease = cartController.increaseQtyStatus(
      item.productId?.inventory?.maxOrderQuantity,
      item.productId?.inventory?.stockQuantity,
      item.quantity ?? 0,
    );

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image Block
              GestureDetector(
                onTap: () => cartController.navigateToProductDetails(item.productId?.id ?? ""),
                child: Container(
                  height: 85,
                  width: 85,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(16)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CacheNetworkImageHelper.getImage(item.productId?.imagesAndMedia?.thumbnailImage ?? "", 85, 85, boxFit: BoxFit.contain),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Content Block
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.productId?.brandName ?? "General",
                                style: const TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              GestureDetector(
                                onTap: () => cartController.navigateToProductDetails(item.productId?.id ?? ""),
                                child: Text(
                                  item.productId?.descriptions?.title ?? "",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        MaterialButton(
                          onPressed: () {
                            showAddressActionConfirmationDialog(
                              context,
                              title: "Are you sure want to remove this item?",
                              content: item.productId?.descriptions?.title ?? "",
                              onConfirm: () => cartController.removeFromCart(index),
                            );
                          },
                          minWidth: 45,
                          height: 45,
                          padding: EdgeInsets.zero,
                          visualDensity: VisualDensity.compact,
                          highlightColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          elevation: 0,
                          highlightElevation: 0,
                          color: context.colors.error.withValues(alpha: .1),
                          shape: const CircleBorder(),
                          child: Image.asset(AssetUtil.deleteIcon(), height: 16, width: 16, color: context.colors.error),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (NumberUtil.isDiscounted(item.productId?.pricingAndOffers?.discount)) ...[
                          Text(
                            "${item.productId?.pricingAndOffers?.currencySymbol != null && item.productId!.pricingAndOffers!.currencySymbol!.isNotEmpty ? item.productId?.pricingAndOffers?.currencySymbol : "₹"}${item.productId?.pricingAndOffers?.price ?? "--"}",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF94A3B8),
                              decoration: TextDecoration.lineThrough,
                              decorationColor: Color(0xFF94A3B8),
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Text(
                          "${item.productId?.pricingAndOffers?.currencySymbol != null && item.productId!.pricingAndOffers!.currencySymbol!.isNotEmpty ? item.productId?.pricingAndOffers?.currencySymbol : "₹"}${NumberUtil.getSellingPrice(item.productId?.pricingAndOffers?.price, item.productId?.pricingAndOffers?.discount)}",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: context.colors.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Qty Pill
                  ],
                ),
              ),
            ],
          ),
          Row(
            children: [
              () {
                final inventory = item.productId?.inventory;
                final stock = inventory?.stockQuantity ?? 0;
                final inStock = inventory?.inStock ?? true;
                final isOutOfStock = !inStock || stock <= 0;
                final isLowStock = !isOutOfStock && (item.quantity ?? 0) > stock;

                if (isOutOfStock) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      "Out of Stock",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.colors.error),
                    ),
                  );
                } else if (isLowStock) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      "Only $stock left",
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFFF59E0B)),
                    ),
                  );
                }
                return const SizedBox.shrink();
              }.call(),
              Spacer(),
              Container(
                width: 100,
                height: 34,
                decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(20)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => canDecrease ? cartController.decreaseQuantity(index, item.id ?? "") : null,
                      child: Container(
                        width: 32,
                        alignment: Alignment.center,
                        color: Colors.transparent, // Ensures hit testing works over the area
                        child: Icon(Icons.remove, size: 16, color: canDecrease ? const Color(0xFF64748B) : const Color(0xFFCBD5E1)),
                      ),
                    ),
                    Text(
                      "${item.quantity ?? 0}",
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                    ),
                    GestureDetector(
                      onTap: () => canIncrease ? cartController.increaseQuantity(index, item.id ?? "") : null,
                      child: Container(
                        width: 32,
                        alignment: Alignment.center,
                        color: Colors.transparent,
                        child: Icon(Icons.add, size: 16, color: canIncrease ? context.colors.primary : const Color(0xFFCBD5E1)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _priceRow(
    BuildContext context,
    String label,
    String value, {
    bool highlight = false,
    bool isTotal = false,
    bool isMuted = false,
    bool highlightTotalVal = false,
    VoidCallback? onValueTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              fontSize: isTotal ? 16 : 15,
              color: isTotal ? const Color(0xFF1E293B) : const Color(0xFF64748B),
            ),
          ),
          GestureDetector(
            onTap: onValueTap,
            child: Text(
              value,
              style: TextStyle(
                fontWeight: (isTotal || highlightTotalVal) ? FontWeight.w700 : FontWeight.w500,
                fontSize: (isTotal || highlightTotalVal) ? 18 : 16,
                color: highlight || highlightTotalVal ? context.colors.primary : (isMuted ? const Color(0xFF64748B) : const Color(0xFF1E293B)),
                decoration: onValueTap != null ? TextDecoration.underline : null,
                decorationColor: onValueTap != null ? context.colors.primary : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
