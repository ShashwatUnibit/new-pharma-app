import 'package:carousel_slider/carousel_slider.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/helper/url.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/carousel.model.dart';
import 'package:flutter/material.dart';

class CarouselComponent extends StatefulWidget {
  const CarouselComponent({super.key, required this.carouselData});

  final List<CarouselData> carouselData;

  @override
  State<CarouselComponent> createState() => _CarouselComponentState();
}

class _CarouselComponentState extends State<CarouselComponent> {
  static const double _aspectRatio = 358 / 173;

  int _current = 0;

  @override
  Widget build(BuildContext context) {
    final banners = widget.carouselData;
    if (banners.isEmpty) return const SizedBox.shrink();
    final colors = context.appColors;
    final slides = banners.length > 1;
    final width = context.widths - AppSpacing.screenPadding * 2;
    final height = width / _aspectRatio;
    return Padding(
      padding: const EdgeInsets.only(top: 26),
      child: Column(
        children: [
          CarouselSlider.builder(
            itemCount: banners.length,
            options: CarouselOptions(
              height: height,
              viewportFraction: 1,
              autoPlay: slides,
              autoPlayInterval: const Duration(seconds: 5),
              enableInfiniteScroll: slides,
              onPageChanged: (index, reason) => setState(() => _current = index),
            ),
            itemBuilder: (context, index, _) => Semantics(
              button: true,
              label: banners[index].title,
              child: GestureDetector(
                onTap: () => onClick(banners[index]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
                  child: CacheNetworkImageHelper.getImage(
                    banners[index].imageUrl ?? '',
                    height,
                    width,
                    borderRadius: 16,
                  ),
                ),
              ),
            ),
          ),
          if (slides) ...[
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6,
              children: [
                for (var index = 0; index < banners.length; index++)
                  AnimatedContainer(
                    duration: AppDurations.fast,
                    width: index == _current ? 18 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      borderRadius: AppRadius.pillAll,
                      color: index == _current ? colors.primary : colors.outlineVariant,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  void onClick(CarouselData data) async {
    switch (data.redirect) {
      case "url":
        URLHelper.instance.launch(data.redirectValue ?? "");
        break;
      case "cart":
        appRouter.pushNamed(AppRoutes.cart);
        break;
      case "product_detail":
        appRouter.pushNamed(AppRoutes.productDetails, extra: {"productId": data.redirectValue ?? ""});
        return;
      case "category":
        appRouter.pushNamed(AppRoutes.browseProduct, extra: {"categoryId": data.redirectValue});
        break;
      default:
        break;
    }
  }
}
