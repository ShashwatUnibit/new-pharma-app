import 'package:get/get.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/dialog/confirmation_dialog.dart';
import 'package:drHeals/data/models/cart.model.dart';
import 'package:drHeals/features/store_section/cart/controller/cart_controller.dart';
import 'package:flutter/material.dart';

class CartItem extends StatelessWidget {
  const CartItem({super.key, required this.item, required this.index});

  final CartData item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    return MaterialButton(
      onPressed: () => appRouter.pushNamed(AppRoutes.productDetails, extra: {"productId": item.productId?.id ?? ""}),
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: context.colors.primaryContainer,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.colors.outlineVariant.withValues(alpha: 0.5)),
          boxShadow: [BoxShadow(color: context.colors.onSurface.withValues(alpha: 0.05), blurRadius: 2, offset: Offset(0, 2))],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CacheNetworkImageHelper.getImage(item.productId?.imagesAndMedia?.thumbnailImage ?? "", 95, 95, boxFit: BoxFit.contain, color: context.colors.surface, borderRadius: 10),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.productId?.descriptions?.title ?? "",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: context.colors.onSurface),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          showAddressActionConfirmationDialog(
                            context,
                            title: "Are you sure want to remove this item?",
                            content: item.productId?.descriptions?.title ?? "",
                            onConfirm: () => cartController.removeFromCart(index),
                          );
                        },
                        style: const ButtonStyle(visualDensity: VisualDensity.compact, tapTargetSize: MaterialTapTargetSize.shrinkWrap, overlayColor: WidgetStatePropertyAll(Colors.transparent)),
                        icon: Image.asset(AssetUtil.deleteIcon(), height: 20, width: 20),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (NumberUtil.isDiscounted(item.productId?.pricingAndOffers?.discount)) ...[
                        Text(
                          "${item.productId?.pricingAndOffers?.currencySymbol != null && item.productId!.pricingAndOffers!.currencySymbol!.isNotEmpty ? item.productId?.pricingAndOffers?.currencySymbol : "₹"}${item.productId?.pricingAndOffers?.price ?? "--"}",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: context.colors.onSurfaceVariant,
                            decoration: TextDecoration.lineThrough,
                            decorationColor: context.colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: 5),
                      ],
                      Text(
                        "${item.productId?.pricingAndOffers?.currencySymbol != null && item.productId!.pricingAndOffers!.currencySymbol!.isNotEmpty ? item.productId?.pricingAndOffers?.currencySymbol : "₹"}${NumberUtil.getSellingPrice(item.productId?.pricingAndOffers?.price, item.productId?.pricingAndOffers?.discount)}",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: context.colors.primary),
                      ),
                    ],
                  ),
                  (item.productId?.inventory?.inStock ?? false)
                      ? Text(
                          "Out of Stock",
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: context.colors.error),
                        )
                      : const SizedBox.shrink(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      MaterialButton(
                        onPressed: () => cartController.decreaseQuantity(index, item.id ?? ""),
                        minWidth: 0,
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                        highlightColor: Colors.transparent,
                        splashColor: Colors.transparent,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        child: Container(
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: cartController.decreaseQtyStatus(item.productId?.inventory?.minOrderQuantity, item.productId?.inventory?.stockQuantity, item.quantity ?? 0)
                                  ? context.colors.outline
                                  : context.colors.outline.withValues(alpha: 0.25),
                            ),
                          ),
                          child: Icon(
                            Icons.remove_outlined,
                            size: 16,
                            color: cartController.decreaseQtyStatus(item.productId?.inventory?.minOrderQuantity, item.productId?.inventory?.stockQuantity, item.quantity ?? 0)
                                ? context.colors.onSurface
                                : context.colors.onSurface.withValues(alpha: 0.25),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        "${item.quantity ?? 0}",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: context.colors.onSurface),
                      ),
                      const SizedBox(width: 12),
                      MaterialButton(
                        onPressed: () => cartController.increaseQuantity(index, item.id ?? ""),
                        minWidth: 0,
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                        highlightColor: Colors.transparent,
                        splashColor: Colors.transparent,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        child: Container(
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: cartController.increaseQtyStatus(item.productId?.inventory?.maxOrderQuantity, item.productId?.inventory?.stockQuantity, item.quantity ?? 0)
                                  ? context.colors.outline
                                  : context.colors.outline.withValues(alpha: 0.25),
                            ),
                          ),
                          child: Icon(
                            Icons.add_outlined,
                            size: 16,
                            color: cartController.increaseQtyStatus(item.productId?.inventory?.maxOrderQuantity, item.productId?.inventory?.stockQuantity, item.quantity ?? 0)
                                ? context.colors.onSurface
                                : context.colors.onSurface.withValues(alpha: 0.25),
                          ),
                        ),
                      ),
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
}
