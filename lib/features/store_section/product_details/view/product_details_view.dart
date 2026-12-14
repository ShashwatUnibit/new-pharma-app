import 'package:drHeals/core/helper/date.helper.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/custom_text_field.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/core/widgets/product/product_card_component.dart';
import 'package:drHeals/core/widgets/review_widget.dart';
import 'package:drHeals/data/models/productDetails.model.dart';
import 'package:drHeals/features/store_section/product_details/controller/product_details_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/core/widgets/video_player_widget.dart';
import '../../../../core/helper/dialog_helper.dart';
import '../../../../core/widgets/product/product_card_controller.dart';
import '../../../../services/app_service.dart';
import '../../../../services/data_service.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    final productController = Get.put(ProductDetailsController(productId), tag: productId);
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: context.colors.primaryContainer,
        appBar: _buildAppBar(context, productController),
        body: Obx(() {
          final state = productController.state;
          ProductDetailsData? product = state.productDetails;

          if (product == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildImageSlider(context, product, productController),
                      _buildProductInfo(context, product),
                      _buildPricingSection(context, product),
                      _buildDeliveryCheck(context, productController),
                      _buildTrustBadges(context),
                      if (state.substituteProductList.isNotEmpty) _buildSubstituteSection(context, state),
                      _buildSimilarProducts(context, state),
                      const SizedBox(height: 16),
                      _buildInfoTabs(context, product, productController, state),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
              _buildBottomActionBar(context, product, productController, state),
            ],
          );
        }),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, ProductDetailsController controller) {
    return AppBar(
      backgroundColor: context.colors.primaryContainer,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: context.colors.onSurface),
        onPressed: () => appRouter.pop(),
      ),
      title: Text(
        "Product Details",
        style: context.textStyles.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: context.colors.onSurface),
      ),
      actions: [
        Obx(() {
          final isInWishlist = (controller.state.productDetails?.dynamicAttributes?.isInWishlist ?? "").isNotEmpty;
          return IconButton(
            icon: Icon(isInWishlist ? Icons.favorite : Icons.favorite_border, color: isInWishlist ? Colors.red : context.colors.onSurface),
            onPressed: () async {
              final appController = Get.find<AppController>();
              if (appController.isGuest) {
                DialogHelper.showGuestLoginDialog(context);
                return;
              }

              final productCardController = Get.find<ProductCardController>();
              if (isInWishlist) {
                await productCardController.removeFromWishList(controller.state.productDetails?.dynamicAttributes?.isInWishlist ?? "", controller.productId);
              } else {
                await productCardController.addToWishList(
                  controller.productId,
                  variantId: null, // Product details might need variant support later if needed
                );
              }
            },
          );
        }),
        // IconButton(
        //   icon: Icon(Icons.share_outlined, color: context.colors.onSurface),
        //   onPressed: () {},
        // ),
      ],
    );
  }

  Widget _buildImageSlider(BuildContext context, ProductDetailsData product, ProductDetailsController controller) {
    final images = product.imagesAndMedia?.images ?? [];
    final videos = product.imagesAndMedia?.videos ?? [];
    final mediaItems = [...videos, ...images];

    if (mediaItems.isEmpty) return const SizedBox();

    return Column(
      children: [
        CarouselSlider.builder(
          carouselController: controller.carouselController,
          itemCount: mediaItems.length,
          options: CarouselOptions(height: 320, viewportFraction: 1, enableInfiniteScroll: false, onPageChanged: (index, reason) => controller.updateCarouselIndex(index, context)),
          itemBuilder: (context, index, realIndex) {
            final item = mediaItems[index];
            final bool isVideo = index < videos.length;
            final String? url = isVideo ? (item as Videos).url : (item as Images).url;

            return Container(
              color: AppTheme.neutralGrey,
              width: double.infinity,
              child: isVideo
                  ? VideoPlayerWidget(url: url ?? "", isPlaying: controller.state.currentCarouselIndex == index)
                  : CacheNetworkImageHelper.getImage(url ?? "", double.infinity, 320, boxFit: BoxFit.contain),
            );
          },
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: mediaItems.asMap().entries.map((entry) {
            return Container(
              width: controller.state.currentCarouselIndex == entry.key ? 20 : 8,
              height: 8,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), color: controller.state.currentCarouselIndex == entry.key ? context.colors.primary : context.colors.outlineVariant),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildProductInfo(BuildContext context, ProductDetailsData product) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                product.brandName ?? "Clarivance One",
                style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w500),
              ),
              Row(
                children: [
                  Icon(Icons.star, size: 16, color: AppTheme.ratingColor),
                  const SizedBox(width: 4),
                  Text("${product.ratingsAndReviews?.averageRating ?? "0.0"}", style: context.textStyles.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
                  Text(" (${product.ratingsAndReviews?.totalReviews ?? "0"})", style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  product.descriptions?.name ?? "",
                  style: context.textStyles.titleLarge?.copyWith(fontWeight: FontWeight.w500, color: context.colors.onSurface, fontSize: 16),
                ),
              ),
              const SizedBox(width: 8),
              if (product.descriptions?.isPrescriptionRequired ?? false)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppTheme.rxColor.withValues(alpha: 0.3)),
                    color: AppTheme.rxBackgroundColor,
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.medical_services_outlined, size: 12, color: AppTheme.rxColor),
                      const SizedBox(width: 4),
                      Text(
                        "Rx",
                        style: TextStyle(color: AppTheme.rxColor, fontSize: 10, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Wrap(
            children: [
              Text(
                "Composition: ",
                style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w500),
              ),
              ...?product.descriptions?.compositions?.map(
                (e) => Text(
                  e,
                  style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(product.descriptions?.packSize ?? "Strip of 10 Tablets", style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
          const SizedBox(height: 8),
          Text(product.descriptions?.usage ?? "High quality healthcare product for your well-being.", style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurface, height: 1.4)),
        ],
      ),
    );
  }

  Widget _buildPricingSection(BuildContext context, ProductDetailsData product) {
    final offers = product.pricingAndOffers;
    final sellingPrice = NumberUtil.getSellingPrice(offers?.price, offers?.discount);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "${offers?.currencySymbol != null && offers!.currencySymbol!.isNotEmpty ? offers.currencySymbol : "₹"}$sellingPrice",
            style: context.textStyles.headlineSmall?.copyWith(fontWeight: FontWeight.w600, color: context.colors.primary, fontSize: 20),
          ),
          const SizedBox(width: 12),
          if (NumberUtil.isDiscounted(offers?.discount)) ...[
            Text(
              "${offers?.currencySymbol ?? "₹"}${offers?.price}",
              style: context.textStyles.titleMedium?.copyWith(color: context.colors.onSurfaceVariant, decoration: TextDecoration.lineThrough),
            ),
            const SizedBox(width: 10),
            Text(
              "${offers?.discountPercentage ?? "0"}% OFF",
              style: context.textStyles.bodyMedium?.copyWith(color: context.colors.scrim, fontWeight: FontWeight.w600),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDeliveryCheck(BuildContext context, ProductDetailsController controller) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colors.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.primary.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Check Estimated Delivery",
            style: context.textStyles.titleSmall?.copyWith(fontWeight: FontWeight.w500, fontSize: 12, color: context.colors.onSurface),
          ),
          Obx(
            () => Visibility(
              visible: controller.estimateDeliveryDate.value.isNotEmpty,
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Estimated Delivered by:",
                        style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w500),
                      ),
                      TextSpan(
                        text:
                            " ${DateHelper().dateFormat(date: controller.estimateDeliveryDate.value, format: "dd MMM yyyy")}${controller.estimateDeliveryTime.value.isNotEmpty ? " by ${controller.estimateDeliveryTime}" : ""}",
                        style: context.textStyles.bodySmall?.copyWith(color: context.colors.primary, fontWeight: FontWeight.w600, fontSize: 12),
                      ),
                    ],
                  ),
                ),

                // Text(
                //   "Estimated Delivered by: ",
                //   style: context.textStyles.titleSmall?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, color: context.colors.primary),
                // ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 45,
                  child: CustomTextField(
                    hintText: "Enter pincode",
                    maxLength: 6,
                    keyboardType: TextInputType.number,
                    controller: controller.pincodeController,
                    padding: 8,
                    onFieldSubmitted: (_) => controller.checkPincodeAvailability(),
                    textInputAction: TextInputAction.done,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              MainButton(
                text: "Check",
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  controller.checkPincodeAvailability();
                },
                width: 100,
                height: 45,
                borderRadius: 12,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrustBadges(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildBadgeItem(context, Icons.verified_user_outlined, "100% Genuine"),
          _buildBadgeItem(context, Icons.local_shipping_outlined, "Fast Delivery"),
          _buildBadgeItem(context, Icons.replay_outlined, "Easy Returns"),
        ],
      ),
    );
  }

  Widget _buildBadgeItem(BuildContext context, IconData icon, String text) {
    return Column(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(color: context.colors.primary.withValues(alpha: 0.05), shape: BoxShape.circle),
          child: Icon(icon, color: context.colors.primary, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          text,
          style: context.textStyles.bodySmall?.copyWith(fontWeight: FontWeight.w600, color: context.colors.onSurfaceVariant, fontSize: 11),
        ),
      ],
    );
  }

  Widget _buildSubstituteSection(BuildContext context, ProductDetailsState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            "Substitute product",
            style: context.textStyles.titleMedium?.copyWith(fontWeight: FontWeight.w500, color: context.colors.onSurface, fontSize: 16),
          ),
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, mainAxisExtent: ((context.width - 50) / 2) + 140),
          itemCount: state.substituteProductList.length,
          itemBuilder: (context, index) {
            final item = state.substituteProductList[index];
            return ProductCard(cardWidth: (context.width - 50) / 2, productData: item, showWish: true, elevated: true);
          },
        ),
      ],
    );
  }

  Widget _buildSimilarProducts(BuildContext context, ProductDetailsState state) {
    if (state.relatedProducts.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            "Similar Products",
            style: context.textStyles.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 16, color: context.colors.onSurface),
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, mainAxisExtent: ((context.width - 50) / 2) + 140),
          itemCount: state.relatedProducts.length,
          itemBuilder: (context, index) {
            final item = state.relatedProducts[index];
            return ProductCard(cardWidth: (context.width - 50) / 2, productData: item, showWish: true, elevated: true);
          },
        ),
      ],
    );
  }

  Widget _buildInfoTabs(BuildContext context, ProductDetailsData product, ProductDetailsController controller, ProductDetailsState state) {
    final tabs = ["Description", "Packaging Details", "Safety Advice", "Reviews", "Manufactured by"];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 20),
            itemCount: tabs.length,
            separatorBuilder: (context, index) {
              return SizedBox(width: 15);
            },
            itemBuilder: (context, index) {
              final isSelected = state.selectedInfoTab == tabs[index];
              return GestureDetector(
                onTap: () => controller.changeTab(tabs[index]),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? context.colors.primary : context.colors.surface,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: isSelected ? context.colors.primary : context.colors.outlineVariant),
                  ),
                  child: Text(
                    tabs[index],
                    style: context.textStyles.bodyMedium?.copyWith(
                      color: isSelected ? context.colors.onPrimary : context.colors.onSurfaceVariant,
                      fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: _buildTabContent(context, product, state)),
      ],
    );
  }

  Widget _buildTabContent(BuildContext context, ProductDetailsData product, ProductDetailsState state) {
    if (state.selectedInfoTab == "Description") {
      return Column(
        children: [
          Text(
            (product.descriptions?.description != null && product.descriptions!.description!.isNotEmpty) ? product.descriptions!.description! : "No description available.",
            style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurface.withValues(alpha: 0.8), height: 1.6),
          ),
          const SizedBox(height: 10),
          if (product.descriptions?.compositions != null)
            Wrap(
              children: [
                Text(
                  "Composition: ",
                  style: TextStyle(color: context.colors.primary, fontSize: 14, fontWeight: FontWeight.w500),
                ),
                ...?product.descriptions?.compositions?.map(
                  (e) => Text(
                    e,
                    style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
        ],
      );
    } else if (state.selectedInfoTab == "Packaging Details") {
      return Text(
        (product.descriptions?.packagingDetails != null && product.descriptions!.packagingDetails!.isNotEmpty) ? product.descriptions!.packagingDetails! : "No packaging details available.",
        style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurface.withValues(alpha: 0.8), height: 1.6),
      );
    } else if (state.selectedInfoTab == "Safety Advice") {
      return Text(
        (product.descriptions?.safetyAdvice != null && product.descriptions!.safetyAdvice!.isNotEmpty) ? product.descriptions!.safetyAdvice! : "No safety advice available.",
        style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurface.withValues(alpha: 0.8), height: 1.6),
      );
    } else if (state.selectedInfoTab == "Reviews") {
      if (state.reviews.isEmpty) return const Center(child: Text("No reviews yet."));
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: state.reviews.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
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
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow(
            context,
            "Manufacturer : ",
            (product.descriptions?.manufacturingDetails != null && product.descriptions!.manufacturingDetails!.isNotEmpty) ? product.descriptions!.manufacturingDetails! : "Information not available",
          ),
        ],
      );
    }
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant)),
          SizedBox(width: 5),
          Flexible(
            child: Text(value, maxLines: 50, style: context.textStyles.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActionBar(BuildContext context, ProductDetailsData product, ProductDetailsController controller, ProductDetailsState state) {
    final offers = product.pricingAndOffers;
    final sellingPrice = NumberUtil.getSellingPrice(offers?.price, offers?.discount);
    final isInStock = (product.inventory?.stockQuantity ?? 0) > 0;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      decoration: BoxDecoration(
        color: context.colors.primaryContainer,
        boxShadow: [BoxShadow(color: context.colors.shadow.withValues(alpha: 0.1), blurRadius: 30, offset: const Offset(0, -10))],
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Total Price",
                style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w600),
              ),
              Text(
                "${offers?.currencySymbol != null && offers!.currencySymbol!.isNotEmpty ? offers.currencySymbol : "₹"}$sellingPrice",
                style: context.textStyles.titleLarge?.copyWith(fontWeight: FontWeight.w600, color: context.colors.onSurface),
              ),
            ],
          ),
          const SizedBox(width: 24),
          Expanded(
            child: !isInStock
                ? MainButton(text: "Out of Stock", onPressed: () {}, buttonColor: context.colors.outlineVariant, onButtonColor: context.colors.onSurfaceVariant)
                : Obx(() {
                    final dataController = Get.find<DataController>();
                    final isInCart = dataController.isInCart(product.id ?? "");
                    return MainButton(text: isInCart ? "Go to Cart" : "Add to Cart", onPressed: isInCart ? () => controller.goToCart() : () => controller.addToCart(), height: 54, borderRadius: 16);
                  }),
          ),
        ],
      ),
    );
  }
}
