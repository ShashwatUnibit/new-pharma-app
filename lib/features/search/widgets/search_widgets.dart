import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/product/product_card_controller.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:drHeals/services/data_service.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:drHeals/core/utils/key.util.dart';

class RecentSearchTile extends StatelessWidget {
  final String query;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const RecentSearchTile({super.key, required this.query, required this.onTap, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: ListTile(
        onTap: onTap,
        dense: true,
        leading: Icon(Icons.search, size: 20, color: colors.outline),
        title: Text(
          query,
          style: context.textStyles.bodyLarge?.copyWith(color: colors.onSurface, fontWeight: FontWeight.w500),
        ),
        trailing: IconButton(
          icon: Icon(Icons.close, size: 18, color: colors.outline),
          onPressed: onDelete,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ),
    );
  }
}

class SearchCategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  const SearchCategoryChip({super.key, required this.label, required this.isSelected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onSelected(),
        backgroundColor: Colors.white,
        selectedColor: context.colors.primary,
        labelStyle: TextStyle(color: isSelected ? Colors.white : colors.onSurface, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500, fontSize: 13),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
          side: BorderSide(color: isSelected ? Colors.transparent : colors.outlineVariant),
        ),
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }
}

class NoResultsView extends StatelessWidget {
  final VoidCallback onWhatsAppTap;
  const NoResultsView({super.key, required this.onWhatsAppTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(color: colors.surfaceContainerHighest.withValues(alpha: 0.3), shape: BoxShape.circle),
              child: Icon(Icons.search, size: 60, color: colors.outline.withValues(alpha: 0.3)),
            ),
            const SizedBox(height: 24),
            Text(
              "No Results Found",
              style: context.textStyles.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: colors.onSurface),
            ),
            const SizedBox(height: 12),
            Text(
              "You can ask for a specific product to us.",
              textAlign: TextAlign.center,
              style: context.textStyles.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: onWhatsAppTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.colors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text("WhatsApp Us", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SearchProductCard extends StatelessWidget {
  final ProductData product;
  final String label; // "You Searched" or "We Recommend"
  final bool isRecommended;
  final int index;

  const SearchProductCard({super.key, required this.product, required this.label, this.isRecommended = false, required this.index});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductCardController>();
    final dataController = Get.find<DataController>();
    final colors = context.colors;

    // Design specific colors
    final tealColor = context.colors.primary;
    const recommendGreen = Color(0xFF00A36C);
    const recommendRed = Color(0xFFFF4949);
    const recommendPurple = Color(0xFFA855F7);
    const saltBoxBlue = Color(0xFFEFF6FF);
    const saltBoxPurple = Color(0xFFFAF5FF);

    final isInWishlist = (product.dynamicAttributes?.isInWishlist ?? "").isNotEmpty;
    final mrpValue = (product.pricingAndOffers?.price ?? 0) + (product.pricingAndOffers?.discount ?? 0);
    final discountPercent = product.pricingAndOffers?.discountPercentage ?? 0;

    return GestureDetector(
      onTap: () => controller.onCardClick(product.id ?? ""),
      child: Container(
        height: 360,
        padding: EdgeInsets.only(bottom: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isRecommended ? recommendGreen.withValues(alpha: 0.2) : colors.shadow.withValues(alpha: 0.3), width: isRecommended ? 1.5 : 1),
          boxShadow: [BoxShadow(color: colors.shadow.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header Label
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 5),
              decoration: BoxDecoration(
                color: isRecommended ? recommendGreen : const Color(0xFFF1F5F9),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(19)),
              ),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(color: isRecommended ? Colors.white : const Color(0xFF1E293B), fontWeight: FontWeight.w500, fontSize: 11),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Area
                    Stack(
                      children: [
                        Container(
                          height: 100,
                          width: double.infinity,
                          decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(12)),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: CacheNetworkImageHelper.getImage(product.imagesAndMedia?.thumbnailImage ?? "", 130, 130, boxFit: BoxFit.contain),
                          ),
                        ),
                        // Wishlist Heart
                        Positioned(
                          top: 4,
                          right: 4,
                          child: StreamBuilder<dynamic>(
                            stream: Get.find<SocketService>().stream.where((event) => event["key"] == KeyUtil.wishAction && event["data"]["productId"] == product.id),
                            builder: (context, snapshot) {
                              bool currentIsInWishlist = (product.dynamicAttributes?.isInWishlist ?? "").isNotEmpty;

                              if (snapshot.hasData) {
                                final wishId = snapshot.data["data"]["wishId"] as String;
                                currentIsInWishlist = wishId.isNotEmpty;
                                // Update model locally so it doesn't revert if parent rebuilds
                                if (product.dynamicAttributes == null) {
                                  product.setDynamicAttributes = DynamicAttributes();
                                }
                                product.dynamicAttributes!.setIsInWishlist = wishId;
                              }

                              return GestureDetector(
                                onTap: () async {
                                  LoadingPage.show();
                                  if (currentIsInWishlist) {
                                    await controller.removeFromWishList(product.dynamicAttributes?.isInWishlist ?? "", product.id ?? "");
                                  } else {
                                    await controller.addToWishList(product.id ?? "", variantId: product.hasVariants ?? false ? product.variants?.defaultVariantId ?? "" : null);
                                  }
                                  LoadingPage.close();
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                                  ),
                                  child: Icon(currentIsInWishlist ? Icons.favorite : Icons.favorite_outline, size: 16, color: currentIsInWishlist ? Colors.red : Colors.grey[400]),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Title
                    Text(
                      product.descriptions?.title ?? "Product Name",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w500, height: 1.1, fontSize: 12, color: Color(0xFF1E293B)),
                    ),
                    const SizedBox(height: 4),

                    // Brand
                    Text(
                      product.brandName ?? "General",
                      style: TextStyle(color: isRecommended ? recommendPurple : const Color(0xFF64748B), fontWeight: FontWeight.w700, fontSize: 10),
                    ),

                    // Unit
                    const SizedBox(height: 2),
                    if (product.descriptions?.highlights?.isNotEmpty ?? false)
                      Text(
                        (product.descriptions?.highlights?.isNotEmpty ?? false) ? product.descriptions!.highlights![0] : "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
                      ),
                    const SizedBox(height: 4),

                    // Composition Box
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      decoration: BoxDecoration(
                        color: isRecommended ? saltBoxPurple : saltBoxBlue,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: isRecommended ? recommendPurple.withValues(alpha: 0.1) : const Color(0xFFDBEafe)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Composition",
                                style: TextStyle(fontSize: 8, color: isRecommended ? recommendPurple : const Color(0xFF1E40AF), fontWeight: FontWeight.w800),
                              ),
                              Tooltip(
                                message: (product.descriptions?.compositions?.isNotEmpty ?? false) ? product.descriptions!.compositions!.join(", ") : "N/A",
                                textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF16A34A)),
                                decoration: BoxDecoration(
                                  color: context.colors.onPrimary,
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(color: Color(0xFF16A34A)),
                                ),
                                margin: isRecommended ? EdgeInsets.only(left: 185, right: 15) : EdgeInsets.only(right: 185, left: 15),
                                showDuration: Duration(seconds: 5),
                                textAlign: TextAlign.left,
                                triggerMode: TooltipTriggerMode.tap,
                                child: Icon(Icons.info_outline, size: 15, color: isRecommended ? recommendPurple : const Color(0xFF1D4ED8)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 1),
                          Text(
                            (product.descriptions?.compositions?.isNotEmpty ?? false) ? product.descriptions!.compositions!.join(", ") : "N/A",
                            style: TextStyle(fontSize: 10, color: isRecommended ? recommendPurple : const Color(0xFF1D4ED8), fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      product.descriptions?.packSize ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
                    ),
                    Flexible(child: SizedBox(height: double.infinity)),
                    // Price and Discount Row
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "${product.pricingAndOffers?.currencySymbol != null && product.pricingAndOffers!.currencySymbol!.isNotEmpty ? product.pricingAndOffers!.currencySymbol : "₹"}${(product.pricingAndOffers?.sellingPrice ?? 0).toStringAsFixed(2)}",
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Color(0xFF1E293B)),
                          ),
                          if (product.pricingAndOffers?.sellingPrice != product.pricingAndOffers?.price) ...[
                            const SizedBox(width: 5),
                            Text(
                              "${product.pricingAndOffers?.currencySymbol != null && product.pricingAndOffers!.currencySymbol!.isNotEmpty ? product.pricingAndOffers!.currencySymbol : "₹"}${product.pricingAndOffers?.price ?? "--"}",
                              style: const TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color(0xFF1E293B),
                                decorationStyle: TextDecorationStyle.solid,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 2),
                    if (product.descriptions?.packSize != null)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "₹${((product.pricingAndOffers?.price ?? 0) / (int.tryParse(product.descriptions?.packSize?.split(" ")[0] ?? "1") ?? 1)).toStringAsFixed(2)}/Unit",
                            style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.w500),
                          ),
                          if (discountPercent > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(color: recommendGreen, borderRadius: BorderRadius.circular(100)),
                              child: Text(
                                "${discountPercent.toStringAsFixed(2)}% off",
                                style: const TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.w600),
                              ),
                            ),
                        ],
                      ),

                    const SizedBox(height: 6),

                    () {
                      final stock = product.inventory?.stockQuantity ?? 0;
                      final inStock = product.inventory?.inStock ?? false;
                      final isOutOfStock = !inStock || stock <= 0;

                      if (isOutOfStock) {
                        return MaterialButton(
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
                            height: 34,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFE2E8F0)),
                            ),
                            child: Text(
                              "Out of Stock",
                              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14, color: context.colors.error),
                            ),
                          ),
                        );
                      }

                      return Obx(() {
                        final isInCart = dataController.isInCart(product.id ?? "");
                        return SizedBox(
                          width: double.infinity,
                          height: 34,
                          child: ElevatedButton(
                            onPressed: () async {
                              if (isInCart) {
                                appRouter.pushNamed(AppRoutes.cart);
                              } else {
                                await controller.addToCart(product.id ?? "", 1);
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isInCart ? const Color(0xFFF1F5F9) : (isRecommended ? recommendRed : tealColor),
                              foregroundColor: isInCart ? const Color(0xFF64748B) : Colors.white,
                              elevation: isInCart ? 0 : 2,
                              shadowColor: (isRecommended ? recommendRed : tealColor).withValues(alpha: 0.3),
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                                side: isInCart ? const BorderSide(color: Color(0xFFE2E8F0)) : BorderSide.none,
                              ),
                            ),
                            child: Text(isInCart ? "Go to Cart" : "Add to Cart", style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                          ),
                        );
                      });
                    }.call(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
