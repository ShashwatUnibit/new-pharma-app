import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/article.model.dart';
import 'package:drHeals/data/models/homePageLayout.model.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/routes/app_router_name.dart';

class ArticleCardComponent extends StatelessWidget {
  const ArticleCardComponent({super.key, required this.data, required this.articles});

  final HomePageLayoutData data;
  final List<ArticleData> articles;

  @override
  Widget build(BuildContext context) {
    if (articles.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 24, bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  data.title ?? "Articles & Insights",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: context.colors.onSurface),
                ),
              ),
              InkWell(
                onTap: () => viewAllButtonClick(),
                child: Text(
                  "View All",
                  style: context.textStyles.bodyMedium?.copyWith(color: context.colors.primary, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 310,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: articles.length,
            separatorBuilder: (context, index) => const SizedBox(width: 20),
            itemBuilder: (context, index) {
              final article = articles[index];
              return _ArticleCard(article: article);
            },
          ),
        ),
      ],
    );
  }

  void viewAllButtonClick() {
    appRouter.pushNamed(AppRoutes.allArticles);
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({required this.article});

  final ArticleData article;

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
    // Safe image URL extraction to prevent "Null check operator used on a null value"
    final String imageUrl =
        article.images?[0] ?? article.imagesAndMedia?.thumbnailImage ?? (article.imagesAndMedia?.images?.isNotEmpty == true ? (article.imagesAndMedia?.images?.first.url ?? "") : "");

    final String title = article.title ?? "Healthcare Update";
    final String author = article.writtenBy ?? "Pharma Editor";
    final String category = article.category ?? "";

    return GestureDetector(
      onTap: () {
        appRouter.pushNamed(AppRoutes.articleDetails, extra: {'articleId': article.sId, 'title': article.title});
      },
      child: Container(
        width: 280,
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: context.colors.outlineVariant.withValues(alpha: 0.5)),
          boxShadow: [BoxShadow(color: context.colors.shadow.withValues(alpha: 0.05), blurRadius: 15, offset: const Offset(0, 8))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section with Category Badge
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  child: CacheNetworkImageHelper.getImage(imageUrl, 180, double.infinity, boxFit: BoxFit.cover),
                ),
                if (category.isNotEmpty)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF334155).withValues(alpha: 0.9), // Dark slate badge
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        category,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500, letterSpacing: 0.2),
                      ),
                    ),
                  ),
              ],
            ),
            // Content Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF1E293B), // Navy blue
                      height: 1.3,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "By $author",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.bodyMedium?.copyWith(
                      color: const Color(0xFF64748B), // Slate grey
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.calendar_today_outlined, size: 14, color: context.colors.onSurfaceVariant.withValues(alpha: 0.6)),
                      const SizedBox(width: 8),
                      Text(
                        _formatDate(article.updatedAt),
                        style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant.withValues(alpha: 0.6), fontWeight: FontWeight.w600),
                      ),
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
