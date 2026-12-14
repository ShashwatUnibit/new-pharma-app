import 'package:get/get.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/features/onboarding/data/onboarding_page_data.dart';
import 'package:flutter/material.dart';

class OnBoardingController extends GetxController {
  final _currentIndex = 0.obs;
  int get currentIndex => _currentIndex.value;
  set currentIndex(int value) => _currentIndex.value = value;

  final PageController pageController = PageController();

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  List<OnboardingPageData> getOnboardingPages() {
    return [
      OnboardingPageData(
        image: AssetUtil.onBoarding1(),
        title: "Trusted Medicines",
        subtitle: "Access to 100% genuine medicines from verified pharmacies",
      ),
      OnboardingPageData(
        image: AssetUtil.onBoarding2(),
        title: "Safe & Secure",
        subtitle: "Your health data is protected with medical-grade security",
      ),
      OnboardingPageData(
        image: AssetUtil.onBoarding3(),
        title: "Fast Delivery",
        subtitle: "Get your medicines delivered to your doorstep quickly",
      ),
      OnboardingPageData(
        image: AssetUtil.onBoarding4(),
        title: "24/7 Available",
        subtitle: "Order anytime, anywhere. We're always here for you",
      ),
    ];
  }

  int get totalPages => getOnboardingPages().length;

  void goToNextPage() {
    if (currentIndex < totalPages - 1) {
      _animateToPage(currentIndex + 1);
    } else {
      _completeOnboarding();
    }
  }

  void goToPreviousPage() {
    if (currentIndex > 0) {
      _animateToPage(currentIndex - 1);
    }
  }

  void setPage(int pageIndex) {
    currentIndex = pageIndex;
  }

  void skipOnboarding() {
    _completeOnboarding();
  }

  bool get isLastPage => currentIndex == totalPages - 1;

  bool get canGoBack => currentIndex > 0;

  void _animateToPage(int page) {
    try {
      currentIndex = page;
      if (pageController.hasClients) {
        pageController.animateToPage(
          page,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    } catch (e) {
      debugPrint("Error animating to page: $e");
    }
  }

  void _completeOnboarding() {
    appRouter.goNamed(AppRoutes.login);
  }
}
