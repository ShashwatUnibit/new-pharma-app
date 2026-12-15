import 'package:drHeals/core/design_system/category_panel.dart';
import 'package:drHeals/core/design_system/ornament_heading.dart';
import 'package:drHeals/core/design_system/section_header.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/data/models/category.model.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/logger.util.dart';
import '../../../data/models/homePageLayout.model.dart';

/// "Shop by Category": ornament heading and a tinted panel with three tiles per row.
class CategoryComponent extends StatelessWidget {
  const CategoryComponent({super.key, required this.categories, required this.data});

  final List<BaseCategoryItem> categories;
  final HomePageLayoutData data;

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();
    final showViewAll = data.viewAllButton ?? false;
    return Semantics(
      label: "category_section",
      container: true,
      explicitChildNodes: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 25, AppSpacing.screenPadding, 0),
        child: Column(
          children: [
            OrnamentHeading(data.title ?? "Shop by Category"),
            const SizedBox(height: 1),
            if (showViewAll)
              Align(
                alignment: Alignment.centerRight,
                child: ViewAllLink(onTap: viewAllButtonClick),
              ),
            SizedBox(height: showViewAll ? 8 : 12),
            CategoryPanel(categories: categories),
          ],
        ),
      ),
    );
  }

  void viewAllButtonClick() {
    LoggerUtil.instance.i('View All button clicked for ${data.title} ${data.viewAllPageData?.value}');
    appRouter.pushNamed(AppRoutes.category, extra: categories);
    return;
  }
}
