import 'package:get/get.dart';
import 'package:drHeals/core/const/enum.const.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/helper/url.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/carousel.model.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class CarouselComponent extends StatelessWidget {
  CarouselComponent({super.key, required this.carouselData, double? height}) : _height = height ?? 160;

  final List<CarouselData> carouselData;
  final CarouselSliderController _carouselController = CarouselSliderController();
  final double _height;
  final RxInt _currentIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        CarouselSlider.builder(
          carouselController: _carouselController,
          itemCount: carouselData.length,
          options: CarouselOptions(
            height: _height,
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 0.85,
            disableCenter: true,
            onPageChanged: (index, reason) => _currentIndex.value = index,
          ),
          itemBuilder: (context, index, realIndex) => MaterialButton(
            onPressed: () => onClick(carouselData[index]),
            minWidth: 0,
            padding: EdgeInsets.zero,
            visualDensity: VisualDensity.compact,
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,

            child: CacheNetworkImageHelper.getImage(carouselData[index].imageUrl ?? "", _height, double.infinity, borderRadius: 16),
          ),
        ),
        const SizedBox(height: 8),
        Obx(() {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              carouselData.length,
              (index) => Container(
                width: 8 * (_currentIndex.value == index ? 3 : 1),
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: _currentIndex.value == index ? context.colors.primary : context.colors.surfaceContainer),
              ),
            ),
          );
        }),
      ],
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
