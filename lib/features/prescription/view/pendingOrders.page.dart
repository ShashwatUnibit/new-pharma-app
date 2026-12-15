import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/helper/date.helper.dart';
import 'package:drHeals/core/widgets/address/bottomSheet/address_bottom_sheet.dart';
import 'package:drHeals/services/app_service.dart';
import '../../../core/utils/asset.util.dart';
import '../../../core/utils/number.util.dart';
import '../../../core/utils/theme.util.dart';
import '../controller/prescription_controller.dart';
import 'package:drHeals/features/store_section/checkout/widgets/coupon_component.dart';
import 'package:drHeals/data/models/coupon.model.dart';
import 'package:drHeals/core/widgets/custom_text_field.dart';

class PendingOrdersPage extends StatelessWidget {
  const PendingOrdersPage({super.key, required this.controller});

  final PrescriptionController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final order = controller.prescriptionOrderData.value;

      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if ((order.status == "user_rejected") && !controller.isLoading.value) {
        return Column(
          children: [
            Container(
              width: double.infinity,
              height: 111,
              padding: const EdgeInsets.all(10),
              margin: EdgeInsets.only(left: 12, right: 12, top: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(12)),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 15, offset: const Offset(0, 5))],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(color: context.colors.error.withValues(alpha: 0.2), borderRadius: BorderRadius.all(Radius.circular(15))),
                    child: Icon(Icons.description_outlined, color: context.colors.error, size: 25),
                  ),
                  SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Order for Prescription - ${order.pid ?? "N/A"}",
                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: context.colors.onSurface),
                      ),
                      SizedBox(height: 5),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: context.colors.error.withValues(alpha: 0.1), borderRadius: BorderRadius.all(Radius.circular(20))),
                        child: Text(
                          "USER_REJECTED",
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.colors.error),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Submitted on: ${DateHelper().dateFormat(date: order.createdAt ?? "", format: "dd/MM/yyyy")}",
                        style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12, color: context.colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      }

      if ((order.status == "rejected") && !controller.isLoading.value) {
        return Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              margin: EdgeInsets.only(left: 12, right: 12, top: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(12)),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 15, offset: const Offset(0, 5))],
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsetsGeometry.symmetric(horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.all(Radius.circular(15))),
                        child: Icon(Icons.description_outlined, color: Colors.red, size: 25),
                      ),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Order for Prescription - ${order.pid ?? "N/A"}",
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: context.colors.onSurface),
                          ),
                          SizedBox(height: 5),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.all(Radius.circular(20))),
                            child: Text(
                              "Rejected",
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.red),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Submitted on: ${DateHelper().dateFormat(date: order.createdAt ?? "", format: "dd/MM/yyyy")}",
                            style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12, color: context.colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFFEE2E2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.error_outline, color: Colors.red, size: 18),
                            SizedBox(width: 8),
                            Text(
                              "Rejection Reason",
                              style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500, fontSize: 14),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(order.rejectionReason!, style: const TextStyle(color: Colors.red, fontSize: 12, height: 1.4)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }

      if ((order.status == "completed") && !controller.isLoading.value) {
        return Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              margin: EdgeInsets.only(left: 12, right: 12, top: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(12)),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 15, offset: const Offset(0, 5))],
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsetsGeometry.symmetric(horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(color: context.colors.secondary.withValues(alpha: 0.2), borderRadius: BorderRadius.all(Radius.circular(15))),
                        child: Icon(Icons.description_outlined, color: context.colors.secondary, size: 25),
                      ),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Order for Prescription - ${order.pid ?? "N/A"}",
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: context.colors.onSurface),
                          ),
                          SizedBox(height: 5),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: context.colors.secondary.withValues(alpha: 0.1), borderRadius: BorderRadius.all(Radius.circular(20))),
                            child: Text(
                              "Completed",
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.colors.secondary),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Submitted on: ${DateHelper().dateFormat(date: order.createdAt ?? "", format: "dd/MM/yyyy")}",
                            style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12, color: context.colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    height: 40,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: context.colors.secondary.withValues(alpha: 0.1)),
                    child: TextButton(
                      onPressed: () => controller.onTabChanged(0),
                      style: TextButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      child: Text(
                        "Upload New Prescription",
                        style: TextStyle(color: context.colors.secondary, fontWeight: FontWeight.w700, fontSize: 15),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }

      if ((order.id == null) && !controller.isLoading.value) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(color: const Color(0xFFF8FAFC), shape: BoxShape.circle),
                  child: const Icon(Icons.description_outlined, size: 48, color: Color(0xFF94A3B8)),
                ),
                const SizedBox(height: 24),
                const Text(
                  "No pending prescriptions",
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18, color: Color(0xFF1E293B)),
                ),
                const SizedBox(height: 12),
                const Text(
                  "Your previous uploaded prescriptions got rejected, Please upload a new prescription.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 13, height: 1.5),
                ),
                const SizedBox(height: 32),
                Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: context.colors.secondary.withValues(alpha: 0.1)),
                  child: TextButton(
                    onPressed: () => controller.onTabChanged(0),
                    style: TextButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    child: Text(
                      "Upload New Prescription",
                      style: TextStyle(color: context.colors.secondary, fontWeight: FontWeight.w700, fontSize: 15),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }

      if (order.status == "approved") {
        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Delivery Address
                    _buildAddressCard(context, controller),

                    Row(
                      children: [
                        Image.asset(AssetUtil.document(), color: context.colors.secondaryFixed, width: 20, height: 20),
                        SizedBox(width: 5),
                        Text(
                          "Prescription Order",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: context.colors.secondaryFixed),
                        ),
                        Flexible(child: SizedBox(width: double.infinity)),
                        MaterialButton(
                          onPressed: () => controller.clearPrescription(controller.prescriptionOrderData.value.id ?? ""),
                          padding: EdgeInsets.zero,
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          highlightColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: context.colors.error.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: context.colors.error.withValues(alpha: 0.5), width: 1),
                            ),
                            child: Text(
                              "Remove All",
                              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: context.colors.error),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),

                    // Order Summary
                    _buildOrderSummary(context, controller),
                    const SizedBox(height: 15),

                    // Coupon Code
                    _buildCouponBar(context, controller),
                    const SizedBox(height: 15),

                    // Order For
                    _buildOrderForSection(context, controller),
                    const SizedBox(height: 15),

                    // Payment Method
                    _buildPaymentMethodSection(context, controller),
                    const SizedBox(height: 15),

                    // Payment Summary
                    _buildPaymentSummary(context, controller),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // Sticky Footer
            _buildFooter(context, controller),
          ],
        );
      } else {
        return _buildPrescriptionDetails(context, controller);
      }
    });
  }

  Widget _buildPrescriptionDetails(BuildContext context, PrescriptionController controller) {
    final order = controller.prescriptionOrderData.value;
    final address = controller.selectedAddress.value;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Order Header
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFF1F5F9)),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Prescription ID",
                          style: TextStyle(color: Color(0xFF64748B), fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 4),
                        Text(order.pid ?? "N/A", style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18)),
                      ],
                    ),
                    _buildStatusBadge(order.status ?? "pending"),
                  ],
                ),
                const Padding(padding: EdgeInsets.symmetric(vertical: 5), child: Divider()),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 16, color: Color(0xFF94A3B8)),
                    const SizedBox(width: 8),
                    Text(
                      "Submitted on: ${DateHelper.dateTimeToTimeConverter(order.createdAt ?? "")} ${DateHelper().dateFormat(date: order.createdAt ?? '', format: "dd MMM yyyy")}",
                      style: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Rejection Reason (if applicable)
          if (order.status == "rejected" && order.rejectionReason != null) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFFEE2E2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.error_outline, color: Colors.red, size: 18),
                      SizedBox(width: 8),
                      Text(
                        "Rejection Reason",
                        style: TextStyle(color: Color(0xFF991B1B), fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(order.rejectionReason!, style: const TextStyle(color: Color(0xFFB91C1C), fontSize: 13, height: 1.4)),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],

          // // Uploaded Prescriptions TODO: Commented to match the design of the web application
          // const Text("Uploaded Prescriptions", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          // const SizedBox(height: 12),
          // SizedBox(
          //   height: 120,
          //   child: ListView.separated(
          //     scrollDirection: Axis.horizontal,
          //     itemCount: order.imgUrls?.length ?? 0,
          //     separatorBuilder: (context, index) => const SizedBox(width: 12),
          //     itemBuilder: (context, index) {
          //       return Container(
          //         width: 100,
          //         decoration: BoxDecoration(
          //           borderRadius: BorderRadius.circular(12),
          //           border: Border.all(color: order.imgUrls![index].contains("pdf") ? context.colors.outline : const Color(0xFFF1F5F9)),
          //         ),
          //         child: order.imgUrls![index].contains("pdf")
          //             ? Icon(Icons.picture_as_pdf, color: context.colors.error, size: 40)
          //             : ClipRRect(
          //                 borderRadius: BorderRadius.circular(12),
          //                 child: Image.network(order.imgUrls![index], fit: BoxFit.cover),
          //               ),
          //       );
          //     },
          //   ),
          // ),
          // const SizedBox(height: 24),
          //
          // // Delivery Address (Read-only)
          // const Text("Delivery Address", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          // const SizedBox(height: 12),
          // Container(
          //   padding: const EdgeInsets.all(16),
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     borderRadius: BorderRadius.circular(16),
          //     border: Border.all(color: const Color(0xFFF1F5F9)),
          //   ),
          //   child: Row(
          //     crossAxisAlignment: CrossAxisAlignment.start,
          //     children: [
          //       const Icon(Icons.location_on_outlined, color: Color(0xFF94A3B8), size: 20),
          //       const SizedBox(width: 12),
          //       Expanded(
          //         child: Column(
          //           crossAxisAlignment: CrossAxisAlignment.start,
          //           children: [
          //             Text(address.addressCategory ?? "Home", style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          //             const SizedBox(height: 4),
          //             Text(
          //               "${address.completeAddress ?? ''}, ${address.city ?? ''}, ${address.state ?? ''} - ${address.pinCode ?? ''}",
          //               style: const TextStyle(color: Color(0xFF64748B), fontSize: 12, height: 1.4),
          //             ),
          //             const SizedBox(height: 4),
          //             Text("Phone: ${address.mobile ?? ''}", style: const TextStyle(color: Color(0xFF64748B), fontSize: 12)),
          //           ],
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          const SizedBox(height: 40),
          Center(
            child: Text(
              order.status == "pending"
                  ? "We are currently reviewing your prescription. You will be notified once it's approved."
                  : order.status == "rejected"
                  ? "This prescription was rejected. Please upload a valid one if needed."
                  : "Prescription order details",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;
    String label = status.toUpperCase();

    switch (status.toLowerCase()) {
      case "approved":
        bgColor = const Color(0xFFDCFCE7);
        textColor = const Color(0xFF166534);
        break;
      case "pending":
        bgColor = const Color(0xFFFEF9C3);
        textColor = const Color(0xFF854D0E);
        break;
      case "rejected":
        bgColor = const Color(0xFFFEE2E2);
        textColor = const Color(0xFF991B1B);
        break;
      default:
        bgColor = const Color(0xFFF1F5F9);
        textColor = const Color(0xFF475569);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(100)),
      child: Text(
        label,
        style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 11),
      ),
    );
  }

  Widget _buildAddressCard(BuildContext context, PrescriptionController controller) {
    return Obx(() {
      return Container(
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFF1F5F9)),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Delivery Address", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                TextButton(
                  onPressed: () async {
                    await showAddressBottomSheet(context, selectedId: controller.selectedAddress.value.id ?? '');
                  },
                  style: ButtonStyle(
                    padding: WidgetStatePropertyAll(EdgeInsets.zero),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                    minimumSize: WidgetStatePropertyAll(Size(0, 0)),
                  ),
                  child: Text(
                    "Change",
                    style: TextStyle(color: context.colors.secondary, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Obx(() {
              final address = controller.selectedAddress.value;
              if (address.id == null) {
                return const Text("No address selected");
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.location_on_outlined, color: Color(0xFF94A3B8), size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(address.addressCategory ?? "Home", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(height: 4),
                        Text(
                          "${address.completeAddress ?? ''}, ${address.city ?? ''}, ${address.state ?? ''} - ${address.pinCode ?? ''}",
                          style: const TextStyle(color: Color(0xFF64748B), fontSize: 12, height: 1.4),
                        ),
                        const SizedBox(height: 4),
                        Text("Phone: ${address.mobile ?? ''}", style: const TextStyle(color: Color(0xFF64748B), fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      );
    });
  }

  Widget _buildOrderSummary(BuildContext context, PrescriptionController controller) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Order Summary",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: context.colors.secondary),
              ),
            ],
          ),
          Obx(
            () => ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.cartItems.length,
              separatorBuilder: (context, index) => const Divider(height: 30),
              itemBuilder: (context, index) {
                final item = controller.cartItems[index];
                final product = item.productId;
                final sellingPrice = (product?.pricingAndOffers?.sellingPrice ?? 0) * (item.quantity ?? 0);

                return Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(12)),
                      child: ClipRRect(borderRadius: BorderRadius.circular(12), child: CacheNetworkImageHelper.getImage(product?.imagesAndMedia?.thumbnailImage ?? "", 60, 60)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product?.descriptions?.title ?? product?.descriptions?.name ?? "Product",
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  _buildQtyBtn(
                                    Icons.remove,
                                    () => controller.decreaseQuantity(index, item.id ?? item.sId ?? ""),
                                    isEnabled: controller.decreaseQtyStatus(product?.inventory?.minOrderQuantity, product?.inventory?.stockQuantity, item.quantity ?? 0),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: Text(
                                      "${item.quantity}",
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1E293B)),
                                    ),
                                  ),
                                  _buildQtyBtn(
                                    Icons.add,
                                    () => controller.increaseQuantity(index, item.id ?? item.sId ?? ""),
                                    isEnabled: controller.increaseQtyStatus(product?.inventory?.maxOrderQuantity, product?.inventory?.stockQuantity, item.quantity ?? 0),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    "items",
                                    style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12, color: Color(0xFF94A3B8)),
                                  ),
                                ],
                              ),
                              Text(
                                "₹${NumberUtil.truncateToDecimal(sellingPrice)}",
                                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: context.colors.secondary),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onTap, {bool isEnabled = true}) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: isEnabled ? const Color(0xFFE2E8F0) : const Color(0xFFF1F5F9)),
          color: isEnabled ? Colors.white : const Color(0xFFF8FAFC),
        ),
        child: Icon(icon, size: 14, color: isEnabled ? const Color(0xFF64748B) : const Color(0xFFCBD5E1)),
      ),
    );
  }

  Widget _buildCouponBar(BuildContext context, PrescriptionController controller) {
    return Container(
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
                Icon(Icons.local_offer_outlined, color: context.colors.secondary, size: 20),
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
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: context.colors.secondary),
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
    );
  }

  Widget _buildOrderForSection(BuildContext context, PrescriptionController controller) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: context.colors.secondaryFixed, shape: BoxShape.circle),
                child: const Icon(Icons.person, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 10),
              const Text("Order For", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 20),
          Obx(
            () => Column(
              children: [
                _buildSelectionCard(
                  context,
                  title: "Myself",
                  sub: "Personal use medication",
                  icon: Icons.person_outline,
                  isSelected: controller.rxOrderFor.value == "myself",
                  onTap: () => controller.rxOrderFor.value = "myself",
                ),
                const SizedBox(height: 12),
                _buildSelectionCard(
                  context,
                  title: "Other Patient",
                  sub: "For family or friends",
                  icon: Icons.people_outline,
                  isSelected: controller.rxOrderFor.value == "other",
                  onTap: () => controller.rxOrderFor.value = "other",
                  showCheck: true,
                ),
                if (controller.rxOrderFor.value == "other") ...[
                  const SizedBox(height: 12),
                  CustomTextField(
                    controller: controller.patientNameController,
                    hintText: "Enter patient's full name",
                    prefixIcon: Icons.person_add_alt_1_outlined,
                    fillColor: const Color(0xFFFAF5FF),
                    borderRadius: 12,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodSection(BuildContext context, PrescriptionController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Payment Method", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
        const SizedBox(height: 16),
        Obx(() {
          final appService = Get.find<AppController>();
          final paymentOptions = appService.appConfig.paymentMethodOptions ?? [];
          return Column(
            children: [
              ...List.generate(paymentOptions.length, (index) {
                final option = paymentOptions[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _buildSelectionCard(
                    context,
                    title: option.paymentMethod == "online"
                        ? "Online Payment (UPI/Card)"
                        : option.paymentMethod == "cod"
                        ? "Cash on Delivery"
                        : option.paymentMethod ?? "",
                    icon: option.paymentMethod == "cod" ? Icons.money_outlined : Icons.payment_outlined,
                    isSelected: controller.selectedPaymentMethod.value == index,
                    onTap: () => controller.selectPaymentMethod(index),
                    isRadio: true,
                  ),
                );
              }),
              if ((appService.state.userData.wallet ?? 0) > 0) ...[
                _buildSelectionCard(
                  context,
                  title: "Wallet",
                  sub: "Balance: ₹${appService.state.userData.wallet}",
                  icon: Icons.wallet_outlined,
                  isSelected: controller.useWalletBalance.value,
                  onTap: () => controller.toggleWalletUsage(),
                  isCheckbox: true,
                ),
              ],
            ],
          );
        }),
      ],
    );
  }

  Widget _buildSelectionCard(
    BuildContext context, {
    required String title,
    String? sub,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    bool showCheck = false,
    bool isRadio = false,
    bool isCheckbox = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? context.colors.secondaryFixed : const Color(0xFFF1F5F9)),
        ),
        child: Row(
          children: [
            if (isRadio)
              Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_off, color: isSelected ? context.colors.secondary : const Color(0xFFCBD5E1), size: 18)
            else if (isCheckbox)
              Icon(isSelected ? Icons.check_box : Icons.check_box_outline_blank, color: isSelected ? const Color(0xFF64748B) : const Color(0xFFCBD5E1), size: 18)
            else
              const SizedBox.shrink(),

            if (isRadio || isCheckbox) const SizedBox(width: 12),

            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: isSelected ? context.colors.secondaryFixed : const Color(0xFFF1F5F9), shape: BoxShape.circle),
              child: Icon(icon, color: isSelected ? Colors.white : const Color(0xFF94A3B8), size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  if (sub != null) Text(sub, style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8))),
                ],
              ),
            ),
            if (showCheck && isSelected) Icon(Icons.check_circle, color: context.colors.secondary, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSummary(BuildContext context, PrescriptionController controller) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Payment Summary", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
          const SizedBox(height: 20),
          Obx(
            () => Column(
              children: [
                _buildSummaryRow(context, "Subtotal", "₹${NumberUtil.truncateToDecimal(controller.subTotalAmount.value)}", isMuted: true),
                // _buildSummaryRow(context, "Savings", "-₹${NumberUtil.truncateToDecimal(controller.productDiscountOnlyAmount.value)}", highlight: true),
                // _buildSummaryRow(context, "Taxable Amount", "₹${NumberUtil.truncateToDecimal(controller.taxableAmount.value)}", isMuted: true),
                // _buildSummaryRow(context, "SGST", "₹${NumberUtil.truncateToDecimal(controller.sgstAmount.value)}", isMuted: true),
                // _buildSummaryRow(context, "CGST", "₹${NumberUtil.truncateToDecimal(controller.cgstAmount.value)}", isMuted: true),
                // _buildSummaryRow(context, "Total Tax", "₹${NumberUtil.truncateToDecimal(controller.totalTaxAmount.value)}", isMuted: true),
                () {
                  final paymentOptions = controller.appController.appConfig.paymentMethodOptions ?? [];
                  final selectedMethodName = paymentOptions.isNotEmpty && controller.selectedPaymentMethod.value < paymentOptions.length
                      ? paymentOptions[controller.selectedPaymentMethod.value].paymentMethod?.toLowerCase() ?? ""
                      : "";
                  final isCODSelected = selectedMethodName == "cod";

                  if (isCODSelected && controller.appController.appConfig.codCharge != null && controller.appController.appConfig.codCharge! > 0) {
                    return _buildSummaryRow(context, "COD Charges", "₹${NumberUtil.truncateToDecimal(controller.appController.appConfig.codCharge!)}", isMuted: true);
                  }
                  return const SizedBox.shrink();
                }.call(),
                _buildSummaryRow(
                  context,
                  "Delivery Fee",
                  (controller.shippingFees.value == 0) ? "FREE" : "₹${NumberUtil.truncateToDecimal(controller.shippingFees.value)}",
                  highlight: controller.shippingFees.value == 0,
                ),
                if (controller.platformFeeAmount.value > 0) _buildSummaryRow(context, "Platform Fee", "+₹${NumberUtil.truncateToDecimal(controller.platformFeeAmount.value)}", highlight: true),
                if (controller.couponDiscountAmount.value > 0)
                  _buildSummaryRow(context, "Coupon Discount", "-₹${NumberUtil.truncateToDecimal(controller.couponDiscountAmount.value)}", highlight: true),
                if (controller.totalCost.value > 0) _buildSummaryRow(context, "Total Amount", "₹${NumberUtil.truncateToDecimal(controller.totalCost.value)}", highlight: true),
                if (controller.walletBalanceUsed.value > 0) _buildSummaryRow(context, "Wallet Balance Used", "-₹${NumberUtil.truncateToDecimal(controller.walletBalanceUsed.value)}", highlight: true),
                const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Divider()),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Order Total", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                    _buildGradientText(context, "₹${NumberUtil.truncateToDecimal(controller.totalAmount.value)}"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(BuildContext context, String label, String value, {bool highlight = false, bool isMuted = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14, color: isMuted ? const Color(0xFF64748B) : const Color(0xFF1E293B)),
          ),
          Text(
            value,
            style: TextStyle(fontWeight: FontWeight.bold, color: highlight ? context.colors.primary : const Color(0xFF1E293B), fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientText(BuildContext context, String text) {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(colors: [context.colors.secondary, context.colors.secondaryFixed]).createShader(bounds),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 18),
      ),
    );
  }

  Widget _buildFooter(BuildContext context, PrescriptionController controller) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -5))],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Total Payable",
                style: TextStyle(color: Color(0xFF94A3B8), fontSize: 11, fontWeight: FontWeight.w600),
              ),
              Obx(
                () => Text(
                  "₹${NumberUtil.truncateToDecimal(controller.totalAmount.value)}",
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18, color: Color(0xFF1E293B)),
                ),
              ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(colors: [context.colors.secondary, context.colors.secondaryFixed]),
              ),
              child: ElevatedButton(
                onPressed: () => controller.placeOrder(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text(
                  "Place Order",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
