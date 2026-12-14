import 'package:get/get.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/product/product_card_controller.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:flutter/material.dart';
import 'package:drHeals/core/helper/dialog_helper.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/data_service.dart';
import '../../../services/socket_service.dart';
import '../../helper/snackbar_helper.dart';
import '../../routes/app_router.dart';
import '../../routes/app_router_name.dart';
import '../../utils/key.util.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, this.showWish = false, required this.cardWidth, required this.productData, this.elevated = false});

  final ProductData productData;
  final bool showWish;
  final double cardWidth;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductCardController>();
    final appController = Get.find<AppController>();
    final colors = context.colors;

    return GestureDetector(
      onTap: () => controller.onCardClick(productData.id ?? ""),
      child: Stack(
        children: [
          Container(
            width: cardWidth,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.3)),
              boxShadow: [BoxShadow(color: colors.shadow.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Image Area
                Container(
                  height: cardWidth * 0.8,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9), // Light Grey background for image
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: CacheNetworkImageHelper.getImage(
                      productData.imagesAndMedia?.thumbnailImage ?? "",
                      cardWidth,
                      cardWidth,
                      boxFit: BoxFit.contain,
                    ),
                  ),
                ),

                const SizedBox(height: 4),
                // Brand Name
                Text(
                  productData.brandName ?? "Clarivance One+",
                  maxLines: 2,
                  style: const TextStyle(fontSize: 12, color: Color(0xFF64748B), fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 4),
                // Title
                Text(
                  productData.descriptions?.title ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1E293B), // Navy/Dark Slate
                    height: 1.2,
                  ),
                ),
                if (productData.descriptions?.usage?.isNotEmpty ?? false)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: SizedBox(
                      height: 28,
                      child: Text(
                        (productData.descriptions?.usage?.isNotEmpty ?? false) ? productData.descriptions!.usage! : "",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8)),
                      ),
                    ),
                  ),
                Spacer(),

                // Price Row
                Row(
                  children: [
                    if (NumberUtil.isDiscounted(productData.pricingAndOffers?.discount)) ...[
                      Text(
                        "${(productData.pricingAndOffers?.currencySymbol != null && productData.pricingAndOffers!.currencySymbol!.isNotEmpty) ? productData.pricingAndOffers!.currencySymbol : "₹"}${productData.pricingAndOffers?.price ?? "--"}",
                        style: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8), decoration: TextDecoration.lineThrough),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      "${(productData.pricingAndOffers?.currencySymbol != null && productData.pricingAndOffers!.currencySymbol!.isNotEmpty) ? productData.pricingAndOffers!.currencySymbol : "₹"}${NumberUtil.getSellingPrice(productData.pricingAndOffers?.price, productData.pricingAndOffers?.discount)}",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: context.colors.primary),
                    ),
                  ],
                ),

                // Add to Cart Button
                productData.inventory?.inStock == true
                    ? Obx(() {
                        final dataController = Get.find<DataController>();
                        final isInCart = dataController.isInCart(productData.id ?? "");
                        return SizedBox(
                          width: double.infinity,
                          height: 40,
                          child: ElevatedButton(
                            onPressed: () async {
                              if (isInCart) {
                                appRouter.pushNamed(AppRoutes.cart);
                              } else {
                                await controller.addToCart(productData.id ?? "", 1);
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isInCart ? const Color(0xFFF1F5F9) : context.colors.primary,
                              foregroundColor: isInCart ? const Color(0xFF64748B) : Colors.white,
                              elevation: 0,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                              side: isInCart ? const BorderSide(color: Color(0xFFE2E8F0)) : null,
                              textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                            ),
                            child: Text(isInCart ? "Go to Cart" : "Add to Cart"),
                          ),
                        );
                      })
                    : MaterialButton(
                        onPressed: () {
                          SnackBarHelper.error("This item is out of stock.");
                          return;
                        },
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        child: Container(
                          width: double.infinity,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Text(
                            "Out of Stock",
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: context.colors.error),
                          ),
                        ),
                      ),
              ],
            ),
          ),
          // Discount Badge
          if (NumberUtil.isDiscounted(productData.pricingAndOffers?.discount))
            Positioned(
              top: 14,
              left: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: context.colors.primary, // Teal
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  "${productData.pricingAndOffers?.discountPercentage?.toStringAsFixed(2) ?? 0}% OFF",
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          // Wishlist Button (Preserved)
          if (showWish)
            Positioned(
              top: 12,
              right: 12,
              child: StreamBuilder<dynamic>(
                stream: Get.find<SocketService>().stream.where(
                  (event) => event["key"] == KeyUtil.wishAction && event["data"]["productId"] == productData.id,
                ),
                builder: (context, snapshot) {
                  bool currentIsInWishlist = (productData.dynamicAttributes?.isInWishlist ?? "").isNotEmpty;

                  if (snapshot.hasData) {
                    final wishId = snapshot.data["data"]["wishId"] as String;
                    currentIsInWishlist = wishId.isNotEmpty;
                    if (productData.dynamicAttributes == null) {
                      productData.setDynamicAttributes = DynamicAttributes();
                    }
                    productData.dynamicAttributes?.setIsInWishlist = wishId;
                  }
                  return GestureDetector(
                    onTap: () async {
                      if (appController.isGuest) {
                        DialogHelper.showGuestLoginDialog(context);
                        return;
                      }
                      LoadingPage.show();
                      if (currentIsInWishlist) {
                        await controller.removeFromWishList(productData.dynamicAttributes?.isInWishlist ?? "", productData.id ?? "");
                      } else {
                        await controller.addToWishList(
                          productData.id ?? "",
                          variantId: productData.hasVariants ?? false ? productData.variants?.defaultVariantId ?? "" : null,
                        );
                      }
                      LoadingPage.close();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                      ),
                      child: Icon(
                        currentIsInWishlist ? Icons.favorite : Icons.favorite_outline,
                        size: 18,
                        color: currentIsInWishlist ? Colors.red : Colors.grey,
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
