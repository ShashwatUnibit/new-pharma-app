import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/data_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Pill above the bottom navigation with the cart total. Hidden while the cart is empty.
class FloatingCartBar extends StatelessWidget {
  const FloatingCartBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final items = Get.find<DataController>().cartItems.toList();
      final count = Get.find<AppController>().state.cartCount;
      if (count == 0 || items.isEmpty) return const SizedBox.shrink();

      final colors = context.appColors;
      final total = items.fold<num>(
        0,
        (sum, item) => sum + (item.productId?.pricingAndOffers?.sellingPrice ?? 0) * (item.quantity ?? 0),
      );
      final countLabel = '$count ${count == 1 ? 'Item' : 'Items'}';
      final title = context.textStyles.titleMedium?.copyWith(fontSize: 15, height: 20 / 15, color: colors.onPrimary);

      return Semantics(
        button: true,
        label: 'View cart, $countLabel',
        excludeSemantics: true,
        child: GestureDetector(
          onTap: () => appRouter.pushNamed(AppRoutes.cart),
          child: Container(
            constraints: const BoxConstraints(minHeight: AppSizes.cartBarHeight),
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: AppSpacing.s2),
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(26),
              boxShadow: context.appShadows.s2,
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(color: colors.surface, shape: BoxShape.circle),
                  child: CacheNetworkImageHelper.getImage(
                    items.last.productId?.imagesAndMedia?.thumbnailImage ?? '',
                    44,
                    44,
                    padding: 6,
                    boxFit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: AppSpacing.s3),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(countLabel, style: title?.copyWith(fontWeight: FontWeight.w700)),
                      ),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '₹${NumberUtil.getCommaFormattedNumber(total)} · Delivery in 60 mins',
                          style: context.textStyles.bodySmall?.copyWith(color: colors.onPrimary),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.s2),
                Text('View cart', style: title),
                const SizedBox(width: AppSpacing.s1),
                Icon(Symbols.chevron_right_rounded, size: AppSizes.iconL, color: colors.onPrimary),
                const SizedBox(width: AppSpacing.s3),
              ],
            ),
          ),
        ),
      );
    });
  }
}
