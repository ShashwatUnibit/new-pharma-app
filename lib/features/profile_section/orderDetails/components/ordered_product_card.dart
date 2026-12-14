import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/helper/cacheNetworkImage.helper.dart';
import '../../../../core/helper/variantName.helper.dart';
import '../../../../data/models/orderDetails.model.dart';
import '../../../../data/models/productDetails.model.dart';

class OrderedProductCard extends StatelessWidget {
  const OrderedProductCard({
    super.key,
    required this.product,
    required this.semanticLabel,
    required this.isDelivered,
    required this.onWriteReview,
    required this.onProductTap,
  });

  final String semanticLabel;
  final Products product;
  final bool isDelivered;
  final Function onWriteReview;
  final Function(String productId, String variantId) onProductTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorScheme;
    final productTitle = product.productId?.descriptions?.title ?? '';
    final variantText = (product.variantId != null && product.variantId!.isNotEmpty)
        ? VariantNameHelper.getVariant(product.variantId, (product.productId?.variants?.variantOptions ?? []).cast<VariantOptions>())
        : '';
    final quantity = product.quantity ?? 0;
    final review = product.myReviewData;

    return Semantics(
      label: semanticLabel,
      container: true,
      explicitChildNodes: true,
      button: true,
      child: MaterialButton(
        onPressed: () => onProductTap(product.productId?.id ?? '', product.variantId ?? ''),
        minWidth: 0,
        padding: EdgeInsets.zero,
        highlightColor: Colors.transparent,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product image
              Semantics(
                label: "product_image",
                image: true,
                excludeSemantics: true,
                child: CacheNetworkImageHelper.getImage(
                  product.productId?.imagesAndMedia?.thumbnailImage ?? '',
                  56,
                  56,
                  borderRadius: 8,
                  borderColor: colors.outline.withValues(alpha: 0.5),
                  borderWidth: 1,
                ),
              ),
              const SizedBox(width: 12),
              // Product info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title + qty on same row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Semantics(
                            label: "product_title",
                            value: productTitle,
                            excludeSemantics: true,
                            child: Text(
                              productTitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: colors.onSurface, height: 1.3),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Semantics(
                          label: "product_quantity",
                          value: "$quantity",
                          excludeSemantics: true,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(color: colors.surfaceContainerHighest, borderRadius: BorderRadius.circular(6)),
                            child: Text(
                              'x$quantity',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: colors.onSurfaceVariant),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Variant chip
                    if (variantText.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Semantics(
                        label: "product_variant",
                        value: variantText,
                        excludeSemantics: true,
                        child: Text(
                          variantText,
                          style: TextStyle(fontSize: 11, color: colors.onSurfaceVariant),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                    // Review row (only when delivered)
                    if (isDelivered) ...[
                      const SizedBox(height: 6),
                      if (review != null)
                        Semantics(
                          label: "my_review",
                          value: "${review.rating ?? 0} stars${review.comment != null && review.comment!.isNotEmpty ? ', ${review.comment}' : ''}",
                          excludeSemantics: true,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Review image thumbnail
                              if (review.imageUrls != null && review.imageUrls!.isNotEmpty) ...[
                                ClipRRect(borderRadius: BorderRadius.circular(5), child: CacheNetworkImageHelper.getImage(review.imageUrls ?? '', 36, 36, borderRadius: 5)),
                                const SizedBox(width: 8),
                              ],
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: List.generate(
                                        5,
                                        (i) => Icon(
                                          i < (review.rating ?? 0) ? Icons.star_rounded : Icons.star_outline_rounded,
                                          size: 14,
                                          color: i < (review.rating ?? 0) ? colors.scrim : colors.outlineVariant,
                                        ),
                                      ),
                                    ),
                                    if (review.comment != null && review.comment!.isNotEmpty) ...[
                                      const SizedBox(height: 2),
                                      Text(
                                        review.comment!,
                                        style: TextStyle(fontSize: 11, color: colors.onSurfaceVariant),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              // const SizedBox(width: 8),
                              // Semantics(
                              //   label: "write_review_button",
                              //   button: true,
                              //   excludeSemantics: true,
                              //   child: InkWell(
                              //     onTap: () => onWriteReview(),
                              //     borderRadius: BorderRadius.circular(6),
                              //     child: Container(
                              //       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              //       decoration: BoxDecoration(
                              //         border: Border.all(color: colors.primary.withValues(alpha: 0.6)),
                              //         borderRadius: BorderRadius.circular(6),
                              //       ),
                              //       child: Text(
                              //         'Add Review',
                              //         style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: colors.primary),
                              //       ),
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                        )
                      else
                        Semantics(
                          label: "write_review_button",
                          button: true,
                          excludeSemantics: true,
                          child: InkWell(
                            onTap: () => onWriteReview(),
                            borderRadius: BorderRadius.circular(6),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                border: Border.all(color: colors.primary.withValues(alpha: 0.6)),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.rate_review_outlined, size: 13, color: colors.primary),
                                  const SizedBox(width: 5),
                                  Text(
                                    'Write a Review',
                                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: colors.primary),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
