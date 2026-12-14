import 'package:get/get.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/core/widgets/icon_button.dart';
import 'package:drHeals/core/widgets/product/product_card_component.dart';
import 'package:drHeals/features/store_section/browse/controller/browse_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scroll_shadow/flutter_scroll_shadow.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';

class BrowseView extends StatelessWidget {
  BrowseView({super.key, this.title = 'Browse Products', this.query = ''});
  final String title;
  final String query;

  final BrowseController controller = BrowseController();

  @override
  Widget build(BuildContext context) {
    controller.init(query);
    controller.onInitialize();
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: context.colors.surface,
        appBar: AppBarComponent().buildAppBar(title: title, showCartIcon: true, showWishListIcon: true),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(() {
                    return Stack(
                      children: [
                        IconButtonWidget(text: "Filter", icon: Icons.tune_outlined, onPressed: () => controller.filter(context)),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: controller.filterQuery.isNotEmpty
                              ? Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(100),
                                    border: Border.all(color: context.colors.primaryContainer, width: 2),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    );
                  }),
                  Obx(() {
                    return Container(
                      width: 120,
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(Radius.circular(10)),
                        color: context.colors.primaryContainer,
                        border: Border.all(color: context.colors.outlineVariant, width: 0.75),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: controller.sortType.value,
                          isExpanded: true,
                          iconSize: 18,
                          icon: Icon(Icons.keyboard_arrow_down_outlined, size: 18, color: context.colors.onSurface),
                          dropdownColor: context.colors.surface,
                          items: [
                            DropdownMenuItem(
                              value: "none",
                              child: Text("Sort By", style: context.textStyles.titleSmall?.copyWith(color: context.colors.onSurface)),
                            ),
                            DropdownMenuItem(
                              value: "popularity",
                              child: Text("Popularity", style: context.textStyles.titleSmall?.copyWith(color: context.colors.onSurface)),
                            ),
                            DropdownMenuItem(
                              value: "price_low_to_high",
                              child: Text("Price: Low to High", style: context.textStyles.titleSmall?.copyWith(color: context.colors.onSurface)),
                            ),
                            DropdownMenuItem(
                              value: "price_high_to_low",
                              child: Text("Price: High to Low", style: context.textStyles.titleSmall?.copyWith(color: context.colors.onSurface)),
                            ),
                            DropdownMenuItem(
                              value: "newest_arrivals",
                              child: Text("Newest Arrivals", style: context.textStyles.titleSmall?.copyWith(color: context.colors.onSurface)),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) controller.changeSortFilter(value);
                          },
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                final products = controller.products;
                final isLoading = controller.isLoading.value;

                if (isLoading && products.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (products.isEmpty) {
                  return Center(child: Text("No products found", style: context.textStyles.titleMedium));
                }

                return ScrollShadow(
                  color: context.colors.onSurface.withValues(alpha: 0.15),
                  child: LazyLoadScrollView(
                    onEndOfPage: () => controller.onPageEnd(),
                    child: ListView(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      children: [
                        GridView.builder(
                          shrinkWrap: true,
                          primary: false,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, mainAxisExtent: ((context.width - 50) / 2) + 140),
                          itemCount: products.length,
                          itemBuilder: (context, index) {
                            final product = products[index];
                            return ProductCard(cardWidth: (context.width - 50) / 2, productData: product, showWish: true);
                          },
                        ),
                        if (isLoading) Padding(padding: const EdgeInsets.symmetric(vertical: 20), child: LoadingPage.listLoading()),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
