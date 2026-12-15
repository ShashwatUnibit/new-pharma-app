import 'dart:math' as math;

import 'package:drHeals/core/design_system/product_row_card.dart';
import 'package:drHeals/core/design_system/section_header.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/homePageLayout.model.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:flutter/material.dart';

/// Product section: two rows of cards that scroll sideways together.
class Card1Component extends StatelessWidget {
  const Card1Component({super.key, required this.data, required this.products});

  final HomePageLayoutData data;
  final List<ProductData> products;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) return const SizedBox.shrink();

    // Narrower on small screens, so the next column still shows.
    final cardWidth = math.min(300.0, context.widths - 60);
    Widget row(int first) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s3,
      children: [
        for (var index = first; index < products.length; index += 2)
          ProductRowCard(width: cardWidth, product: products[index]),
      ],
    );

    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(data.title ?? "Products", onViewAll: data.viewAllButton ?? false ? viewAllButtonClick : null),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s3,
              children: [row(0), if (products.length > 1) row(1)],
            ),
          ),
        ],
      ),
    );
  }

  void viewAllButtonClick() {
    LoggerUtil.instance.i('View All button clicked for ${data.title} ${data.viewAllPageData?.value}');
    appRouter.pushNamed(
      AppRoutes.browseProduct,
      extra: {"query": data.viewAllPageData?.value ?? "", "title": data.title ?? "Products"},
    );
    return;
  }
}
