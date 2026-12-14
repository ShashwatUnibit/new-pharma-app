import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/features/allArticles/controller/allArticles.controller.dart';
import '../../../data/models/article.model.dart';

class AllArticlesView extends StatelessWidget {
  AllArticlesView({super.key});

  final AllArticlesController controller = AllArticlesController();

  @override
  Widget build(BuildContext context) {
    controller.fetchArticles();
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Obx(() {
          if (controller.isLoading.value && controller.allArticles.isEmpty) {
            return Center(child: LoadingPage.listLoading());
          }
          return Column(
            children: [
              // Premium Header with Gradient and Search
              _buildHeader(context),

              _buildCategoryFilters(context),

              Flexible(
                child: LazyLoadScrollView(
                  onEndOfPage: () => controller.onScrollEnd(),
                  isLoading: controller.isLoading.value,
                  child: CustomScrollView(
                    slivers: [
                      // Featured Articles
                      if (controller.featuredArticles.isNotEmpty) ...[
                        SliverPadding(
                          padding: const EdgeInsets.only(left: 20, right: 20, top: 12, bottom: 5),
                          sliver: SliverToBoxAdapter(
                            child: Row(
                              children: [
                                Container(
                                  width: 4,
                                  height: 20,
                                  decoration: BoxDecoration(color: context.colors.primary, borderRadius: BorderRadius.circular(2)),
                                ),
                                const SizedBox(width: 8),
                                Text("Featured Articles", style: context.textStyles.titleLarge?.copyWith(fontWeight: FontWeight.bold, fontSize: 18)),
                              ],
                            ),
                          ),
                        ),
                        SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) => _ArticleListItem(article: controller.featuredArticles[index], isFeatured: true),
                            childCount: controller.featuredArticles.length,
                          ),
                        ),
                      ],

                      // All Articles Section Header
                      if (controller.allArticles.length > 2)
                        SliverPadding(
                          padding: const EdgeInsets.only(left: 20, right: 20, top: 15, bottom: 5),
                          sliver: SliverToBoxAdapter(
                            child: Text(
                              "All Articles",
                              style: context.textStyles.titleLarge?.copyWith(fontWeight: FontWeight.bold, fontSize: 18, color: const Color(0xFF334155)),
                            ),
                          ),
                        ),

                      // All Articles List
                      SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) => _ArticleListItem(article: controller.otherArticles[index]), childCount: controller.otherArticles.length),
                      ),

                      if (controller.isLoading.value && controller.allArticles.isNotEmpty)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Center(child: LoadingPage.listLoading()),
                          ),
                        ),

                      const SliverToBoxAdapter(child: SizedBox(height: 40)),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 10, left: 20, right: 20, bottom: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0000A2),
            const Color(0xFF0D9488), // Teal accent
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => appRouter.pop(),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                padding: EdgeInsets.zero,
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(EdgeInsets.zero),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                  maximumSize: WidgetStatePropertyAll(Size(25, 25)),
                ),
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Health Articles",
                    style: context.textStyles.headlineSmall?.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "Expert medical insights",
                    style: context.textStyles.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.8), fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Search Bar
          Container(
            height: 45,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: TextField(
              onChanged: controller.updateSearchQuery,
              decoration: InputDecoration(
                hintText: "Search articles, topics, authors...",
                hintStyle: context.textStyles.bodyMedium?.copyWith(color: Colors.grey.shade400),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilters(BuildContext context) {
    return Container(
      height: 50,
      margin: const EdgeInsets.only(top: 5),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: controller.categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = controller.categories[index];
          final isSelected = controller.selectedCategory.value == category;

          return ActionChip(
            label: Text(category),
            onPressed: () => controller.updateCategory(category),
            backgroundColor: isSelected ? context.colors.primary : Colors.white,
            labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.grey.shade600, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: isSelected ? Colors.transparent : Colors.grey.shade200),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            elevation: 0,
            pressElevation: 0,
          );
        },
      ),
    );
  }
}

class _ArticleListItem extends StatelessWidget {
  const _ArticleListItem({required this.article, this.isFeatured = false});

  final ArticleData article;
  final bool isFeatured;

  String _formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return "Recent";
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('dd MMM yyyy').format(date);
    } catch (_) {
      return "Recent";
    }
  }

  @override
  Widget build(BuildContext context) {
    final String imageUrl =
        article.images?[0] ?? article.imagesAndMedia?.thumbnailImage ?? (article.imagesAndMedia?.images?.isNotEmpty == true ? (article.imagesAndMedia?.images?.first.url ?? "") : "");

    return GestureDetector(
      onTap: () {
        appRouter.pushNamed(AppRoutes.articleDetails, extra: {'articleId': article.sId, 'title': article.title});
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isFeatured ? const Color(0xFFF0FDFA) : Colors.white, // Light teal for featured
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade100),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Article Image with Category Badge
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: CacheNetworkImageHelper.getImage(imageUrl, 100, 100, boxFit: BoxFit.cover),
                ),
                if (isFeatured && article.category != null)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1B4B), // Dark navy
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        article.category!,
                        style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            // Article Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isFeatured && article.category != null)
                    Text(
                      article.category!,
                      style: TextStyle(color: context.colors.primary, fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    article.title ?? "Healthcare Article",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: const Color(0xFF1E293B), fontSize: 15),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.person_outline, size: 14, color: Colors.grey.shade500),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          article.writtenBy ?? "Pharma Editor",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.calendar_month_outlined, size: 14, color: Colors.grey.shade500),
                      const SizedBox(width: 4),
                      Text(_formatDate(article.updatedAt), style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
                      const SizedBox(width: 12),
                      Icon(Icons.access_time, size: 14, color: Colors.grey.shade500),
                      const SizedBox(width: 4),
                      Text(article.readingTime ?? "5 min read", style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
