import 'package:get/get.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/dialog/confirmation_dialog.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/data/models/wish.model.dart';
import 'package:drHeals/features/store_section/wishList/controller/wish_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';

class WishCard extends StatelessWidget {
  const WishCard({super.key, required this.item, required this.controller});

  final WishData item;
  final WishListController controller;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return MaterialButton(
      onPressed: () {
        controller.navigateToProductDetails(item.productId?.id ?? '');
      },
      minWidth: 0,
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,

      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: colors.outline),
          color: colors.primaryContainer,
          boxShadow: [BoxShadow(color: colors.shadow.withValues(alpha: .05), blurRadius: 6, offset: const Offset(0, 2))],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CacheNetworkImageHelper.getImage(item.productId?.imagesAndMedia?.thumbnailImage ?? "", 90, 90, borderRadius: 12, boxFit: BoxFit.contain, color: colors.onPrimary),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            item.productId?.descriptions?.title ?? "",
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: colors.onSurface),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (!(item.productId?.inventory?.inStock ?? false))
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(color: colors.surfaceTint.withValues(alpha: .75), borderRadius: BorderRadius.circular(12)),
                            child: Text(
                              "Out of Stock",
                              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: colors.onPrimary),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        Icon(Icons.star_rounded, size: 16, color: colors.secondary),
                        const SizedBox(width: 3),
                        Text(
                          "${item.productId?.ratingsAndReviews?.averageRating ?? 0} (${NumberUtil.formatNumber(item.productId?.ratingsAndReviews?.totalRatings)} Reviews)",
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: colors.onSurface),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        if (NumberUtil.isDiscounted(item.productId?.pricingAndOffers?.discount)) ...[
                          Text(
                            "${item.productId?.pricingAndOffers?.currencySymbol != null && item.productId!.pricingAndOffers!.currencySymbol!.isNotEmpty ? item.productId?.pricingAndOffers?.currencySymbol : "₹"}${item.productId?.pricingAndOffers?.price ?? ""}",
                            style: TextStyle(
                              fontSize: 13,
                              color: colors.onSurfaceVariant.withValues(alpha: .6),
                              decoration: TextDecoration.lineThrough,
                              decorationColor: colors.onSurfaceVariant.withValues(alpha: .6),
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Text(
                          "${item.productId?.pricingAndOffers?.currencySymbol != null && item.productId!.pricingAndOffers!.currencySymbol!.isNotEmpty ? item.productId?.pricingAndOffers?.currencySymbol : "₹"}${NumberUtil.getSellingPrice(item.productId?.pricingAndOffers?.price, item.productId?.pricingAndOffers?.discount)}",
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: colors.onSurface),
                        ),
                        if (NumberUtil.isDiscounted(item.productId?.pricingAndOffers?.discount)) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), color: context.colors.error),
                            child: Text(
                              "${item.productId?.pricingAndOffers?.discountPercentage ?? ""}% OFF",
                              style: context.textStyles.titleSmall?.copyWith(fontSize: 10, color: context.colors.onPrimary),
                            ),
                          ),
                        ],
                      ],
                    ),

                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: MainButton(
                            text: buttonType(item),
                            onPressed: () {
                              if (buttonType(item) == "Add to Cart") {
                                controller.addToCart(item);
                              }
                            },
                            height: 40,

                            buttonColor: buttonType(item) == "Add to Cart"
                                ? colors.primary
                                : buttonType(item) == "Out of Stock"
                                ? colors.outline
                                : colors.primaryContainer,
                            onButtonColor: buttonType(item) == "Add to Cart" ? colors.onPrimary : colors.onSurfaceVariant,
                            borderColor: buttonType(item) == "Item in Cart" ? colors.outline : null,
                            preIcon: buttonType(item) == "Item in Cart" ? Icons.check_rounded : Icons.shopping_cart_outlined,
                            borderRadius: 50,
                          ),
                        ),
                        const SizedBox(width: 10),
                        MaterialButton(
                          onPressed: () {
                            showAddressActionConfirmationDialog(
                              context,
                              title: "Want to remove from Wish List?",
                              content: item.productId?.descriptions?.title ?? "",
                              onConfirm: () => controller.removeFromWishList(item),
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
                          color: colors.error.withValues(alpha: .1),
                          shape: const CircleBorder(),
                          child: Image.asset(AssetUtil.deleteIcon(), height: 16, width: 16, color: colors.error),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String buttonType(WishData item) {
    if (!(item.productId?.inventory?.inStock ?? false)) {
      return "Out of Stock";
    } else if (item.productId?.dynamicAttributes?.isInCart ?? false) {
      return "Item in Cart";
    } else {
      return "Add to Cart";
    }
  }
}
