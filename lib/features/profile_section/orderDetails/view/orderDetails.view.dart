import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/routes/app_router_name.dart';

import '../../../../core/helper/date.helper.dart';
import '../../../../core/helper/snackbar_helper.dart';
import '../../../../core/helper/url.helper.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/utils/number.util.dart';
import '../../../../core/widgets/address/card/addressCard.component.dart';
import '../../../../core/widgets/app_bar_widget.dart';
import '../../../../core/widgets/mainButton/mainButton.component.dart';
import '../../../../data/models/orderDetails.model.dart';
import '../components/ordered_product_card.dart';
import '../controller/orderDetails.controller.dart';

class OrderDetailsView extends StatelessWidget {
  OrderDetailsView({super.key, required this.orderId});

  final OrderDetailsController controller = OrderDetailsController();
  final String orderId;

  void _showReasonDialog(BuildContext context, {required String title, required String placeholder, required Function(String) onConfirm}) {
    final colors = context.theme.colorScheme;
    final textController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          backgroundColor: colors.surface,
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: colors.onSurface),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: textController,
                  maxLines: 3,
                  style: TextStyle(color: colors.onSurface),
                  decoration: InputDecoration(
                    hintText: placeholder,
                    hintStyle: TextStyle(color: colors.onSurfaceVariant.withValues(alpha: 0.6)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: colors.outline),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: colors.outline.withValues(alpha: 0.5)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: colors.primary),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          side: BorderSide(color: colors.outline),
                        ),
                        child: Text(
                          "Cancel",
                          style: TextStyle(color: colors.onSurfaceVariant, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final reason = textController.text.trim();
                          if (reason.isEmpty) {
                            SnackBarHelper.error(title.toLowerCase().contains("cancel") ? "Please enter reason for cancellation" : "Please enter reason for return");
                            return;
                          }
                          Navigator.of(context).pop();
                          onConfirm(reason);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                        child: const Text(
                          "Confirm",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorScheme;
    controller.init(orderId);
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: colors.surface,
        appBar: AppBarComponent().buildAppBar(title: "Order Details"),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          } else {
            OrderDetailsData orderData = controller.orderDetailsData;
            return ListView(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              children: [
                _buildStatusStepper(context, orderData.orderStatus, orderData.shipmentDetails?.trackUrl, orderData),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      width: 3,
                      height: 18,
                      decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(2)),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.shopping_bag, size: 16, color: colors.primary),
                    const SizedBox(width: 5),
                    Text(
                      "Products",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: colors.onSurface),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Obx(
                  () => ListView.separated(
                    shrinkWrap: true,
                    primary: false,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: controller.productList.length,
                    separatorBuilder: (context, index) => Divider(color: colors.outline.withValues(alpha: 0.5), height: 10),
                    itemBuilder: (context, index) {
                      Products product = controller.productList[index];
                      return OrderedProductCard(
                        product: product,
                        semanticLabel: "ordered_product_card_${index + 1}",
                        isDelivered: orderData.orderStatus == "Delivered",
                        onWriteReview: () => controller.addReview(productId: product.productId?.id ?? ''),
                        onProductTap: controller.navigateToProductDetails,
                      );
                    },
                  ),
                ),
                SizedBox(height: 22),
                Row(
                  children: [
                    Container(
                      width: 3,
                      height: 18,
                      decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(2)),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.receipt_long_outlined, size: 16, color: colors.primary),
                    const SizedBox(width: 5),
                    Text(
                      "Order Details",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: colors.onSurface),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: colors.outline.withValues(alpha: 0.75)),
                    color: colors.primaryContainer.withValues(alpha: 0.75),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      detailsRow(colors, Icons.receipt, "Order For", orderData.orderFor == "myself" ? orderData.patientName ?? "Myself" : orderData.patientName ?? "Other Patient"),
                      const SizedBox(height: 6),
                      detailsRow(colors, Icons.receipt, "Order ID", orderData.OID ?? ''),
                      const SizedBox(height: 6),
                      detailsRow(colors, Icons.calendar_month, "Order Date", DateHelper().dateFormatNull(date: orderData.createdAt ?? '', format: "dd MMMM yyyy, hh:mm a")),
                      const SizedBox(height: 6),
                      detailsRow(colors, Icons.info_outline_rounded, "Order Status", orderData.orderStatus ?? ''),
                      // const SizedBox(height: 6),
                      // detailsRow(colors, Icons.payment_outlined, "Payment Status", orderData.paymentStatus ?? ''), Argha suggested
                    ],
                  ),
                ),

                if (orderData.paymentStatus == "Pending" && orderData.paymentMethod?.toUpperCase() != "COD") ...[
                  SizedBox(height: 10),
                  Divider(color: colors.outline, height: 1),
                  SizedBox(height: 10),
                  Semantics(
                    label: "payment_pending_note",
                    excludeSemantics: true,
                    child: Text(
                      "Note: Your payment is still pending. Please complete the payment to process your order.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: colors.surfaceTint),
                    ),
                  ),
                  SizedBox(height: 10),
                  Divider(color: colors.outline, height: 1),
                ],

                if (orderData.address != null) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        width: 3,
                        height: 18,
                        decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(2)),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.location_on_outlined, size: 16, color: colors.primary),
                      const SizedBox(width: 5),
                      Text(
                        "Delivery Details",
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: colors.onSurface),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  AddressCard(addressData: controller.orderDetailsData.address!, showButtons: false, isSelected: false),
                ],

                if (orderData.paymentSummary != null) ...[
                  const SizedBox(height: 16),
                  // ── Section header ──────────────────────────────────
                  Row(
                    children: [
                      Container(
                        width: 3,
                        height: 18,
                        decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(2)),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.currency_rupee_rounded, size: 16, color: colors.primary),
                      const SizedBox(width: 5),
                      Text(
                        "Price Details",
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: colors.onSurface),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // ── Price rows card ──────────────────────────────────
                  Obx(() {
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colors.outline.withValues(alpha: 0.5)),
                        color: colors.primaryContainer.withValues(alpha: 0.5),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                            child: priceRow(context, "Subtotal", "₹${NumberUtil.truncateToDecimal(controller.subTotalAmount.value)}", isMuted: true),
                          ),
                          // if (controller.productDiscountOnlyAmount.value > 0)
                          //   Padding(
                          //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                          //     child: priceRow(context, "Savings", "-₹${NumberUtil.truncateToDecimal(controller.productDiscountOnlyAmount.value)}", highlight: true),
                          //   ),
                          // Padding(
                          //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                          //   child: priceRow(context, "Taxable Amount", "₹${NumberUtil.truncateToDecimal(controller.taxableAmount.value)}", isMuted: true),
                          // ),
                          // Padding(
                          //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                          //   child: priceRow(context, "SGST", "₹${NumberUtil.truncateToDecimal(controller.sgstAmount.value)}", isMuted: true),
                          // ),
                          // Padding(
                          //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                          //   child: priceRow(context, "CGST", "₹${NumberUtil.truncateToDecimal(controller.cgstAmount.value)}", isMuted: true),
                          // ),
                          // Padding(
                          //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                          //   child: priceRow(context, "Total Tax", "₹${NumberUtil.truncateToDecimal(controller.totalTaxAmount.value)}", isMuted: true),
                          // ),
                          if (controller.shippingFees.value > 0)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                              child: priceRow(
                                context,
                                "Delivery Fee",
                                (controller.shippingFees.value == 0) ? "FREE" : "₹${NumberUtil.truncateToDecimal(controller.shippingFees.value)}",
                                highlight: true,
                                isFreeDelivery: controller.shippingFees.value == 0,
                              ),
                            ),
                          if (controller.orderDetailsData.paymentSummary?.paymentMethod == "cod")
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                              child: priceRow(context, "COD Charges", "+₹${NumberUtil.truncateToDecimal(controller.orderDetailsData.paymentSummary?.codCharge ?? 0)}"),
                            ),
                          if (controller.platformFeeAmount.value > 0)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                              child: priceRow(context, "Platform Fee", "+₹${NumberUtil.truncateToDecimal(controller.platformFeeAmount.value)}"),
                            ),
                          if (controller.couponDiscountAmount.value > 0)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                              child: priceRow(context, "Coupon Discount", "-₹${NumberUtil.truncateToDecimal(controller.couponDiscountAmount.value)}", highlight: true),
                            ),
                          if (controller.walletBalanceUsed.value > 0)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                              child: priceRow(context, "Wallet Deduction", "-₹${NumberUtil.truncateToDecimal(controller.walletBalanceUsed.value)}", highlight: true),
                            ),
                          // ── Total row with tinted background ────────────
                          Container(
                            margin: const EdgeInsets.only(top: 4),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(11), bottomRight: Radius.circular(11)),
                              color: colors.primary.withValues(alpha: 0.07),
                              border: Border(top: BorderSide(color: colors.primary.withValues(alpha: 0.15))),
                            ),
                            child: priceRow(context, "Total Payable Amount", "₹${NumberUtil.truncateToDecimal(controller.totalAmount.value)}", isTotal: true),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 10),
                  // ── Payment method card ──────────────────────────────
                  Semantics(
                    label: "payment_method_info_card",
                    container: true,
                    explicitChildNodes: true,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colors.outline.withValues(alpha: 0.5)),
                        color: colors.primaryContainer.withValues(alpha: 0.5),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.credit_card_outlined, size: 15, color: colors.onSurfaceVariant),
                              const SizedBox(width: 6),
                              Semantics(
                                label: "payment_method_header",
                                excludeSemantics: true,
                                child: Text(
                                  "Payment Method",
                                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13, color: colors.onSurfaceVariant),
                                ),
                              ),
                              const Spacer(),
                              Semantics(
                                label: "selected_payment_method",
                                value: orderData.paymentMethod?.toUpperCase(),
                                excludeSemantics: true,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), color: colors.secondary.withValues(alpha: 0.1)),
                                  child: Text(
                                    "${orderData.paymentMethod?.toUpperCase()}",
                                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: colors.secondary),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Divider(height: 14, thickness: 1, color: colors.outline.withValues(alpha: 0.5)),
                          if ((orderData.paymentSummary?.walletPayment ?? 0) > 0) ...[
                            priceRow(context, "Wallet Payment", "₹${NumberUtil.truncateToDecimal(orderData.paymentSummary?.walletPayment ?? 0)}"),
                          ],
                          if ((orderData.paymentSummary?.paymentGatewayAmount ?? 0) > 0) ...[
                            priceRow(
                              context,
                              orderData.paymentMethod?.toUpperCase() == "COD" ? "Cash on Delivery" : "Online Payment",
                              "₹${NumberUtil.truncateToDecimal(orderData.paymentSummary?.paymentGatewayAmount ?? 0)}",
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],

                // if (["Pending", "Processing", "Shipped", "In Transit", "Out for Delivery"].contains(orderData.orderStatus ?? "") && (orderData.isAvailableForCancellation ?? false)) ...[
                if (["Pending", "Processing", "Shipped", "In Transit", "Out for Delivery"].contains(orderData.orderStatus ?? "") &&
                    orderData.paymentStatus != "Failed") ...[
                  SizedBox(height: 20),
                  MainButtonComponent(
                    text: "Cancel Order${orderData.cancelStatus != null ? " ${orderData.cancelStatus}" : ''}",
                    onPressed: orderData.cancelStatus != null
                        ? () {}
                        : () => _showReasonDialog(context, title: "Cancel Order", placeholder: "Enter reason for cancellation...", onConfirm: (reason) => controller.cancelOrder(reason)),
                    borderColor: orderData.cancelStatus != null ? colors.outline : colors.primary,
                    backgroundColor: orderData.cancelStatus != null ? colors.outlineVariant : Colors.transparent,
                    textColor: orderData.cancelStatus != null ? colors.onInverseSurface : colors.primary,
                  ),
                ],

                // if (orderData.orderStatus == "Delivered" && (orderData.isAvailableForReturn ?? false)) ...[
                if (orderData.orderStatus == "Delivered") ...[
                  SizedBox(height: 20),
                  Semantics(
                    label: "return_order_button",
                    button: true,
                    enabled: orderData.returnStatus == null,
                    excludeSemantics: true,
                    child: MainButtonComponent(
                      text: "Return Request${orderData.returnStatus != null ? " ${orderData.returnStatus}" : ''}",
                      onPressed: orderData.returnStatus != null
                          ? () {}
                          : () => _showReasonDialog(context, title: "Return Order", placeholder: "Enter reason for return...", onConfirm: (reason) => controller.returnOrder(reason)),
                      borderColor: orderData.returnStatus != null ? colors.outline : colors.primary,
                      backgroundColor: orderData.returnStatus != null ? colors.outlineVariant : Colors.transparent,
                      textColor: orderData.returnStatus != null ? colors.onInverseSurface : colors.primary,
                    ),
                  ),
                ],
                if (orderData.orderStatus == "Delivered") ...[
                  const SizedBox(height: 20),
                  MainButtonComponent(
                    text: "Invoice",
                    onPressed: controller.downloadInvoice,
                    borderColor: colors.primary,
                    backgroundColor: Colors.transparent,
                    textColor: colors.primary,
                    preIcon: Icons.file_download_outlined,
                  ),
                ],
                if (orderData.orderStatus == "Delivered") ...[
                  const SizedBox(height: 20),
                  MainButtonComponent(
                    text: "Reorder",
                    onPressed: controller.onReorderClick,
                    borderColor: colors.primary,
                    backgroundColor: colors.primary,
                    textColor: colors.onPrimary,
                    preIcon: Icons.sync,
                  ),
                ],
                const SizedBox(height: 30),
                // Need Help? Contact Support
                Semantics(
                  label: "need_help_contact_support",
                  button: true,
                  excludeSemantics: true,
                  child: GestureDetector(
                    onTap: () => appRouter.pushNamed(AppRoutes.helpAndSupport),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colors.outline),
                        color: colors.primaryContainer,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: colors.primary.withValues(alpha: 0.1)),
                            child: Icon(Icons.headset_mic_outlined, size: 20, color: colors.primary),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Need Help?",
                                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: colors.onSurface),
                                ),
                                const SizedBox(height: 1),
                                Text(
                                  "Contact our support team for assistance.",
                                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: colors.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios_rounded, size: 13, color: colors.onSurfaceVariant.withValues(alpha: 0.5)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            );
          }
        }),
      ),
    );
  }

  Widget _buildStatusStepper(BuildContext context, String? status, String? trackUrl, OrderDetailsData orderData) {
    final colors = context.theme.colorScheme;
    final isCancelled = status == 'Cancelled';
    final isReturned = status == 'Returned';
    final isPending = status == 'Pending';
    final isTerminal = isCancelled || isReturned || isPending;

    const statusOrder = ['Pending', 'Processing', 'Shipped', 'In Transit', 'Out for Delivery', 'Delivered'];
    final steps = [
      {'label': 'Order Placed', 'icon': Icons.access_time_rounded},
      {'label': 'Processing', 'icon': Icons.inventory_2_outlined},
      {'label': 'Shipped', 'icon': Icons.local_shipping_outlined},
      {'label': 'In Transit', 'icon': Icons.directions_bus_outlined},
      {'label': 'Out for Delivery', 'icon': Icons.delivery_dining_outlined},
      {'label': 'Delivered', 'icon': Icons.check_outlined},
    ];
    final currentIndex = isTerminal ? -1 : statusOrder.indexOf(status ?? '');

    final terminalColor = orderData.cancelStatus == "Rejected" || orderData.returnStatus == "Rejected" || orderData.cancelStatus == "Approved" || orderData.returnStatus == "Approved"
        ? colors.error
        : isCancelled
        ? colors.error
        : const Color(0xFFF59E0B);
    final terminalIcon = isCancelled
        ? Icons.cancel_outlined
        : isReturned
        ? Icons.assignment_return_outlined
        : Icons.access_time_rounded;
    final terminalLabel = status;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isTerminal ? terminalColor.withValues(alpha: 0.3) : colors.outline.withValues(alpha: 0.5)),
        boxShadow: [BoxShadow(color: colors.shadow.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: isTerminal
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: terminalColor.withValues(alpha: 0.12),
                    border: Border.all(color: terminalColor.withValues(alpha: 0.4), width: 1.5),
                    boxShadow: [BoxShadow(color: terminalColor.withValues(alpha: 0.25), blurRadius: 8, spreadRadius: 1)],
                  ),
                  child: Icon(terminalIcon, size: 20, color: terminalColor),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      orderData.cancelStatus == "Rejected"
                          ? Text(
                              'Cancellation Rejected',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: terminalColor),
                            )
                          : orderData.returnStatus == "Rejected"
                          ? Text(
                              'Return Rejected',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: terminalColor),
                            )
                          : orderData.returnStatus == "Approved"
                          ? Text(
                              'Return Approved',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: terminalColor),
                            )
                          : Text(
                              'Order $terminalLabel',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: terminalColor),
                            ),
                      const SizedBox(height: 2),
                      Text(
                        orderData.cancelStatus == "Approved"
                            ? 'Your order has been cancelled.'
                            : orderData.cancelStatus == "Rejected"
                            ? "Your cancellation request has been rejected."
                            : orderData.returnStatus == "Approved"
                            ? 'Your return request is accepted.'
                            : orderData.cancelStatus == "Rejected"
                            ? "Your return request has been rejected."
                            : 'Your order is pending.',
                        maxLines: 2,
                        style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            )
          : Column(
              children: [
                ...List.generate(steps.length, (i) {
                  final isActive = i <= currentIndex;
                  final isCurrent = i == currentIndex;
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left: icon + connector line
                        Column(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isActive ? colors.surfaceBright : colors.outline,
                                boxShadow: isCurrent ? [BoxShadow(color: colors.primary.withValues(alpha: 0.5), blurRadius: 3, spreadRadius: 2)] : null,
                                border: Border.all(color: isActive ? colors.primary.withValues(alpha: 0.5) : colors.outline),
                              ),
                              child: Icon(steps[i]['icon'] as IconData, size: 16, color: isActive ? colors.primary : colors.onPrimary),
                            ),
                            if (i < steps.length - 1)
                              Expanded(
                                child: Container(
                                  width: 2,
                                  height: 15,
                                  margin: const EdgeInsets.symmetric(vertical: 1),
                                  decoration: BoxDecoration(color: i < currentIndex ? colors.primary : colors.outline, borderRadius: BorderRadius.circular(2)),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(width: 14),
                        // Right: label
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(top: 7, bottom: i < steps.length - 1 ? 20 : 0),
                            child: Text(
                              steps[i]['label'] as String,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                                color: isActive ? colors.primary : colors.onSurfaceVariant.withValues(alpha: 0.45),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                if (trackUrl != null && trackUrl.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Semantics(
                    label: "track_shipment_button",
                    button: true,
                    excludeSemantics: true,
                    child: GestureDetector(
                      onTap: () => URLHelper().launch(trackUrl),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: colors.primary.withValues(alpha: 0.4)),
                          color: colors.primary.withValues(alpha: 0.07),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.local_shipping_outlined, size: 13, color: colors.primary),
                            const SizedBox(width: 5),
                            Text(
                              'Track Shipment',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: colors.primary),
                            ),
                            const SizedBox(width: 3),
                            Icon(Icons.arrow_forward_ios_rounded, size: 10, color: colors.primary.withValues(alpha: 0.7)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
    );
  }

  Row detailsRow(ColorScheme colors, IconData icon, String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: colors.onSurfaceVariant),
        const SizedBox(width: 6),
        Text(
          "$label: ",
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: colors.onSurfaceVariant),
        ),
        Flexible(
          child: Text(
            value,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: colors.onSurface),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget priceRow(BuildContext context, String label, String value, {bool highlight = false, bool isTotal = false, bool isFreeDelivery = false, bool isMuted = false}) {
    return Semantics(
      label: "price_summary_row",
      container: true,
      explicitChildNodes: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          children: [
            Semantics(
              label: "price_label",
              value: label,
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
                  fontSize: 13,
                  color: highlight
                      ? context.theme.colorScheme.secondary
                      : isMuted
                      ? context.theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.6)
                      : context.theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            Spacer(),
            Semantics(
              label: "price_value",
              value: isFreeDelivery ? "FREE" : value,
              child: Text(
                value,
                style: TextStyle(
                  fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
                  fontSize: 13,
                  color: isTotal
                      ? context.theme.colorScheme.onSurface
                      : highlight
                      ? context.theme.colorScheme.secondary
                      : isMuted
                      ? context.theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.6)
                      : context.theme.colorScheme.onSurfaceVariant,
                  decoration: isFreeDelivery ? TextDecoration.lineThrough : TextDecoration.none,
                ),
              ),
            ),
            if (isFreeDelivery) ...[
              const SizedBox(width: 6),
              Semantics(
                label: "free_delivery_badge",
                child: Text(
                  "FREE",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: context.theme.colorScheme.secondary),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
