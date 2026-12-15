import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/data/models/cart.model.dart';
import 'package:drHeals/features/all_reviews/view/all_review_view.dart';
import 'package:drHeals/features/customer_text_reviews/view/customer_text_review_view.dart';
import 'package:drHeals/features/customer_video_reviews/view/customer_video_review_view.dart';
import 'package:drHeals/features/login/view/login_view.dart';
import 'package:drHeals/features/onboarding/presentation/view/onboarding_screen.dart';
import 'package:drHeals/features/otp/view/otp_view.dart';
import 'package:drHeals/features/profile_section/add_review/view/add_review_view.dart';
import 'package:drHeals/features/profile_section/help_and_support/view/help_and_support_view.dart';
import 'package:drHeals/features/profile_section/my_addresses/view/my_addresses_view.dart';
import 'package:drHeals/features/profile_section/my_profile/view/my_profile_view.dart';
import 'package:drHeals/features/profile_section/profile_menu/view/profile_menu_view.dart';
import 'package:drHeals/features/profile_section/referAndEarn/view/referAndEarn.view.dart';
import 'package:drHeals/features/profile_section/wallet/view/wallet_view.dart';
import 'package:drHeals/features/search/view/search_view.dart';
import 'package:drHeals/features/splash/presentation/view/force_update_screen.dart';
import 'package:drHeals/features/splash/presentation/view/maintenance_screen.dart';
import 'package:drHeals/features/splash/presentation/view/splash_screen.dart';
import 'package:drHeals/features/store_section/browse/view/browse_view.dart';
import 'package:drHeals/features/store_section/cart/view/cart_view.dart';
import 'package:drHeals/features/categories/view/category.view.dart';
import 'package:drHeals/features/store_section/checkout/view/checkout_view.dart';
import 'package:drHeals/features/store_section/product_details/view/product_details_view.dart';
import 'package:drHeals/features/home/view/home_view.dart';
import 'package:drHeals/features/store_section/sub_category/view/sub_category_view.dart';
import 'package:drHeals/features/store_section/wishList/view/wish_list_view.dart';
import 'package:drHeals/core/widgets/web_view_view.dart';
import 'package:drHeals/features/store_section/order_confirmation/view/order_confirmation_view.dart';
import 'package:drHeals/features/prescription/view/uploadPrescription.view.dart';
import 'package:drHeals/features/addDetails/view/addDetails.view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/category.model.dart';
import 'package:drHeals/features/allArticles/view/allArticles.view.dart';
import '../../features/profile_section/myOrders/view/myOrders.view.dart';
import '../../features/profile_section/orderDetails/view/orderDetails.view.dart';
import '../../features/profile_section/profile_menu/widgets/privacyPolicy.dart';
import '../../features/profile_section/profile_menu/widgets/returnAndRefundPolicy.dart';
import '../../features/profile_section/profile_menu/widgets/shippingPolicy.dart';
import 'package:drHeals/features/profile_section/profile_menu/widgets/termsAndConditions.dart';
import 'package:drHeals/features/articleView/view/article.view.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: '/splash',
  debugLogDiagnostics: true,
  routes: [
    GoRoute(name: AppRoutes.splash, path: '/${AppRoutes.splash}', builder: (context, state) => const SplashScreen()),
    GoRoute(name: AppRoutes.maintenance, path: '/${AppRoutes.maintenance}', builder: (context, state) => const MaintenanceScreen()),
    GoRoute(name: AppRoutes.forceUpdate, path: '/${AppRoutes.forceUpdate}', builder: (context, state) => const ForceUpdateScreen()),
    GoRoute(name: AppRoutes.onBoarding, path: '/${AppRoutes.onBoarding}', builder: (context, state) => const OnboardingScreen()),
    GoRoute(name: AppRoutes.login, path: '/${AppRoutes.login}', builder: (context, state) => const LoginView()),
    GoRoute(
      name: AppRoutes.otp,
      path: '/${AppRoutes.otp}',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        String mobile = args["mobile"] ?? "";
        String otpId = args["otpId"] ?? "";
        String context = args["context"] ?? "";
        return OTPView(mobile: mobile, otpId: otpId, contextProcess: context);
      },
    ),
    GoRoute(path: '/${AppRoutes.addDetails}', name: AppRoutes.addDetails, builder: (context, state) => const AddDetailsView()),
    // Profile Section
    GoRoute(path: '/${AppRoutes.profileMenu}', name: AppRoutes.profileMenu, builder: (context, state) => const ProfileMenuView()),
    GoRoute(path: '/${AppRoutes.myProfile}', name: AppRoutes.myProfile, builder: (context, state) => const MyProfileView()),
    GoRoute(path: '/${AppRoutes.myAddresses}', name: AppRoutes.myAddresses, builder: (context, state) => const MyAddressesView()),
    GoRoute(path: '/${AppRoutes.myOrders}', name: AppRoutes.myOrders, builder: (context, state) => MyOrdersView()),
    GoRoute(path: '/${AppRoutes.helpAndSupport}', name: AppRoutes.helpAndSupport, builder: (context, state) => const HelpAndSupportView()),
    GoRoute(
      path: '/${AppRoutes.orderDetails}',
      name: AppRoutes.orderDetails,
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        String orderId = args["orderId"];
        return OrderDetailsView(orderId: orderId);
      },
    ),
    GoRoute(
      path: '/${AppRoutes.addReview}',
      name: AppRoutes.addReview,
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        String itemId = args["itemId"];

        return AddReviewView(itemId: itemId);
      },
    ),
    GoRoute(path: '/${AppRoutes.wallet}', name: AppRoutes.wallet, builder: (context, state) => WalletView()),
    // All Reviews
    GoRoute(
      name: AppRoutes.customerTextReviews,
      path: '/${AppRoutes.customerTextReviews}',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        return CustomerTextReviewView(reviews: args['reviews'] ?? []);
      },
    ),
    GoRoute(
      name: AppRoutes.customerVideoReviews,
      path: '/${AppRoutes.customerVideoReviews}',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        return CustomerVideoReviewView(reviews: args['reviews'] ?? []);
      },
    ),
    GoRoute(
      name: AppRoutes.allReviews,
      path: '/${AppRoutes.allReviews}',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        String id = args["id"];

        return AllReviewView(id: id);
      },
    ),
    // Store Section
    GoRoute(name: AppRoutes.home, path: '/${AppRoutes.home}', builder: (context, state) => HomeView()),
    GoRoute(
      name: AppRoutes.category,
      path: '/${AppRoutes.category}',
      builder: (context, state) {
        if (state.extra is List<BaseCategoryItem>) {
          return AllCategoriesView(categoryItems: state.extra as List<BaseCategoryItem>);
        }
        return const Scaffold(body: Center(child: Text("Invalid Category Data")));
      },
    ),
    GoRoute(
      name: AppRoutes.subCategory,
      path: '/${AppRoutes.subCategory}',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        return SubCategoryView(categoryItems: args['categoryItems'] ?? [], categoryName: args['categoryName'] ?? "Sub Categories");
      },
    ),

    GoRoute(
      name: AppRoutes.allArticles,
      path: '/${AppRoutes.allArticles}',
      builder: (context, state) {
        return AllArticlesView();
      },
    ),
    GoRoute(
      name: AppRoutes.articleDetails,
      path: '/${AppRoutes.articleDetails}',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>?;
        return ArticleView(articleId: args?['articleId']);
      },
    ),

    GoRoute(
      name: AppRoutes.browseProduct,
      path: '/${AppRoutes.browseProduct}',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>?;
        String query = args?['query'] ?? '';
        if (args != null && args['categoryId'] != null) {
          query = "&categoryId=${args['categoryId']}";
        }
        return BrowseView(title: args?['title'] ?? 'Browse Products', query: query);
      },
    ),
    GoRoute(
      path: '/${AppRoutes.productDetails}',
      name: AppRoutes.productDetails,
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        return ProductDetailsView(productId: args['productId']);
      },
    ),
    GoRoute(
      path: '/${AppRoutes.cart}',
      name: AppRoutes.cart,
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>?;
        return CartView(addedByAdmin: args?['addedByAdmin'] ?? false);
      },
    ),
    GoRoute(
      path: '/${AppRoutes.wishList}',
      name: AppRoutes.wishList,
      builder: (context, state) {
        final extras = state.extra as Map<String, dynamic>?;
        bool fromProfile = extras?['fromProfile'] ?? false;
        return WishListView(fromProfile: fromProfile);
      },
    ),
    GoRoute(
      path: '/${AppRoutes.referralList}',
      name: AppRoutes.referralList,
      builder: (context, state) {
        return ReferAndEarnView();
      },
    ),
    GoRoute(
      path: '/${AppRoutes.checkout}',
      name: AppRoutes.checkout,
      builder: (context, state) {
        final extras = state.extra as Map<String, dynamic>;
        List<CartData> cartItems = [];
        String? productId;
        int? quantity;
        if (extras.containsKey('cartItems') && extras['cartItems'] is List<CartData>) {
          cartItems = extras['cartItems'] as List<CartData>;
        }
        if (extras.containsKey('productId') && extras['productId'] is String) {
          productId = extras['productId'] as String;
        }
        if (extras.containsKey('quantity') && extras['quantity'] is int) {
          quantity = extras['quantity'] as int;
        }
        return CheckoutView(cartItems: cartItems, productId: productId, quantity: quantity);
      },
    ),

    // Search
    GoRoute(name: AppRoutes.search, path: '/${AppRoutes.search}', builder: (context, state) => SearchView()),
    GoRoute(
      name: AppRoutes.webView,
      path: '/${AppRoutes.webView}',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        return WebViewView(url: args['url'], title: args['title']);
      },
    ),
    GoRoute(path: '/${AppRoutes.uploadPrescription}', name: AppRoutes.uploadPrescription, builder: (context, state) => UploadPrescriptionView()),
    GoRoute(
      path: '/${AppRoutes.orderConfirmation}',
      name: AppRoutes.orderConfirmation,
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        String orderId = args["orderId"] ?? "";
        String deliveryTime = args["deliveryTime"] ?? "";
        return OrderConfirmationView(orderId: orderId, deliveryTime: deliveryTime);
      },
    ),
    GoRoute(
      path: '/${AppRoutes.termsAndConditions}',
      name: AppRoutes.termsAndConditions,
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        String termsAndConditions = args["termsAndConditions"] ?? "";
        return TermsAndConditionsView(termsAndConditions: termsAndConditions);
      },
    ),
    GoRoute(
      path: '/${AppRoutes.privacyPolicy}',
      name: AppRoutes.privacyPolicy,
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        String privacyPolicy = args["privacyPolicy"] ?? "";
        return PrivacyPolicyView(privacyPolicy: privacyPolicy);
      },
    ),
    GoRoute(
      path: '/${AppRoutes.shippingPolicy}',
      name: AppRoutes.shippingPolicy,
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        String refundPolicy = args["refundPolicy"] ?? "";
        return ShippingPolicyView(refundPolicy: refundPolicy);
      },
    ),
    GoRoute(
      path: '/${AppRoutes.returnAndRefundPolicy}',
      name: AppRoutes.returnAndRefundPolicy,
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        String returnPolicy = args["returnPolicy"] ?? "";
        return ReturnAndRefundPolicyView(returnPolicy: returnPolicy);
      },
    ),
  ],
);
