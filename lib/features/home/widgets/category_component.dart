import 'package:flutter/material.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/category.model.dart';
import '../../../core/utils/logger.util.dart';
import '../../../data/models/homePageLayout.model.dart';

class CategoryComponent extends StatelessWidget {
  const CategoryComponent({super.key, required this.categories, required this.data});

  final List<BaseCategoryItem> categories;
  final HomePageLayoutData data;

  final List<Color> categoryColors = const [Color(0xFFFFF7ED), Color(0xFFFFFBEB), Color(0xFFFEF2F2), Color(0xFFFEFCE8), Color(0xFFF0FDF4), Color(0xFFFFEDD4), Color(0xFFFFE2E2), Color(0xFFFEF9C2)];

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: "category_section",
      container: true,
      explicitChildNodes: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 10),
            child: Semantics(
              label: "section_title",
              value: data.title ?? "Shop by Category",
              container: true,
              excludeSemantics: true,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    data.title ?? "Shop by Category",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: context.colors.onSurface),
                  ),
                  if (data.viewAllButton ?? false)
                    MaterialButton(
                      onPressed: () => viewAllButtonClick(),
                      minWidth: 0,
                      visualDensity: VisualDensity.compact,
                      highlightColor: Colors.transparent,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "View All",
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: context.colors.primary),
                          ),
                          const SizedBox(width: 4),
                          Icon(Icons.arrow_forward_ios, size: 12, color: context.colors.primary),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: categories.length <= 4 ? 92 : 206,
            child: GridView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: categories.length <= 4 ? 1 : 2, // Two rows if more than 4
                crossAxisSpacing: 15,
                mainAxisSpacing: 12,
                mainAxisExtent: 80,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return MaterialButton(
                  onPressed: () => onCategoryClick(category),
                  minWidth: 0,
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                  highlightColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  child: Column(
                    children: [
                      Container(
                        height: 64,
                        width: 64,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: categoryColors[index % categoryColors.length], borderRadius: const BorderRadius.all(Radius.circular(100))),
                        child: CacheNetworkImageHelper.getImage(category.icon ?? "", 48, 48, boxFit: BoxFit.contain, borderRadius: 100),
                      ),
                      const SizedBox(height: 5),
                      Flexible(
                        child: Text(
                          category.name ?? "",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: context.colors.onSurfaceVariant, height: 1),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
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
      appRouter.pushNamed(AppRoutes.browseProduct, extra: {"query": "&categoryId=${category.id}", "title": category.name});
    } else if (category is CategoryGroups) {
      appRouter.pushNamed(AppRoutes.subCategory, extra: {"categoryItems": category.categories, "categoryName": category.name});
    }
  }
}
