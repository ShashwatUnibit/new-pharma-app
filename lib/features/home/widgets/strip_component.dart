import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/helper/url.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import '../../../data/models/strip.model.dart';

class StripComponent extends StatelessWidget {
  StripComponent({super.key, required this.stripData});

  final List<StripData> stripData;
  final CarouselSliderController _carouselController = CarouselSliderController();
  final RxInt _currentIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: CarouselSlider.builder(
        carouselController: _carouselController,
        itemCount: stripData.length,
        options: CarouselOptions(height: 100, autoPlay: true, enlargeCenterPage: true, viewportFraction: 0.85, disableCenter: true, onPageChanged: (index, reason) => _currentIndex.value = index),
        itemBuilder: (context, index, realIndex) => MaterialButton(
          onPressed: () => onClick(stripData[index]),
          minWidth: 0,
          padding: EdgeInsets.zero,
          visualDensity: VisualDensity.compact,
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(borderRadius: const BorderRadius.all(Radius.circular(12)), color: context.colors.primary),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  child: SizedBox(
                    width: double.infinity,
                    child: Text(
                      stripData[index].title ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: context.colors.onPrimary),
                    ),
                  ),
                ),
                Flexible(
                  child: SizedBox(
                    width: double.infinity,
                    child: Text(
                      stripData[index].description ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: context.colors.onPrimary),
                    ),
                  ),
                ),
                Spacer(),
                if (stripData[index].redirect != "none")
                  MaterialButton(
                    onPressed: () => onClick(stripData[index]),
                    minWidth: 0,
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(50)), color: Colors.white),
                      child: Text(
                        stripData[index].ctaText ?? "",
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: context.colors.onSurface),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onClick(StripData stripData) {
    switch (stripData.redirect) {
      case "url":
        URLHelper.instance.launch(stripData.redirectValue ?? "");
        break;
      case "cart":
        appRouter.pushNamed(AppRoutes.cart);
        break;
      case "product_detail":
        appRouter.pushNamed(AppRoutes.productDetails, extra: {"productId": stripData.redirectValue ?? ""});
        return;
      case "category":
        appRouter.pushNamed(AppRoutes.browseProduct, extra: {"categoryId": stripData.redirectValue});
        break;
      default:
        break;
    }
  }
}
