import 'package:drHeals/core/design_system/section_header.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/homePageLayout.model.dart';
import 'package:drHeals/data/models/homeReview.model.dart';
import 'package:drHeals/features/home/widgets/card_row.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/routes/app_router.dart';
import '../../../core/routes/app_router_name.dart';

class HomeReviewVideoCardComponent extends StatelessWidget {
  const HomeReviewVideoCardComponent({super.key, required this.reviews, required this.data});

  final List<ReviewData> reviews;
  final HomePageLayoutData data;

  @override
  Widget build(BuildContext context) {
    if (reviews.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sectionGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            data.title ?? "Video Testimonials",
            onViewAll: data.viewAllButton ?? false ? onViewAllClick : null,
          ),
          CardRow(children: [for (final review in reviews) _VideoReviewCard(review: review)]),
        ],
      ),
    );
  }

  void onViewAllClick() {
    appRouter.pushNamed(AppRoutes.customerVideoReviews, extra: {'reviews': reviews});
  }
}

class _VideoReviewCard extends StatelessWidget {
  const _VideoReviewCard({required this.review});

  static const double _width = 200;
  static const double _height = 118;

  final ReviewData review;

  void _launchVideo() {
    if (review.url == null || review.url!.isEmpty) return;
    appRouter.pushNamed(AppRoutes.webView, extra: {'url': review.url, 'title': review.name ?? "Review Video"});
  }

  String _formatDuration(num duration) {
    final int totalSeconds = duration.toInt();
    final int minutes = totalSeconds ~/ 60;
    final int seconds = totalSeconds % 60;
    return "$minutes:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final name = review.name ?? "Customer";
    final duration = review.duration ?? 0;
    return Semantics(
      button: true,
      label: 'Play video, $name',
      excludeSemantics: true,
      child: GestureDetector(
        onTap: _launchVideo,
        child: SizedBox(
          width: _width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: _height,
                width: _width,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(color: colors.secondary, borderRadius: BorderRadius.circular(16)),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if ((review.thumbnailImage ?? '').isNotEmpty)
                      CacheNetworkImageHelper.getImage(review.thumbnailImage!, _height, _width),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(color: colors.surface, shape: BoxShape.circle),
                      child: Icon(Symbols.play_arrow_rounded, size: AppSizes.iconL, fill: 1, color: colors.primary),
                    ),
                    if (duration > 0)
                      Positioned(
                        right: 8,
                        bottom: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.6),
                            borderRadius: AppRadius.xsAll,
                          ),
                          child: Text(
                            _formatDuration(duration),
                            style: context.textStyles.labelSmall?.copyWith(letterSpacing: 0.2, color: Colors.white),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.s2),
              Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.textStyles.titleSmall),
            ],
          ),
        ),
      ),
    );
  }
}
