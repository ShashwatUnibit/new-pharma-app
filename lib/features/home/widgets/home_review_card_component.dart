import 'package:drHeals/core/design_system/section_header.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/homePageLayout.model.dart';
import 'package:drHeals/data/models/homeReview.model.dart';
import 'package:drHeals/features/home/widgets/card_row.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/routes/app_router.dart';
import '../../../core/routes/app_router_name.dart';

class HomeReviewCardComponent extends StatelessWidget {
  const HomeReviewCardComponent({super.key, required this.reviews, required this.data});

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
          SectionHeader(data.title ?? "Customer Reviews", onViewAll: onViewAllClick),
          CardRow(children: [for (final review in reviews) _ReviewCard(review: review)]),
        ],
      ),
    );
  }

  void onViewAllClick() {
    appRouter.pushNamed(AppRoutes.customerTextReviews, extra: {'reviews': reviews});
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.review});

  final ReviewData review;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textStyles;
    return HomeCard(
      width: 280,
      padding: const EdgeInsets.fromLTRB(13, 9, 13, 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: SizedBox(
              height: 26,
              child: OverflowBox(
                maxHeight: 48,
                alignment: Alignment.topLeft,
                child: Text(
                  '“',
                  textScaler: TextScaler.noScaling,
                  style: text.displayMedium?.copyWith(
                    fontSize: 36,
                    height: 0.83,
                    letterSpacing: 0,
                    color: colors.primary,
                  ),
                ),
              ),
            ),
          ),
          Text(review.title ?? "", maxLines: 2, overflow: TextOverflow.ellipsis, style: text.titleSmall),
          const SizedBox(height: 4),
          Text(
            review.comment ?? "",
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const Spacer(),
          const SizedBox(height: 10),
          Row(
            children: [
              // The API sends no rating: always five stars, as in the design and on the reviews page.
              for (var star = 0; star < 5; star++)
                Icon(Symbols.star_rounded, size: AppSizes.iconS, fill: 1, color: colors.rating),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Text(
                  review.name ?? "Customer",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
