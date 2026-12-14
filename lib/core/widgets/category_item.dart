import 'package:flutter/material.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/category.model.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({required this.item, super.key});

  final BaseCategoryItem item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onCategoryClick(item),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: context.colors.primaryContainer,
          border: Border.all(color: context.colors.outlineVariant, width: 0.5),
          boxShadow: [BoxShadow(color: context.colors.shadow, blurRadius: 3, offset: const Offset(0, 1))],
        ),
        child: Row(
          children: [
            CacheNetworkImageHelper.getImage(item.icon ?? "", 80, 80, borderRadius: 16),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name ?? "- -",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: context.colors.onSurface),
                  ),
                  const SizedBox(height: 2),
                  if (item.description != null)
                    Text(
                    item.description ?? "",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.productCount != null && item.productCount! > 0 ? "${item.productCount} Products" : "100+ Products",
                    style: context.textStyles.bodySmall?.copyWith(color: context.colors.primary, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right_rounded, color: context.colors.onSurfaceVariant, size: 22),
          ],
        ),
      ),
    );
  }

  void onCategoryClick(BaseCategoryItem category) {
    switch (category) {
      case Categories():
        appRouter.pushNamed(AppRoutes.browseProduct, extra: {"query": "&categoryId=${category.id}", "title": category.name});

      case CategoryGroups():
        appRouter.pushNamed(AppRoutes.subCategory, extra: {"categoryItems": category.categories, "categoryName": category.name});
    }
  }
}
