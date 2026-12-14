import 'package:get/get.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/core/widgets/review_widget.dart';
import 'package:drHeals/features/all_reviews/controller/all_review_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scroll_shadow/flutter_scroll_shadow.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';

class AllReviewView extends StatelessWidget {
  const AllReviewView({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllReviewController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.productId != id) {
        controller.init(id);
      }
    });

    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: AppBarComponent().buildAppBar(title: "All Reviews"),
        body: ScrollShadow(
          color: context.colors.outline,
          child: Obx(() {
            final state = controller.state;
            return LazyLoadScrollView(
              onEndOfPage: controller.onScrollEnd,
              isLoading: state.isLoading,
              child: ListView(
                children: [
                  ListView.separated(
                    shrinkWrap: true,
                    primary: false,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    itemCount: state.reviews.length,
                    separatorBuilder: (context, index) => Divider(height: 20, color: context.colors.outlineVariant.withValues(alpha: 0.5)),
                    itemBuilder: (context, index) {
                      final review = state.reviews[index];
                      return ReviewComponent(
                        userName: review.userId?.name ?? "Anonymous",
                        rating: (review.rating ?? 0).toInt(),
                        reviewText: review.comment ?? "",
                        imageUrl: review.imageUrls ?? "",
                        date: review.createdAt ?? "",
                      );
                    },
                  ),
                  Visibility(
                    visible: state.isLoading,
                    child: Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: LoadingPage.listLoading()),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
