import 'package:drHeals/core/design_system/section_header.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/article.model.dart';
import 'package:drHeals/data/models/homePageLayout.model.dart';
import 'package:drHeals/features/home/widgets/card_row.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/routes/app_router.dart';
import '../../../core/routes/app_router_name.dart';

class ArticleCardComponent extends StatelessWidget {
  const ArticleCardComponent({super.key, required this.data, required this.articles});

  final HomePageLayoutData data;
  final List<ArticleData> articles;

  @override
  Widget build(BuildContext context) {
    if (articles.isEmpty) return const SizedBox.shrink();

    final colors = context.appColors;
    final tints = [colors.infoContainer, colors.warningContainer, colors.successContainer];
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sectionGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(data.title ?? "Articles & Insights", onViewAll: viewAllButtonClick),
          CardRow(
            children: [
              for (final (index, article) in articles.indexed)
                _ArticleCard(article: article, tint: tints[index % tints.length]),
            ],
          ),
        ],
      ),
    );
  }

  void viewAllButtonClick() {
    appRouter.pushNamed(AppRoutes.allArticles);
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({required this.article, required this.tint});

  final ArticleData article;

  /// Behind the book icon when the article has no image.
  final Color tint;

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
    final colors = context.appColors;
    final text = context.textStyles;
    final String imageUrl =
        article.images?.firstOrNull ??
        article.imagesAndMedia?.thumbnailImage ??
        article.imagesAndMedia?.images?.firstOrNull?.url ??
        "";
    final String title = article.title ?? "Healthcare Update";
    final String author = article.writtenBy ?? "Pharma Editor";
    final String category = article.category ?? "";

    return GestureDetector(
      onTap: () {
        appRouter.pushNamed(AppRoutes.articleDetails, extra: {'articleId': article.sId, 'title': article.title});
      },
      child: HomeCard(
        width: 250,
        padding: const EdgeInsets.fromLTRB(9, 9, 9, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imageUrl.isEmpty)
              Container(
                width: double.infinity,
                height: 104,
                decoration: BoxDecoration(color: tint, borderRadius: AppRadius.smAll),
                child: Icon(Symbols.menu_book_rounded, size: 40, color: colors.onSurface),
              )
            else
              CacheNetworkImageHelper.getImage(imageUrl, 104, double.infinity, borderRadius: AppRadius.sm),
            const SizedBox(height: 13),
            if (category.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Text(
                  category,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySmall?.copyWith(fontWeight: FontWeight.w600, color: colors.primary),
                ),
              ),
            Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: text.titleSmall),
            const SizedBox(height: 3),
            Text(
              '$author · ${_formatDate(article.updatedAt)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
