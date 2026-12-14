import 'package:drHeals/core/const/app.const.dart';

class UrlApi {
  static final String baseUrl = AppConst.baseUrl;

  // Auth
  static final String sendOTP = "$baseUrl/auth/otp-send";
  static final String login = "$baseUrl/auth/login";
  static final String autoLogin = "$baseUrl/auth/auto-login";
  static final String logout = "$baseUrl/dashboard/logout";

  // App Config
  static final String appConfig = "$baseUrl/data/setting";

  //Content
  static final String getFaqCategories = "$baseUrl/user/faq/categories";
  static final String getFaq = "$baseUrl/user/faq";

  // User
  static final String profile = "$baseUrl/user";
  static final String postProfilePic = "$baseUrl/upload/image";
  static final String chatProfile = "$baseUrl/user/message";

  // Home Page
  static final String searchHint = "$baseUrl/dashboard/search";
  static final String homeLayout = "$baseUrl/dashboard/layout";
  static final String homeData = "$baseUrl/dashboard/data";

  // Address
  static final String address = "$baseUrl/user/address";
  static final String defaultAddress = "$baseUrl/user/address/default";
  static final String shippingFee = "$baseUrl/orders/shipping-fee";

  //Address
  static final String uploadPrescription = "$baseUrl/prescription";
  static final String getPrescription = "$baseUrl/prescription";

  // Wallet
  static final String wallet = "$baseUrl/wallet";
  static final String walletTransactions = "$baseUrl/wallet/history";
  static final String addMoney = "$baseUrl/wallet/topup";
  static final String walletBanner = "$baseUrl/wallet/banner";

  // Product
  static final String getCategories = "$baseUrl/dashboard/category";
  static final String products = "$baseUrl/product";
  static final String recentSearch = "$baseUrl/product/recent-search";
  static final String relatedProducts = "$baseUrl/product/related";
  static final String wishList = "$baseUrl/product/wishlist";
  static final String addAllToCart = "$baseUrl/product/wishlist/to-cart";
  static final String estimateDeliveryTime = "$baseUrl/product/estimated-delivery";
  static final String getCategoriesFilter = "$baseUrl/product/category";

  //Prescription
  static final String clearPrescription = "$baseUrl/prescription";

  // Cart
  static final String cart = "$baseUrl/product/cart";
  static final String cartCount = "$baseUrl/product/cart/count";

  //Coupon
  static final String couponByProducts = "$baseUrl/product/coupons";
  static final String couponByCode = "$baseUrl/product/coupon";

  // Orders
  static final String orders = "$baseUrl/orders";
  static final String buyNow = "$baseUrl/orders/buy-now";

  // Image Upload
  static final String uploadImage = "$baseUrl/upload/image";
  static final String uploadVideo = "$baseUrl/upload/video";

  // Reviews
  static final String productReview = "$baseUrl/product/review";
  static final String myProductReview = "$baseUrl/product/review/my";

  //Referral
  static final String getReferralHistory = '$baseUrl/user/referral-details';
}
