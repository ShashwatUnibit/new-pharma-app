# Screen checklist: one PNG = one state of one page

Work from top to bottom. One page (all its states) per task. How to do it: `IMPLEMENTATION_PLAN.md` §2 and §4.
PNG path: `docs/ai/mockups/<file>`. Tick a state only when it is in the app and was compared with its PNG.

## 1. Auth

**Page:** `lib/features/splash/presentation/view/splash_screen.dart`
- [x] `01-Auth-01-A6-1-Splash.png`
- [x] `01-Auth-02-A6-1-Splash-slow-network.png`
- [x] `01-Auth-03-A6-1-Splash-config-failed.png`

**Page:** `lib/features/splash/presentation/view/maintenance_screen.dart`
- [x] `01-Auth-04-A5-Maintenance.png`

**Page:** `lib/features/splash/presentation/view/force_update_screen.dart`
- [x] `01-Auth-05-A5-Force-update.png`

**Page:** `lib/features/onboarding/presentation/view/onboarding_screen.dart`
- [x] `01-Auth-06-A6-2-Onboarding-1-4.png`
- [x] `01-Auth-07-A6-2-Onboarding-4-4.png` (slides 2 and 3 have no PNG: same layout. The user then resized the illustration and title by hand: keep the code as it is)

**Page:** `lib/features/login/view/login_view.dart`
- [x] `01-Auth-08-A6-3-Login-empty.png`
- [x] `01-Auth-09-A6-3-Login-sending.png`
- [x] `01-Auth-10-A6-3-Login-errors.png`

**Page:** `lib/features/otp/view/otp_view.dart`
- [x] `01-Auth-11-A6-4-OTP-entering.png`
- [x] `01-Auth-12-A6-4-OTP-referral-error.png`

**Page:** `lib/features/addDetails/view/addDetails.view.dart`
- [x] `01-Auth-13-A6-5-Add-Details.png`

## 2. Home

**Page:** `lib/features/home/view/home_view.dart`
- [x] `02-Home-01-A6-6-Home-loaded-full-scroll.png`
- [x] `02-Home-02-A6-6-Home-first-visit-tooltip.png`
- [x] `02-Home-03-A6-6-Home-first-load.png`
- [x] `02-Home-04-A6-6-Home-layout-failed.png`
- [x] `02-Home-05-A6-6-Home-offline-refreshing-Quick-Order.png`
- [x] `02-Home-07-A6-6-Guest-gated-action.png`

**Page:** `lib/core/widgets/address/bottomSheet/address_bottom_sheet.dart`
- [x] `02-Home-06-A5-Select-Address-sheet.png`

## 3. Search

**Page:** `lib/features/search/view/search_view.dart`
- [x] `03-Search-01-A6-8-Search-empty-query.png`
- [x] `03-Search-02-A6-8-Search-no-recent.png`
- [x] `03-Search-03-A6-8-Search-typing.png`
- [x] `03-Search-04-A6-8-Search-results.png`
- [x] `03-Search-05-A6-8-Search-no-results.png`
- [x] `03-Search-06-A6-8-Search-error.png`

## 4. Browse

**Page:** `lib/features/categories/view/category.view.dart`
- [ ] `04-Browse-01-A6-9-All-Categories.png`

**Page:** `lib/features/store_section/sub_category/view/sub_category_view.dart`
- [ ] `04-Browse-02-A6-10-Sub-categories.png`
- [ ] `04-Browse-03-A6-10-Sub-categories-empty.png`

**Page:** `lib/features/store_section/browse/view/browse_view.dart`
- [ ] `04-Browse-04-A6-11-Browse.png`
- [ ] `04-Browse-05-A6-11-Browse-loading.png`
- [ ] `04-Browse-06-A6-11-Browse-empty.png`
- [ ] `04-Browse-07-A6-11-Browse-error.png`

**Page:** `lib/core/widgets/filter_product/filter_bottom_sheet.dart`
- [ ] `04-Browse-08-A5-Filters-sheet.png`

**New:** sort sheet opened from browse_view.dart (already built for Search: `showSortSheet` in `lib/core/design_system/sort_sheet.dart`)
- [ ] `04-Browse-09-A5-Sort-sheet.png`

## 5. Product

**Page:** `lib/features/store_section/product_details/view/product_details_view.dart`
- [ ] `05-Product-01-A6-12-Product-Details-in-cart-full-scroll.png`
- [ ] `05-Product-02-A6-12-Product-not-in-cart.png`
- [ ] `05-Product-03-A6-12-Product-scrolled-header-added.png`
- [ ] `05-Product-04-A6-12-Product-not-deliverable-out-of-stock.png`
- [ ] `05-Product-05-A6-12-Product-Reviews-section.png`
- [ ] `05-Product-06-A6-12-Product-loading.png`
- [ ] `05-Product-07-A6-12-Product-failed.png`

## 6. Cart

**Page:** `lib/features/store_section/cart/view/cart_view.dart`
- [ ] `06-Cart-01-A6-13-Cart-full-scroll.png`
- [ ] `06-Cart-02-A6-13-Cart-no-address-out-of-stock-undo.png`
- [ ] `06-Cart-03-A6-13-Cart-loading.png`
- [ ] `06-Cart-04-A6-13-Cart-Remove-All-confirm.png`
- [ ] `06-Cart-05-A6-13-Cart-guest-checkout.png`
- [ ] `06-Cart-06-A6-13-Cart-empty.png`

## 7. Checkout

**Page:** `lib/features/store_section/checkout/view/checkout_view.dart`
- [ ] `07-Checkout-01-A6-14-Checkout-Rx-uploaded-wallet-coupon-full-scroll.png`
- [ ] `07-Checkout-02-A6-14-Checkout-no-Rx-other-patient-COD.png`
- [ ] `07-Checkout-04-A6-14-Checkout-no-address.png`

**Page:** `lib/features/store_section/checkout/widgets/all_coupon_bottom_sheet.dart`
- [ ] `07-Checkout-03-A6-14-All-Coupons-sheet.png`

**Page:** `lib/core/payment/payment_status_dialog.dart`
- [ ] `07-Checkout-05-A6-14-Payment-processing.png`
- [ ] `07-Checkout-06-A6-14-Payment-failed.png`
- [ ] `07-Checkout-07-A5-Payment-success-sheet.png`
- [ ] `07-Checkout-08-A5-Payment-pending-sheet.png`

**Page:** `lib/features/store_section/order_confirmation/view/order_confirmation_view.dart`
- [ ] `07-Checkout-09-A6-15-Order-Confirmation.png`
- [ ] `07-Checkout-10-A6-15-Booking-confirmation.png`

## 8. Prescription

**Page:** `lib/features/prescription/view/newUpload.page.dart`
- [ ] `08-Prescription-01-A6-16-Upload-New-empty.png`
- [ ] `08-Prescription-02-A6-16-Upload-method-sheet.png`
- [ ] `08-Prescription-03-A6-16-Upload-New-files-added-uploading.png`
- [ ] `08-Prescription-04-A6-16-Submitting.png`

**Page:** `lib/features/prescription/view/pendingOrders.page.dart`
- [ ] `08-Prescription-05-A6-16-Pending-loading.png`
- [ ] `08-Prescription-06-A6-16-Pending-none.png`
- [ ] `08-Prescription-07-A6-16-Pending-under-review.png`
- [ ] `08-Prescription-08-A6-16-Pending-rejected.png`
- [ ] `08-Prescription-09-A6-16-Pending-user-rejected.png`
- [ ] `08-Prescription-10-A6-16-Pending-completed.png`
- [ ] `08-Prescription-11-A6-16-Pending-approved-checkout-full-scroll.png`
- [ ] `08-Prescription-12-A6-16-Approved-Remove-All-confirm.png`

## 9. Orders

**Page:** `lib/features/profile_section/myOrders/view/myOrders.view.dart`
- [ ] `09-Orders-01-A6-22-My-Orders.png`
- [ ] `09-Orders-02-A6-22-My-Orders-empty-filter.png`

**Page:** `lib/features/profile_section/orderDetails/view/orderDetails.view.dart`
- [ ] `09-Orders-03-A6-23-Order-Details-delivered-full-scroll.png`
- [ ] `09-Orders-04-A6-23-Order-Details-shipped-payment-pending.png`
- [ ] `09-Orders-05-A5-Cancel-reason-dialog-error.png`
- [ ] `09-Orders-06-A6-23-Request-outcomes.png`
- [ ] `09-Orders-07-A6-23-Order-Details-loading.png`
- [ ] `09-Orders-08-A6-23-Order-Details-failed.png`

**Page:** `lib/features/profile_section/add_review/view/add_review_view.dart`
- [ ] `09-Orders-09-A6-24-Add-Review.png`
- [ ] `09-Orders-10-A6-24-Review-submitted-new.png`

## 10. Profile

**Page:** `lib/features/profile_section/profile_menu/view/profile_menu_view.dart`
- [ ] `10-Profile-01-A6-18-Profile.png`
- [ ] `10-Profile-02-A6-18-Profile-guest.png`
- [ ] `10-Profile-05-A5-Logout-confirm.png`

**Page:** `lib/features/profile_section/my_profile/view/my_profile_view.dart`
- [ ] `10-Profile-03-A5-Edit-Profile-dialog.png`
- [ ] `10-Profile-04-A6-19-My-Profile.png`

## 11. Wallet and Wishlist

**Page:** `lib/features/profile_section/wallet/view/wallet_view.dart`
- [ ] `11-Wallet-01-A6-20-Wallet.png`
- [ ] `11-Wallet-03-A6-20-Wallet-top-up-success.png`
- [ ] `11-Wallet-04-A6-20-Wallet-loading.png`
- [ ] `11-Wallet-05-A6-20-Wallet-empty.png`

**Page:** `lib/core/widgets/dialog/walletRecharge_dialog.dart`
- [ ] `11-Wallet-02-A5-Wallet-top-up-dialog.png`

**Page:** `lib/features/store_section/wishList/view/wish_list_view.dart`
- [ ] `11-Wallet-06-A6-21-Wishlist.png`
- [ ] `11-Wallet-07-A6-21-Wishlist-remove-confirm.png`
- [ ] `11-Wallet-08-A6-21-Wishlist-empty.png`

## 12. Addresses

**Page:** `lib/features/profile_section/my_addresses/view/my_addresses_view.dart`
- [ ] `12-Addresses-01-A6-17-My-Addresses.png`
- [ ] `12-Addresses-04-A6-17-Delete-address.png`
- [ ] `12-Addresses-05-A6-17-Set-default-address.png`
- [ ] `12-Addresses-06-A6-17-My-Addresses-empty.png`

**Page:** `lib/core/widgets/address/add/add_address.dart`
- [ ] `12-Addresses-02-A6-17-Add-Edit-Address-full-page.png`
- [ ] `12-Addresses-03-A6-17-Address-location-error.png`

## 13. Support

**Page:** `lib/features/profile_section/referAndEarn/view/referAndEarn.view.dart`
- [ ] `13-Support-01-A6-25-Refer-Earn.png`

**Page:** `lib/features/profile_section/help_and_support/view/help_and_support_view.dart`
- [ ] `13-Support-02-A6-26-Help-FAQs.png`
- [ ] `13-Support-03-A6-26-Help-Contact-Us.png`

## 14. Content

**Page:** `lib/features/allArticles/view/allArticles.view.dart`
- [ ] `14-Content-01-A6-27-All-Articles.png`

**Page:** `lib/features/articleView/view/article.view.dart`
- [ ] `14-Content-02-A6-27-Article.png`

**Page:** `lib/features/all_reviews/view/all_review_view.dart`
- [ ] `14-Content-03-A6-27-All-Reviews.png`

**Page:** `lib/features/customer_text_reviews/view/customer_text_review_view.dart`
- [ ] `14-Content-04-A6-27-Customer-Reviews.png`
- [ ] `14-Content-05-A6-27-Customer-Reviews-empty.png`

**Page:** `lib/features/customer_video_reviews/view/customer_video_review_view.dart`
- [ ] `14-Content-06-A6-27-Video-Testimonials.png`

**Page:** `lib/features/profile_section/profile_menu/widgets/policy_base_view.dart`
- [ ] `14-Content-07-A6-27-Policy-page.png`

**Page:** `lib/core/widgets/web_view_view.dart`
- [ ] `14-Content-08-A6-27-In-app-web-view.png`

## 15. Feedback (shared)

**Page:** `lib/core/helper/snackbar_helper.dart`
- [ ] `15-Feedback-01-A5-Toasts.png`

**Page:** `lib/core/widgets/dialog/no_internet_dialog.dart`
- [ ] `15-Feedback-02-A5-No-internet-dialog.png`

**Page:** `lib/core/helper/loading_helper.dart`
- [ ] `15-Feedback-03-A5-Loading-patterns.png`

**Page:** `lib/core/widgets/dialog/confirmation_dialog.dart`
- [ ] `15-Feedback-04-A5-Generic-confirmation.png`

## 16. Dark (reference only, do last)

**Page:** `lib/features/home/view/home_view.dart`
- [ ] `16-Dark-01-A3-Home-dark-theme-sample.png`

**Page:** `lib/features/store_section/product_details/view/product_details_view.dart`
- [ ] `16-Dark-02-A3-Product-dark.png`
