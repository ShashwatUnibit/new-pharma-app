import 'dart:io';
import 'package:get/get.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/data/models/cart.model.dart';
import 'package:drHeals/data/models/coupon.model.dart';
import 'package:drHeals/features/store_section/checkout/controller/checkout_controller.dart';
import 'package:drHeals/features/store_section/checkout/widgets/coupon_component.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/theme.util.dart';

class CheckoutView extends StatelessWidget {
  const CheckoutView({super.key, required this.cartItems, this.productId, this.quantity});

  final List<CartData> cartItems;
  final String? productId;
  final int? quantity;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CheckoutController());
    controller.getIsPrescriptionRequired(cartItems);
    controller.checkoutItems.value = cartItems;
    controller.fetchAvailableCouponForProducts();
    controller.fetchShippingFee();
    controller.getDefaultAddress();

    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBarComponent().buildAppBar(title: "Checkout"),
        body: Column(
          children: [
            Expanded(
              child: ListView(
                controller: controller.scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                children: [
                  // --- Delivery Address ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Delivery Address",
                              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                            ),
                            Obx(() {
                              final selectedAddress = controller.selectedAddress.value;
                              return GestureDetector(
                                onTap: () => controller.changeAddress(context),
                                child: Text(
                                  selectedAddress != null ? "Change" : "Select",
                                  style: TextStyle(fontWeight: FontWeight.w600, color: context.colors.primary, fontSize: 13),
                                ),
                              );
                            }),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Obx(() {
                          final state = controller.selectedAddress.value;
                          if (state == null) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Text("No address selected. Please select an address or add if none is added.", style: TextStyle(fontSize: 14, color: Color(0xFF64748B))),
                            );
                          }
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.location_on_outlined, color: Color(0xFF94A3B8), size: 20),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      state.addressCategory ?? "Home",
                                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1E293B)),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "${state.completeAddress ?? ''}${state.completeAddress != null ? ', ' : ''}${state.landmark ?? ''}\n${state.city ?? ''}, ${state.state ?? ''} ${state.pinCode ?? ''}",
                                      style: const TextStyle(fontSize: 13, color: Color(0xFF64748B), height: 1.4),
                                    ),
                                    const SizedBox(height: 4),
                                    Text("Phone: ${state.mobile ?? ''}", style: const TextStyle(fontSize: 13, color: Color(0xFF64748B))),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }),
                        Obx(() {
                          final shippingError = controller.shippingError.value;
                          return shippingError.isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(shippingError, style: const TextStyle(fontSize: 13, color: Colors.red)),
                                )
                              : const SizedBox.shrink();
                        }),
                      ],
                    ),
                  ),

                  // ----------Order Summary----------
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Order Summary",
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                        ),
                        const SizedBox(height: 12),
                        Obx(() {
                          final checkoutItemsList = controller.checkoutItems;
                          return Column(children: checkoutItemsList.map((cartItem) => productTile(context, cartItem)).toList());
                        }),
                      ],
                    ),
                  ),

                  // ----------Upload Prescription----------
                  const SizedBox(height: 16),
                  Obx(() {
                    if (!controller.isPrescriptionRequired.value) return const SizedBox.shrink();
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Upload Prescription",
                                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                              ),
                              GestureDetector(
                                onTap: () {
                                  if (controller.dontHavePrescription.value) {
                                    controller.dontHavePrescription.value = false;
                                  } else {
                                    controller.dontHavePrescription.value = true;
                                    controller.prescriptionImages.clear();
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(color: context.colors.primary, borderRadius: BorderRadius.circular(6)),
                                  child: Text(
                                    controller.dontHavePrescription.value ? "I have a\nPrescription" : "I don't have a\nPrescription",
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700, height: 1.1),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (!controller.dontHavePrescription.value) ...[
                            const SizedBox(height: 12),
                            Obx(() {
                              final images = controller.prescriptionImages;
                              if (images.isEmpty) {
                                return GestureDetector(
                                  onTap: () => controller.pickPrescriptionImages(),
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(vertical: 24),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: const Color(0xFFE2E8F0)),
                                    ),
                                    child: Column(
                                      children: const [
                                        Icon(Icons.upload_file_outlined, color: Color(0xFF94A3B8), size: 28),
                                        SizedBox(height: 8),
                                        Text(
                                          "Click to upload prescription",
                                          style: TextStyle(fontSize: 13, color: Color(0xFF64748B), fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }

                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 1),
                                itemCount: images.length + 1,
                                itemBuilder: (context, index) {
                                  if (index == images.length) {
                                    return GestureDetector(
                                      onTap: () => controller.pickPrescriptionImages(),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFF1F5F9),
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(color: const Color(0xFFE2E8F0), style: BorderStyle.solid),
                                        ),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.add_a_photo_outlined, color: context.colors.primary, size: 24),
                                            SizedBox(height: 4),
                                            Text(
                                              "Add More",
                                              style: TextStyle(fontSize: 10, color: context.colors.primary, fontWeight: FontWeight.w600),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }

                                  return Stack(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(color: const Color(0xFFE2E8F0)),
                                          image: DecorationImage(image: FileImage(File(images[index].path)), fit: BoxFit.cover),
                                        ),
                                      ),
                                      Positioned(
                                        top: 5,
                                        right: 5,
                                        child: GestureDetector(
                                          onTap: () => controller.removePrescriptionImage(index),
                                          child: Container(
                                            padding: const EdgeInsets.all(4),
                                            decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                                            child: const Icon(Icons.close, color: Colors.white, size: 14),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }),
                          ],
                          if (controller.dontHavePrescription.value) ...[
                            SizedBox(height: 15),
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(20)),
                                border: Border.all(color: context.colors.primary),
                                color: context.colors.primary.withValues(alpha: 0.1),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.check_circle, size: 45, color: context.colors.primary),
                                  Text(
                                    "We will call you for prescription\nassistance after placing the order.",
                                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: context.colors.primary),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }),

                  // ----------Order For----------
                  const SizedBox(height: 16),
                  Obx(() {
                    final orderFor = controller.orderFor.value;
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: context.colors.primary.withValues(alpha: 0.2)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(color: context.colors.primary, shape: BoxShape.circle),
                                child: const Icon(Icons.person, color: Colors.white, size: 16),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                "Order For",
                                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          GestureDetector(
                            onTap: () => controller.orderFor.value = "Myself",
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: orderFor == "Myself" ? context.colors.primary : const Color(0xFFE2E8F0)),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    orderFor == "Myself" ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                                    color: orderFor == "Myself" ? context.colors.primary : const Color(0xFFCBD5E1),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: const BoxDecoration(color: Color(0xFFF1F5F9), shape: BoxShape.circle),
                                    child: const Icon(Icons.person_outline, size: 18, color: Color(0xFF64748B)),
                                  ),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: const [
                                      Text(
                                        "Myself",
                                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                                      ),
                                      Text("Personal use medication", style: TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          GestureDetector(
                            onTap: () => controller.orderFor.value = "Other",
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: orderFor == "Other" ? context.colors.primary.withValues(alpha: 0.05) : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: orderFor == "Other" ? context.colors.primary : const Color(0xFFE2E8F0)),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    orderFor == "Other" ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                                    color: orderFor == "Other" ? context.colors.primary : const Color(0xFFCBD5E1),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(color: orderFor == "Other" ? context.colors.primary : const Color(0xFFF1F5F9), shape: BoxShape.circle),
                                    child: Icon(Icons.people_outline, size: 18, color: orderFor == "Other" ? Colors.white : const Color(0xFF64748B)),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: const [
                                        Text(
                                          "Other Patient",
                                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                                        ),
                                        Text("For family or friends", style: TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                                      ],
                                    ),
                                  ),
                                  if (orderFor == "Other") Icon(Icons.check_circle, color: context.colors.primary, size: 20),
                                ],
                              ),
                            ),
                          ),
                          if (orderFor == "Other") ...[
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFFE2E8F0)),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.person_add_alt_1_outlined, color: context.colors.primary, size: 18),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: TextField(
                                      controller: controller.patientNameController,
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        hintText: "Enter patient's full name",
                                        hintStyle: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
                                      ),
                                      style: const TextStyle(fontSize: 14, color: Color(0xFF1E293B)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }),

                  // ----------Coupons----------
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Obx(() {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.local_offer_outlined, color: context.colors.primary, size: 20),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  controller: controller.couponController,
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Enter coupon code",
                                    hintStyle: TextStyle(fontSize: 14, color: Color(0xFF94A3B8)),
                                  ),
                                  style: const TextStyle(fontSize: 14, color: Color(0xFF1E293B)),
                                ),
                              ),
                              GestureDetector(
                                onTap: () => (controller.appliedCouponCode.value.isEmpty && controller.appliedCouponId.value.isEmpty) ? controller.applyCouponCode() : controller.removeCoupon(),
                                child: Text(
                                  (controller.appliedCouponCode.value.isEmpty && controller.appliedCouponId.value.isEmpty) ? "Apply" : "Remove",
                                  style: TextStyle(
                                    color: (controller.appliedCouponCode.value.isEmpty && controller.appliedCouponId.value.isEmpty) ? context.colors.secondary : context.colors.error,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (controller.appliedCouponCode.value.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              "Applied Coupon Code: ${controller.appliedCouponCode.value}",
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: context.colors.primary),
                            ),
                          ],
                          if (controller.couponList.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            ...(controller.couponList.length > 3 ? controller.couponList.sublist(0, 3) : controller.couponList).asMap().entries.map((entry) {
                              final int index = entry.key;
                              final CouponData coupon = entry.value;
                              final bool isApplied = coupon.sId == controller.appliedCouponId.value;
                              return CouponComponent(index: index, coupon: coupon, applyCoupon: controller.applyCoupon, isApplied: isApplied);
                            }),
                            if (controller.couponList.length > 3)
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: GestureDetector(
                                  onTap: () => controller.viewAllCoupons(context),
                                  child: Text(
                                    "View All Coupons",
                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.colors.primary),
                                  ),
                                ),
                              ),
                          ],
                        ],
                      );
                    }),
                  ),

                  // --- Payment Method ---
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Payment Method",
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                        ),
                        const SizedBox(height: 12),
                        Obx(() {
                          final appController = Get.find<AppController>();
                          final selectedPaymentMethodIndex = controller.selectedPaymentMethod.value;
                          final paymentOptions = appController.state.appConfig.paymentMethodOptions ?? [];
                          return Column(
                            children: List.generate(paymentOptions.length, (index) => paymentOption(context, index, index == selectedPaymentMethodIndex, paymentOptions[index], controller)),
                          );
                        }),
                        Obx(() {
                          final appController = Get.find<AppController>();
                          final appState = appController.state;
                          final useWalletBalance = controller.useWalletBalance.value;
                          if ((appState.userData.wallet ?? 0) > 0) {
                            return GestureDetector(
                              onTap: () => controller.toggleWalletUsage(),
                              child: Container(
                                margin: const EdgeInsets.only(top: 10),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFFE2E8F0)),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      useWalletBalance ? Icons.check_box_rounded : Icons.check_box_outline_blank,
                                      size: 20,
                                      color: useWalletBalance ? const Color(0xFF1E293B) : const Color(0xFF94A3B8),
                                    ),
                                    const SizedBox(width: 12),
                                    const Icon(Icons.account_balance_wallet_outlined, size: 20, color: Color(0xFF64748B)),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            "Clarivance One Wallet",
                                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1E293B)),
                                          ),
                                          Text("Balance: ₹${appState.userData.wallet ?? 0}", style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        }),
                      ],
                    ),
                  ),

                  // --- Payment Summary ---
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Payment Summary",
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                        ),
                        const SizedBox(height: 12),
                        Obx(() {
                          return Column(
                            children: [
                              priceRow(context, "Subtotal", "₹${NumberUtil.truncateToDecimal(controller.subTotalAmount.value)}", isMuted: true),
                              // priceRow("Savings", "-₹${NumberUtil.truncateToDecimal(controller.productDiscountOnlyAmount.value)}", highlight: true),
                              if (controller.walletBalanceUsed.value > 0)
                                priceRow(context, "Wallet Deduction", "-₹${NumberUtil.truncateToDecimal(controller.walletBalanceUsed.value)}", highlight: true),

                              // priceRow(context, "Taxable Amount", "₹${NumberUtil.truncateToDecimal(controller.taxableAmount.value)}", isMuted: true),
                              // priceRow(context, "SGST", "₹${NumberUtil.truncateToDecimal(controller.sgstAmount.value)}", isMuted: true),
                              // priceRow(context, "CGST", "₹${NumberUtil.truncateToDecimal(controller.cgstAmount.value)}", isMuted: true),
                              // priceRow(context, "Total Tax", "₹${NumberUtil.truncateToDecimal(controller.totalTaxAmount.value)}", isMuted: true),
                              priceRow(
                                context,
                                "Delivery Fee",
                                controller.selectedAddress.value?.id == null
                                    ? "Add Address"
                                    : (controller.shippingFees.value == 0)
                                    ? "FREE"
                                    : "₹${NumberUtil.truncateToDecimal(controller.shippingFees.value)}",
                                highlight: controller.shippingFees.value == 0,
                                onValueTap: controller.selectedAddress.value?.id == null
                                    ? () => controller.scrollController.animateTo(0, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut)
                                    : null,
                              ),
                              if (controller.platformFeeAmount.value > 0) priceRow(context, "Platform Fee", "+ ₹${NumberUtil.truncateToDecimal(controller.platformFeeAmount.value)}", highlight: true),
                              if (controller.couponDiscountAmount.value > 0)
                                priceRow(context, "Coupon Discount", "-₹${NumberUtil.truncateToDecimal(controller.couponDiscountAmount.value)}", highlight: true),
                              () {
                                final paymentOptions = controller.appController.appConfig.paymentMethodOptions ?? [];
                                final selectedMethodName = paymentOptions.isNotEmpty && controller.selectedPaymentMethod.value < paymentOptions.length
                                    ? paymentOptions[controller.selectedPaymentMethod.value].paymentMethod?.toLowerCase() ?? ""
                                    : "";
                                final isCODSelected = selectedMethodName == "cod";

                                if (isCODSelected && controller.appController.appConfig.codCharge != null && controller.appController.appConfig.codCharge! > 0) {
                                  return priceRow(context, "COD Charges", "₹${NumberUtil.truncateToDecimal(controller.appController.appConfig.codCharge!)}", highlight: true);
                                }
                                return const SizedBox.shrink();
                              }.call(),
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Divider(color: Color(0xFFE2E8F0)),
                              ),
                              priceRow(context, "Order Total", "₹${NumberUtil.truncateToDecimal(controller.totalAmount.value)}", isTotal: true, highlightTotalVal: true),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            // --- Bottom Nav ---
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -2))],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Total Payable",
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF64748B)),
                      ),
                      Obx(() {
                        final totalAmountValue = controller.totalAmount.value;
                        return Text(
                          "₹${totalAmountValue.toStringAsFixed(2)}",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: context.colors.primary),
                        );
                      }),
                    ],
                  ),
                  MainButton(text: "Place Order", onPressed: controller.placeOrder, height: 48, width: 140, borderRadius: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Widgets ----------

  Widget productTile(BuildContext context, CartData cartItem) {
    // Basic heuristic for mocking 'Rx Required' visually if real tag doesn't exist.
    // In design, Vitamin D3 has Rx Required badge.
    bool isRxRequired = cartItem.productId?.descriptions?.isPrescriptionRequired ?? false;
    final inventory = cartItem.productId?.inventory;
    final stock = inventory?.stockQuantity ?? 0;
    final inStock = inventory?.inStock ?? true; // Default to true if not specified
    final isOutOfStock = !inStock || stock <= 0;
    final isLowStock = !isOutOfStock && (cartItem.quantity ?? 0) > stock;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(10)),
            child: ClipRRect(borderRadius: BorderRadius.circular(10), child: CacheNetworkImageHelper.getImage(cartItem.productId?.imagesAndMedia?.thumbnailImage ?? "", 55, 55)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  cartItem.productId?.descriptions?.title ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF1E293B)),
                ),
                const SizedBox(height: 4),
                Text("Qty: ${cartItem.quantity ?? 0}", style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                if (isOutOfStock)
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Text(
                      "Out of Stock",
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFFEF4444)),
                    ),
                  )
                else if (isLowStock)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      "Only $stock left",
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFFF59E0B)),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            children: [
              Text(
                "₹${((((cartItem.productId?.pricingAndOffers?.price ?? 0) - (cartItem.productId?.pricingAndOffers?.discount ?? 0))) * (cartItem.quantity ?? 0)).toStringAsFixed(2)}",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: context.colors.primary),
              ),
              if (isRxRequired)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.05),
                      border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      "Rx Required",
                      style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: Colors.red),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget paymentOption(BuildContext context, int index, bool isSelected, dynamic paymentMethod, CheckoutController controller) {
    final bool isDisabled = !(paymentMethod?.status ?? false);

    IconData iconData = Icons.credit_card;
    if (paymentMethod?.paymentMethod == "COD") {
      iconData = Icons.money;
    }

    return Opacity(
      opacity: isDisabled ? 0.5 : 1,
      child: GestureDetector(
        onTap: isDisabled ? null : () => controller.selectPaymentMethod(index),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isSelected ? context.colors.primary.withValues(alpha: 0.05) : Colors.white,
            border: Border.all(color: isSelected ? context.colors.primary : const Color(0xFFE2E8F0)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked, color: isSelected ? context.colors.primary : const Color(0xFFCBD5E1), size: 20),
              const SizedBox(width: 12),
              Icon(iconData, size: 20, color: const Color(0xFF64748B)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  paymentMethod?.paymentMethod == "online"
                      ? "Online Payment (UPI/Card)"
                      : paymentMethod?.paymentMethod == "cod"
                      ? "Cash on Delivery"
                      : paymentMethod?.paymentMethod ?? "",
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1E293B)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget priceRow(BuildContext context, String label, String value, {bool highlight = false, bool isTotal = false, bool isMuted = false, bool highlightTotalVal = false, VoidCallback? onValueTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500, fontSize: isTotal ? 15 : 14, color: isTotal ? const Color(0xFF1E293B) : const Color(0xFF64748B)),
          ),
          GestureDetector(
            onTap: onValueTap,
            child: Text(
              value,
              style: TextStyle(
                fontWeight: (isTotal || highlightTotalVal) ? FontWeight.w800 : FontWeight.w500,
                fontSize: (isTotal || highlightTotalVal) ? 18 : 14,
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
