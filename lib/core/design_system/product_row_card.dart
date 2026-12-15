import 'package:drHeals/core/design_system/arc_spinner.dart';
import 'package:drHeals/core/design_system/wishlist_heart.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/theme/app_typography.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/product/product_card_controller.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:drHeals/services/data_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Horizontal product card: image left, details right, add button that becomes a stepper.
class ProductRowCard extends StatelessWidget {
  const ProductRowCard({super.key, required this.product, this.width, this.showWishlist = false});

  final ProductData product;
  final double? width;

  /// Shows the wishlist heart in the top right corner.
  final bool showWishlist;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final details = product.descriptions;
    final meta = [
      details?.packSize,
      product.brandName,
    ].whereType<String>().where((text) => text.trim().isNotEmpty).join(' • ');

    final card = GestureDetector(
      onTap: () => Get.find<ProductCardController>().onCardClick(product.id ?? ''),
      child: Container(
        width: width,
        // The bottom inset belongs to the price row, so the cart buttons get a taller touch area.
        padding: const EdgeInsets.fromLTRB(11, 13, 13, 0),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.outlineVariant),
          boxShadow: context.appShadows.s2,
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 13),
              child: Opacity(
                opacity: product.inventory?.inStock == true ? 1 : 0.45,
                child: CacheNetworkImageHelper.getImage(
                  product.imagesAndMedia?.thumbnailImage ?? '',
                  72,
                  72,
                  boxFit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: showWishlist ? 28 : 0),
                    child: Text(
                      details?.title ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.titleSmall?.copyWith(height: 19 / 14),
                    ),
                  ),
                  if (meta.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        meta,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.bodyMedium?.copyWith(
                          fontSize: 13,
                          height: 18 / 13,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  if (details?.isPrescriptionRequired ?? false) const _RxTag(),
                  if (product.inventory?.inStock == true)
                    Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: _Price(product.pricingAndOffers),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.s2),
                        _CartControl(product),
                      ],
                    )
                  else
                    Container(
                      width: double.infinity,
                      padding: _CartControl._hitPadding,
                      // The label moves below the price when both don't fit.
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: AppSpacing.s2,
                        runSpacing: AppSpacing.s1,
                        children: [_Price(product.pricingAndOffers), const _OutOfStockTag()],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    if (!showWishlist) return card;
    return Stack(
      children: [
        card,
        Positioned(top: 0, right: 0, child: WishlistHeart(product: product)),
      ],
    );
  }
}

class _RxTag extends StatelessWidget {
  const _RxTag();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      margin: const EdgeInsets.only(top: AppSpacing.s1),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: 4),
      decoration: BoxDecoration(color: colors.rxContainer, borderRadius: AppRadius.xsAll),
      child: Text(
        'Rx',
        semanticsLabel: 'Prescription required',
        style: context.textStyles.labelSmall?.copyWith(color: colors.rx),
      ),
    );
  }
}

class _Price extends StatelessWidget {
  const _Price(this.pricing);

  final PricingAndOffers? pricing;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final price = pricing;
    final symbol = (price?.currencySymbol ?? '').isEmpty ? '₹' : price!.currencySymbol!;
    final percent = price?.discountPercentage?.round() ?? 0;
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(4),
              boxShadow: [BoxShadow(color: colors.primaryContainer, offset: const Offset(1, 2))],
            ),
            child: Text(
              '$symbol ${NumberUtil.getSellingPrice(price?.price, price?.discount)}',
              style: AppTypography.priceMedium.copyWith(fontSize: 15, height: 20 / 15, color: colors.onPrimary),
            ),
          ),
          if (NumberUtil.isDiscounted(price?.discount)) ...[
            const SizedBox(width: 7),
            Text(
              '$symbol${NumberUtil.truncateToDecimal(price?.price ?? 0)}',
              style: AppTypography.priceStrike.copyWith(color: colors.onSurfaceVariant),
            ),
            if (percent > 0) ...[
              const SizedBox(width: 7),
              Text('$percent%', style: context.textStyles.titleSmall?.copyWith(fontSize: 13, color: colors.primary)),
            ],
          ],
        ],
      ),
    );
  }
}

class _OutOfStockTag extends StatelessWidget {
  const _OutOfStockTag();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: 2.5),
      decoration: BoxDecoration(color: colors.surfaceContainerHigh, borderRadius: AppRadius.pillAll),
      child: Text(
        'Out of Stock',
        style: context.textStyles.labelMedium?.copyWith(fontWeight: FontWeight.w600, color: colors.onSurfaceVariant),
      ),
    );
  }
}

class _CartControl extends StatelessWidget {
  const _CartControl(this.product);

  static const _hitPadding = EdgeInsets.only(top: 8, bottom: 14);

  final ProductData product;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final controller = Get.find<ProductCardController>();
    final productId = product.id ?? '';

    return Obx(() {
      final busy = controller.busyProducts.contains(productId);
      final item = Get.find<DataController>().cartItems.firstWhereOrNull((item) => item.productId?.id == productId);

      if (item == null) {
        return _CartIconButton(
          label: 'Add to cart',
          onTap: busy ? null : () => controller.addFromCard(productId),
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle),
            child: busy
                ? Center(child: ArcSpinner(color: colors.onPrimary))
                : Icon(Symbols.add_rounded, size: AppSizes.iconM, color: colors.onPrimary),
          ),
        );
      }

      final quantity = item.quantity ?? 1;
      final removes = quantity <= (item.productId?.inventory?.minOrderQuantity ?? 1);
      return Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: Padding(
              padding: _hitPadding,
              child: DecoratedBox(
                decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _CartIconButton(
                label: removes ? 'Remove item' : 'Decrease',
                onTap: busy ? null : () => controller.changeQuantity(item, removes ? 0 : quantity - 1),
                child: _StepperIcon(removes ? Symbols.delete_rounded : Symbols.remove_rounded, startInset: 6),
              ),
              Padding(
                padding: _hitPadding,
                child: Text(
                  '$quantity',
                  semanticsLabel: 'Quantity $quantity',
                  style: AppTypography.priceMedium.copyWith(fontSize: 13, height: 1, color: colors.onPrimary),
                ),
              ),
              _CartIconButton(
                label: 'Increase',
                onTap: busy ? null : () => controller.changeQuantity(item, quantity + 1),
                child: const _StepperIcon(Symbols.add_rounded, endInset: 6),
              ),
            ],
          ),
        ],
      );
    });
  }
}

class _StepperIcon extends StatelessWidget {
  const _StepperIcon(this.icon, {this.startInset = 6, this.endInset = 6});

  final IconData icon;
  final double startInset;
  final double endInset;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      padding: EdgeInsets.only(left: startInset, right: endInset),
      child: Icon(icon, size: AppSizes.iconS, color: context.appColors.onPrimary),
    );
  }
}

class _CartIconButton extends StatelessWidget {
  const _CartIconButton({required this.label, required this.onTap, required this.child});

  final String label;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        // Keeps taps on a busy button from opening the product page.
        onTap: onTap ?? () {},
        child: Padding(padding: _CartControl._hitPadding, child: child),
      ),
    );
  }
}
