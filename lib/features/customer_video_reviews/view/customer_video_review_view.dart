import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/data/models/homeReview.model.dart';
import 'package:drHeals/features/customer_video_reviews/controller/customer_video_review_controller.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/routes/app_router_name.dart';

class CustomerVideoReviewView extends StatelessWidget {
  const CustomerVideoReviewView({super.key, required this.reviews});

  final List<ReviewData> reviews;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerVideoReviewController());
    
    // Initialize with passed reviews
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.init(reviews);
    });

    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: AppBarComponent().buildAppBar(title: "Video Testimonials"),
        body: Obx(() {
          final state = controller.state;
          if (state.reviews.isEmpty) {
            return const Center(child: Text("No testimonials found"));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(20),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 9 / 16,
            ),
            itemCount: state.reviews.length,
            itemBuilder: (context, index) {
              final review = state.reviews[index];
              return _VideoReviewGridItem(review: review);
            },
          );
        }),
      ),
    );
  }
}

class _VideoReviewGridItem extends StatelessWidget {
  const _VideoReviewGridItem({required this.review});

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
    return GestureDetector(
      onTap: _launchVideo,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: context.colors.primaryContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            // ---------- Thumbnail ----------
            Stack(
              fit: StackFit.expand,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(16),
                    child: CacheNetworkImageHelper.getImage(review.thumbnailImage ?? "", double.infinity, double.infinity, boxFit: BoxFit.contain),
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
