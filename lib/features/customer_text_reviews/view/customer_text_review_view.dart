import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/data/models/homeReview.model.dart';
import 'package:drHeals/features/customer_text_reviews/controller/customer_text_review_controller.dart';

class CustomerTextReviewView extends StatelessWidget {
  const CustomerTextReviewView({super.key, required this.reviews});

  final List<ReviewData> reviews;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerTextReviewController());
    
    // Initialize with passed reviews
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.init(reviews);
    });

    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: AppBarComponent().buildAppBar(title: "Customer Reviews"),
        body: Obx(() {
          final state = controller.state;
          if (state.reviews.isEmpty) {
            return const Center(child: Text("No reviews found"));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: state.reviews.length,
            separatorBuilder: (context, index) => Divider(height: 30, color: context.colors.outlineVariant.withValues(alpha: 0.5)),
            itemBuilder: (context, index) {
              final review = state.reviews[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        review.name ?? "Anonymous",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Row(
                        children: List.generate(5, (index) => Icon(Icons.star, size: 16, color: context.colors.secondary)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    review.title ?? "",
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    review.comment ?? "",
                    style: TextStyle(fontSize: 14, color: context.colors.onSurfaceVariant, height: 1.4),
                  ),
                ],
              );
            },
          );
        }),
      ),
    );
  }
}
