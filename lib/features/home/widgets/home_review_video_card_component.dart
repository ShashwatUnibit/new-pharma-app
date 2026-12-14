import 'package:flutter/material.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/homePageLayout.model.dart';
import 'package:drHeals/data/models/homeReview.model.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/routes/app_router_name.dart';

class HomeReviewVideoCardComponent extends StatelessWidget {
  const HomeReviewVideoCardComponent({super.key, required this.reviews, required this.data});

  final List<ReviewData> reviews;
  final HomePageLayoutData data;

  @override
  Widget build(BuildContext context) {
    if (reviews.isEmpty) return const SizedBox.shrink();

    final double cardWidth = context.widths * 0.45;
    final double cardHeight = cardWidth * 16 / 9;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  data.title ?? "Video Testimonials",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: context.colors.onSurface),
                ),
              ),
              if (data.viewAllButton ?? false)
                MaterialButton(
                  onPressed: () => onViewAllClick(),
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
        SizedBox(
          height: cardHeight,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: reviews.length,
            separatorBuilder: (context, index) => const SizedBox(width: 15),
            itemBuilder: (context, index) => _VideoReviewCard(review: reviews[index]),
          ),
        ),
      ],
    );
  }

  void onViewAllClick() {
    appRouter.pushNamed(AppRoutes.customerVideoReviews, extra: {'reviews': reviews});
  }
}

class _VideoReviewCard extends StatelessWidget {
  const _VideoReviewCard({required this.review});

  final ReviewData review;

  void _launchVideo() {
    if (review.url == null || review.url!.isEmpty) return;
    appRouter.pushNamed(AppRoutes.webView, extra: {'url': review.url, 'title': review.name ?? "Review Video"});
  }

  String _formatDuration(num? duration) {
    if (duration == null || duration == 0) return "0:00";
    final int totalSeconds = duration.toInt();
    final int minutes = totalSeconds ~/ 60;
    final int seconds = totalSeconds % 60;
    return "$minutes:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final double cardWidth = context.widths * 0.45;
    final double cardHeight = cardWidth * 16 / 9;
    return GestureDetector(
      onTap: _launchVideo,
      child: Container(
        width: cardWidth,
        height: cardHeight,
        decoration: BoxDecoration(
          color: context.colors.primaryContainer,
          borderRadius: BorderRadius.circular(16),
          // boxShadow: [BoxShadow(color: context.colors.shadow.withValues(alpha: 0.1), blurRadius: 8, offset: const Offset(0, 4))],
        ),
        child: Stack(
          children: [
            // ---------- Thumbnail ----------
            Stack(
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(16),
                    child: CacheNetworkImageHelper.getImage(review.thumbnailImage ?? "", cardHeight, cardWidth, boxFit: BoxFit.cover),
                  ),
                ),
                if (review.thumbnailImage == null) Container(color: Colors.black.withValues(alpha: 0.3)),
                if (review.thumbnailImage != null)
                  Container(
                    decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.3), borderRadius: BorderRadius.all(Radius.circular(16))),
                  ),
              ],
            ),

            // ---------- Play Button ----------
            Center(
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: context.colors.onPrimary,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 4, offset: const Offset(0, 2))],
                ),
                child: Icon(Icons.play_arrow, color: context.colors.primary, size: 30),
              ),
            ),

            // ---------- Duration ----------
            if (review.duration != null && review.duration! > 0)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(20)),
                  child: Text(
                    _formatDuration(review.duration),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 11),
                  ),
                ),
              ),

            // ---------- Author Name ----------
            Positioned(
              bottom: 12,
              left: 12,
              right: 12,
              child: Text(
                review.name ?? "Customer",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
