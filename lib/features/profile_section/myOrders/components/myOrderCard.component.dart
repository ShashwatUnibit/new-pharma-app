import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/helper/cacheNetworkImage.helper.dart';
import '../../../../core/helper/date.helper.dart';
import '../../../../data/models/order.model.dart';

class MyOrderCard extends StatelessWidget {
  const MyOrderCard({super.key, required this.onOrderClick, required this.order});

  final Function onOrderClick;
  final OrderData order;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorScheme;
    final orderDate = DateHelper().dateFormat(date: order.createdAt ?? '', format: 'dd MMM yyyy hh:mm a');
    final firstDetail = (order.productDetails != null && order.productDetails!.isNotEmpty) ? order.productDetails!.first : null;

    return MaterialButton(
      onPressed: () => onOrderClick(order.sId ?? ''),
      minWidth: 0,
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: colors.surface,
          border: Border.all(color: colors.outline),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Order Header ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(orderDate, style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant)),
                order.returnOrderStatus != null && order.returnOrderStatus == "Approved"
                    ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: Colors.green.withValues(alpha: .1), borderRadius: BorderRadius.circular(8)),
                        child: Text(
                          "Return Approved",
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.green),
                        ),
                      )
                    : order.returnOrderStatus != null && order.returnOrderStatus == "Rejected"
                    ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: Colors.red.withValues(alpha: .1), borderRadius: BorderRadius.circular(8)),
                        child: Text(
                          "Return Rejected",
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.red),
                        ),
                      )
                    : order.cancelOrderStatus != null && order.cancelOrderStatus == "Rejected"
                    ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: Colors.red.withValues(alpha: .1), borderRadius: BorderRadius.circular(8)),
                        child: Text(
                          "Cancellation Rejected",
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.red),
                        ),
                      )
                    : order.cancelOrderStatus != null && order.cancelOrderStatus == "Approved"
                    ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: getStatusColor(order.orderStatus ?? "", context).withValues(alpha: .1), borderRadius: BorderRadius.circular(8)),
                        child: Text(
                          "Cancelled",
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: getStatusColor(order.orderStatus ?? "", context)),
                        ),
                      )
                    : Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: getStatusColor(order.orderStatus ?? "", context).withValues(alpha: .1), borderRadius: BorderRadius.circular(8)),
                        child: Text(
                          order.orderStatus ?? "",
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: getStatusColor(order.orderStatus ?? "", context)),
                        ),
                      ),
              ],
            ),
            const SizedBox(height: 6),

            // --- Product Info ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Builder(
                  builder: (context) {
                    final productsCount = order.products?.length ?? 0;
                    final detailsCount = order.productDetails?.length ?? 0;

                    if (productsCount == 0) {
                      return const SizedBox.shrink();
                    }

                    if (detailsCount == 0) {
                      return CacheNetworkImageHelper.getImage("", 60, 60, borderRadius: 10, boxFit: BoxFit.contain, borderColor: colors.outline);
                    }

                    if (productsCount == 1) {
                      return CacheNetworkImageHelper.getImage(
                        order.productDetails![0].imagesAndMedia?.thumbnailImage ?? "",
                        60,
                        60,
                        borderRadius: 10,
                        boxFit: BoxFit.contain,
                        borderColor: colors.outline,
                      );
                    }

                    // Multi-product stack (2, 3 or more)
                    final visibleCount = productsCount > 3 ? 3 : productsCount;
                    final stackCount = visibleCount > detailsCount ? detailsCount : visibleCount;
                    return SizedBox(
                      width: 60,
                      height: 60,
                      child: Stack(
                        children: [
                          ...List.generate(stackCount, (i) {
                            final imgUrl = order.productDetails![i].imagesAndMedia?.thumbnailImage ?? "";
                            return Positioned(
                              left: i * 10.0,
                              top: i * 8.0,
                              child: CacheNetworkImageHelper.getImage(imgUrl, 40, 40, borderRadius: 10, boxFit: BoxFit.cover, borderColor: colors.outline, borderWidth: 1, color: Colors.white),
                            );
                          }),
                          if (productsCount > 3)
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                decoration: BoxDecoration(
                                  color: colors.primary,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: colors.surface, width: 2),
                                ),
                                child: Text(
                                  '+${productsCount - 3}',
                                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: colors.onPrimary),
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (firstDetail?.descriptions?.name?.length ?? 0) > 50 ? '${firstDetail?.descriptions?.name?.substring(0, 50)}...' : "${firstDetail?.descriptions?.name}",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: colors.onSurface),
                      ),
                      SizedBox(height: 4,),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: colors.primary.withValues(alpha: .1), borderRadius: BorderRadius.circular(5)),
                        child: Text('${order.products?.length} items', style: TextStyle(fontSize: 10, color: colors.primary)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color getStatusColor(String status, BuildContext context) {
    switch (status.toLowerCase()) {
      case "pending":
        return const Color(0xFFFF9800);
      case "processing":
        return Color(0xFF155DFC);
      case "shipped":
        return Color(0xFF379777);
      case "in transit":
        return const Color(0xFF2196F3);
      case "out for delivery":
        return const Color(0xFFFF9800);
      case "delivered":
        return Color(0xFF379777);
      case "cancelled":
        return Color(0xFFE7000B);
      case "returned":
        return Color(0xFFF54900);
      case "all":
      default:
        return Color(0xFF99A1AF);
    }
  }
}
