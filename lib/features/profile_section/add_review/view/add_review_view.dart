import 'dart:io';
import 'package:get/get.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/core/widgets/custom_text_field.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/features/profile_section/add_review/controller/add_review_controller.dart';
import 'package:flutter/material.dart';

class AddReviewView extends StatelessWidget {
  AddReviewView({super.key, required this.itemId});

  final String itemId;
  final AddReviewController controller = Get.put(AddReviewController());

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.initialize(itemId);
    });

    final colors = context.colors;
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: context.colors.surface,
        appBar: AppBarComponent().buildAppBar(title: "Add Review"),
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          children: [
            // STAR RATING
            const Text("Your Rating", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  final isFilled = (index + 1) <= controller.rating.value;
                  return GestureDetector(
                    onTap: () => controller.setRating(index + 1),
                    child: Icon(isFilled ? Icons.star : Icons.star_border, size: 40, color: isFilled ? Colors.amber : colors.outlineVariant),
                  );
                }),
              );
            }),
            const SizedBox(height: 25),

            // MESSAGE INPUT
            const Text("Your Review", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            CustomTextField(hintText: "Write us a review", controller: controller.reviewController, maxLines: 5, maxLength: 300),
            const SizedBox(height: 10),

            // IMAGE UPLOADER
            const Text("Upload Images", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Center(
              child: Obx(() {
                return GestureDetector(
                  onTap: controller.pickImage,
                  child: controller.image.value?.path.isNotEmpty == true
                      ? Stack(
                          children: [
                            Container(
                              width: 150,
                              height: 150,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: colors.outline),
                                image: DecorationImage(image: FileImage(controller.image.value!), fit: BoxFit.contain),
                              ),
                            ),
                            Positioned(
                              top: 5,
                              right: 5,
                              child: GestureDetector(
                                onTap: () => controller.removeImage(),
                                child: Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(color: colors.surfaceTint, shape: BoxShape.circle),
                                  child: Icon(Icons.close, color: colors.onPrimary, size: 18),
                                ),
                              ),
                            ),
                          ],
                        )
                      : Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: colors.outline),
                          ),
                          child: Icon(Icons.add_a_photo, color: colors.onSurfaceVariant, size: 35),
                        ),
                );
              }),
            ),

            const SizedBox(height: 35),

            // SUBMIT BUTTON
            MainButton(text: "Submit Review", onPressed: () => controller.submitReview()),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
