import 'package:drHeals/core/design_system/section_header.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/category.model.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/utils/logger.util.dart';
import '../../../data/models/homePageLayout.model.dart';

/// "Shop by Category": ornament heading and a tinted panel with three tiles per row.
class CategoryComponent extends StatelessWidget {
  const CategoryComponent({super.key, required this.categories, required this.data});

  static const int _columns = 3;
  static const double _gap = 10;

  final List<BaseCategoryItem> categories;
  final HomePageLayoutData data;

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();
    final colors = context.appColors;
    final tints = [
      colors.primaryContainer,
      colors.infoContainer,
      colors.rxContainer,
      colors.accentContainer,
      colors.warningContainer,
      colors.errorContainer,
      colors.successContainer,
    ];
    final showViewAll = data.viewAllButton ?? false;
    return Semantics(
      label: "category_section",
      container: true,
      explicitChildNodes: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 25, AppSpacing.screenPadding, 0),
        child: Column(
          children: [
            _OrnamentHeading(data.title ?? "Shop by Category"),
            const SizedBox(height: 1),
            if (showViewAll)
              Align(
                alignment: Alignment.centerRight,
                child: ViewAllLink(onTap: viewAllButtonClick),
              ),
            SizedBox(height: showViewAll ? 8 : 12),
            Container(
              padding: const EdgeInsets.all(_gap),
              decoration: BoxDecoration(color: colors.primaryContainer, borderRadius: BorderRadius.circular(16)),
              child: Column(
                spacing: _gap,
                children: [
                  for (var row = 0; row < categories.length; row += _columns)
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: _gap,
                        children: [
                          for (var index = row; index < row + _columns; index++)
                            Expanded(
                              child: index < categories.length
                                  ? _CategoryTile(
                                      category: categories[index],
                                      tint: tints[index % tints.length],
                                      onTap: () => onCategoryClick(categories[index]),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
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

  void onCategoryClick(BaseCategoryItem category) {
    if (category is Categories) {
      appRouter.pushNamed(
        AppRoutes.browseProduct,
        extra: {"query": "&categoryId=${category.id}", "title": category.name},
      );
    } else if (category is CategoryGroups) {
      appRouter.pushNamed(
        AppRoutes.subCategory,
        extra: {"categoryItems": category.categories, "categoryName": category.name},
      );
    }
  }
}

class _OrnamentHeading extends StatelessWidget {
  const _OrnamentHeading(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final color = context.appColors.onSurfaceVariant;
    final flare = Icon(Symbols.flare_rounded, size: 18, color: color);
    final dash = Container(width: 22, height: 2, color: color);
    return Semantics(
      header: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          children: [
            flare,
            const SizedBox(width: 10),
            dash,
            const SizedBox(width: 7),
            Text(
              title.toUpperCase(),
              style: context.textStyles.bodyMedium?.copyWith(
                fontSize: 13,
                height: 18 / 13,
                fontWeight: FontWeight.w500,
                letterSpacing: 1.4,
                color: color,
              ),
            ),
            const SizedBox(width: 7),
            dash,
            const SizedBox(width: 9),
            flare,
          ],
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, required this.tint, required this.onTap});

  final BaseCategoryItem category;
  final Color tint;
  final VoidCallback onTap;

  /// Shrinks the name just enough for its longest word to stay on one line.
  TextStyle? _nameStyle(BuildContext context, String name) {
    final style = context.textStyles.titleSmall?.copyWith(height: 17 / 14);
    const gap = CategoryComponent._gap;
    final panelWidth = context.widths - AppSpacing.screenPadding * 2;
    final available = (panelWidth - gap * 4) / CategoryComponent._columns - gap * 2;
    var longest = 0.0;
    for (final word in name.split(' ')) {
      final painter = TextPainter(
        text: TextSpan(text: word, style: style),
        textDirection: TextDirection.ltr,
        textScaler: MediaQuery.textScalerOf(context),
      )..layout();
      if (painter.width > longest) longest = painter.width;
      painter.dispose();
    }
    if (longest <= available) return style;
    return style?.copyWith(fontSize: 14 * (available - 1) / longest);
  }

  @override
  Widget build(BuildContext context) {
    final name = category.name ?? "";
    return Semantics(
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 118),
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
          decoration: BoxDecoration(color: context.appColors.surface, borderRadius: BorderRadius.circular(8)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: double.infinity,
                child: Text(name, maxLines: 2, overflow: TextOverflow.ellipsis, style: _nameStyle(context, name)),
              ),
              const SizedBox(height: 4),
              CacheNetworkImageHelper.getImage(
                category.icon ?? "",
                48,
                60,
                color: tint,
                borderRadius: AppRadius.sm,
                padding: 6,
                boxFit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
