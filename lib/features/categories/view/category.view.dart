import 'package:flutter/material.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/category.model.dart';

class AllCategoriesView extends StatelessWidget {
  const AllCategoriesView({super.key, required this.categoryItems});

  final List<BaseCategoryItem> categoryItems;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: context.colors.surface,
        appBar: _buildAppBar(context),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildPromoBanner(context),
            const SizedBox(height: 20),
            ...categoryItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return _buildCategoryListItem(context, item, index);
            }),
            const SizedBox(height: 10),
            _buildNeedHelpSection(context),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: context.colors.primaryContainer,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: context.colors.onSurface),
        onPressed: () => appRouter.pop(),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "All Categories",
            style: context.textStyles.titleLarge?.copyWith(color: context.colors.onSurface, fontWeight: FontWeight.w700, fontSize: 18),
          ),
          Text(
            "${categoryItems.length} Categories",
            style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: AppTheme.promoBannerGradient),
        boxShadow: [BoxShadow(color: AppTheme.promoBannerGradient[1].withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Shop by Category",
            style: context.textStyles.headlineSmall?.copyWith(color: context.colors.onPrimary, fontWeight: FontWeight.w800, letterSpacing: -0.5),
          ),
          const SizedBox(height: 8),
          Text(
            "Browse through our wide range of healthcare and wellness products",
            style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onPrimary.withValues(alpha: 0.9), height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryListItem(BuildContext context, BaseCategoryItem item, int index) {
    final bgColor = AppTheme.categoryBackgrounds[index % AppTheme.categoryBackgrounds.length];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: context.colors.primaryContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.colors.outlineVariant, width: 1),
        boxShadow: [BoxShadow(color: context.colors.shadow.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => onCategoryClick(item),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(16)),
                  child: Center(child: CacheNetworkImageHelper.getImage(item.icon ?? "", 40, 40, boxFit: BoxFit.contain)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name ?? "",
                        style: context.textStyles.titleMedium?.copyWith(color: context.colors.onSurface, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.description ?? "Quality products for you",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.productCount != null ? _getProductCount(item) : "100+ products",
                        style: context.textStyles.bodySmall?.copyWith(
                          color: context.colors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, size: 16, color: context.colors.outline),
                const SizedBox(width: 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNeedHelpSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.colors.primaryContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.colors.outlineVariant, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Need Help?",
            style: context.textStyles.titleMedium?.copyWith(color: context.colors.onSurface, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text("Can't find what you're looking for? Our customer support team is here to help!", style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant, height: 1.5)),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                appRouter.pushNamed(AppRoutes.helpAndSupport);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.primary,
                foregroundColor: context.colors.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text("Contact Support", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  void onCategoryClick(BaseCategoryItem category) {
    if (category is Categories) {
      appRouter.pushNamed(AppRoutes.browseProduct, extra: {"query": "&categoryId=${category.id}", "title": category.name});
    } else if (category is CategoryGroups) {
      appRouter.pushNamed(AppRoutes.subCategory, extra: {"categoryItems": category.categories, "categoryName": category.name});
    }
  }

  String _getProductCount(BaseCategoryItem item) {
    if (item.productCount == null || item.productCount == 0) {
      return "";
    }
    return "${item.productCount} Products";
  }
}
