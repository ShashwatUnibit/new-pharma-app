import 'package:flutter/material.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/homePageLayout.model.dart';
import 'package:drHeals/data/models/homeReview.model.dart';

import '../../../core/routes/app_router.dart';
import '../../../core/routes/app_router_name.dart';

class HomeReviewCardComponent extends StatelessWidget {
  const HomeReviewCardComponent({super.key, required this.reviews, required this.data});

  final List<ReviewData> reviews;
  final HomePageLayoutData data;

  @override
  Widget build(BuildContext context) {
    if (reviews.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        SizedBox(
          height: 250,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: reviews.length,
            separatorBuilder: (context, index) => const SizedBox(width: 15),
            itemBuilder: (context, index) => _ReviewCard(review: reviews[index]),
          ),
        ),
      ],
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
    final colors = context.colors;
    return Container(
      width: context.widths * 0.7,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(AssetUtil.reviewIcon(), width: 20, height: 20, color: context.colors.primary),
          const SizedBox(height: 5),
          Text(
            review.title ?? "",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 120,
            child: Text(review.comment ?? "", style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant, height: 1.4)),
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              CircleAvatar(
                maxRadius: 15,
                backgroundColor: context.colors.outline,
                child: Text(
                  review.name?[0] ?? "U",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: context.colors.onPrimaryContainer),
                ),
              ),
              SizedBox(width: 5),
              Text(review.name ?? "Customer", style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}
