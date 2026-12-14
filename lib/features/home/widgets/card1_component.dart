import 'package:get/get.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/features/home/controller/home_controller.dart';
import 'package:drHeals/core/widgets/product/product_card_component.dart';
import 'package:drHeals/data/models/homePageLayout.model.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:flutter/material.dart';

class Card1Component extends StatelessWidget {
  const Card1Component({super.key, required this.data, required this.products});

  final HomePageLayoutData data;
  final List<ProductData> products;

  @override
  Widget build(BuildContext context) {
    final layoutId = data.id ?? '';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (layoutId.isNotEmpty) {
        Get.find<HomeController>().upsertCardProducts(layoutId, products);
      }
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  data.title ?? "Products",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: context.colors.onSurface),
                ),
              ),
              if (data.viewAllButton ?? false)
                MaterialButton(
                  onPressed: () => viewAllButtonClick(),
                  minWidth: 0,
                  visualDensity: VisualDensity.compact,
                  highlightColor: Colors.transparent,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "View All",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: context.colors.primary),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.arrow_forward_ios, size: 12, color: context.colors.primary),
                    ],
                  ),
                ),
            ],
          ),
        ),
        SizedBox(
          height: 300,
          child: Obx(() {
            final List<ProductData> watchedProducts = Get.find<HomeController>().state[layoutId] ?? products;
            return ListView.separated(
              shrinkWrap: true,
              primary: false,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: watchedProducts.length,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              itemBuilder: (context, index) => ProductCard(cardWidth: 150, productData: watchedProducts[index], showWish: true),
            );
          }),
        ),
      ],
    );
  }

  void viewAllButtonClick() {
    LoggerUtil.instance.i('View All button clicked for ${data.title} ${data.viewAllPageData?.value}');
    appRouter.pushNamed(AppRoutes.browseProduct, extra: {"query": data.viewAllPageData?.value ?? "", "title": data.title ?? "Products"});
    return;
  }
}
