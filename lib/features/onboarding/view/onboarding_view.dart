import 'package:get/get.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/features/onboarding/controller/onboarding_controller.dart';
import 'package:flutter/material.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());
    final onboardingPages = controller.getOnboardingPages();

    return Scaffold(
      backgroundColor: context.colors.primaryContainer,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Obx(() => !controller.isLastPage
                ? _buildSkipButton(context, controller)
                : const SizedBox(height: 25)),
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: (index) {
                  controller.setPage(index);
                },
                itemCount: onboardingPages.length,
                itemBuilder: (context, index) {
                  final page = onboardingPages[index];
                  return _buildOnboardingSection(
                    context,
                    page.image,
                    page.title,
                    page.subtitle,
                  );
                },
              ),
            ),
            Obx(() => _buildPageIndicator(context, controller.currentIndex, onboardingPages.length)),
            Obx(() => _buildNavigationButtons(context, controller)),
          ],
        ),
      ),
    );
  }

  Widget _buildSkipButton(
    BuildContext context,
    OnBoardingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: GestureDetector(
        onTap: controller.skipOnboarding,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Skip", style: context.textStyles.titleMedium),
            const SizedBox(width: 5),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 13,
              color: context.colors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicator(
    BuildContext context,
    int currentPage,
    int totalPages,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        totalPages,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: index == currentPage ? 32 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: index == currentPage
                ? context.colors.primary
                : context.colors.outline,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationButtons(
    BuildContext context,
    OnBoardingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          // if (controller.canGoBack) ...[
          //   Expanded(
          //     child: MainButton(
          //       text: "Previous",
          //       onPressed: () => controller.goToPreviousPage(),
          //       buttonColor: context.colors.onSurfaceVariant.withValues(
          //         alpha: 0.15,
          //       ),
          //       onButtonColor: context.colors.onSurface,
          //     ),
          //   ),
          //   const SizedBox(width: 15),
          // ],
          Expanded(
            child: MainButton(
              text: controller.isLastPage ? "Get Started" : "Continue",
              onPressed: () => controller.goToNextPage(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOnboardingSection(
    BuildContext context,
    String image,
    String title,
    String subtitle,
  ) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 120, width: 120),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: context.textStyles.titleLarge,
          ),
          const SizedBox(height: 20),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: context.textStyles.titleMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
