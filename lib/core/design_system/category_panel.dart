import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/category.model.dart';
import 'package:flutter/material.dart';

/// Tinted panel with three category tiles per row. It expects the standard screen padding around it.
/// A tile opens its products, or its sub-categories when it is a group.
class CategoryPanel extends StatelessWidget {
  const CategoryPanel({super.key, required this.categories, this.showCounts = false});

  static const int _columns = 3;
  static const double _gap = 10;

  final List<BaseCategoryItem> categories;

  /// Shows "{n} Products" under the name, when the server sent a count.
  final bool showCounts;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final tints = [
      colors.primaryContainer,
      colors.infoContainer,
      colors.rxContainer,
      colors.accentContainer,
      colors.warningContainer,
      colors.errorContainer,
      colors.successContainer,
      colors.surfaceContainerHigh,
    ];
    return Container(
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
                              showCount: showCounts,
                              onTap: () => _open(categories[index]),
                            )
                          : const SizedBox.shrink(),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _open(BaseCategoryItem category) {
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

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, required this.tint, required this.showCount, required this.onTap});

  final BaseCategoryItem category;
  final Color tint;
  final bool showCount;
  final VoidCallback onTap;

  /// Shrinks the name just enough for its longest word to stay on one line.
  TextStyle? _nameStyle(BuildContext context, String name) {
    final style = context.textStyles.titleSmall?.copyWith(height: 17 / 14);
    const gap = CategoryPanel._gap;
    final panelWidth = context.widths - AppSpacing.screenPadding * 2;
    final available = (panelWidth - gap * 4) / CategoryPanel._columns - gap * 2;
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
    final count = category.productCount ?? 0;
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, maxLines: 2, overflow: TextOverflow.ellipsis, style: _nameStyle(context, name)),
                    if (showCount && count > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '$count ${count == 1 ? 'Product' : 'Products'}',
                            style: context.textStyles.bodySmall?.copyWith(
                              fontSize: 11,
                              height: 14 / 11,
                              color: context.appColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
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
