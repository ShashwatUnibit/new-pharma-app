import 'package:carousel_slider/carousel_slider.dart';
import 'package:drHeals/core/helper/url.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/features/home/widgets/dashed_border_painter.dart';
import 'package:flutter/material.dart';

import '../../../data/models/strip.model.dart';

/// "Special Offers" card. Two offers share one card; more offers slide.
class StripComponent extends StatelessWidget {
  const StripComponent({super.key, required this.stripData});

  final List<StripData> stripData;

  @override
  Widget build(BuildContext context) {
    if (stripData.isEmpty) return const SizedBox.shrink();
    final pages = [for (var i = 0; i < stripData.length; i += 2) stripData.skip(i).take(2).toList()];
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: pages.length == 1
          ? _OfferCard(offers: pages.first, onClick: onClick)
          : CarouselSlider(
              options: CarouselOptions(
                height: _OfferCard.heightFor(context),
                viewportFraction: 1,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 5),
              ),
              items: [for (final page in pages) _OfferCard(offers: page, onClick: onClick)],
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

class _OfferCard extends StatelessWidget {
  const _OfferCard({required this.offers, required this.onClick});

  static const double _ribbonOverlap = 12;
  static const double _ctaOverlap = 15;

  final List<StripData> offers;
  final void Function(StripData offer) onClick;

  /// Height of the card for the sliding version, which needs a fixed one.
  static double heightFor(BuildContext context) {
    return _ribbonOverlap + 26 + MediaQuery.textScalerOf(context).scale(84) + 30;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned.fill(
            top: _ribbonOverlap,
            bottom: _ctaOverlap,
            child: CustomPaint(
              painter: DashedBorderPainter(color: colors.primary, background: colors.primaryContainer, radius: 12),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: _ribbonOverlap + 26),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (index, offer) in offers.indexed) ...[
                    if (index > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 1, bottom: 46),
                        child: CustomPaint(size: const Size(1, 0), painter: DashedLinePainter(colors.primary)),
                      ),
                    Expanded(
                      child: _Offer(
                        offer: offer,
                        valueColor: index == 0 ? colors.primary : colors.onPrimaryContainer,
                        onTap: () => onClick(offer),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3.5),
            decoration: BoxDecoration(color: colors.secondary, borderRadius: BorderRadius.circular(4)),
            child: Text(
              'Special Offers',
              style: context.textStyles.bodySmall?.copyWith(fontWeight: FontWeight.w600, color: colors.onSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

class _Offer extends StatelessWidget {
  const _Offer({required this.offer, required this.valueColor, required this.onTap});

  /// Splits "Get up to 30% OFF on health essentials" into eyebrow, value and line.
  static final _valuePattern = RegExp(r'(?:₹|rs\.?)?\s*\d[\d,.]*\s*%?\s*off\b', caseSensitive: false);

  final StripData offer;
  final Color valueColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textStyles;
    final title = (offer.title ?? '').trim();
    final match = _valuePattern.firstMatch(title);
    final eyebrow = match == null ? '' : title.substring(0, match.start).trim();
    final value = match == null ? title : match[0]!.trim();
    final rest = match == null ? '' : title.substring(match.end).trim();
    final line = [rest, (offer.description ?? '').trim()].where((part) => part.isNotEmpty).join(' ');
    final hasCta = offer.redirect != 'none' && (offer.ctaText ?? '').isNotEmpty;

    Widget oneLine(String label, TextStyle? style) => FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(label, maxLines: 1, style: style),
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Column(
          children: [
            if (eyebrow.isNotEmpty)
              oneLine(eyebrow.toUpperCase(), text.bodySmall?.copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.6)),
            oneLine(value, text.displaySmall?.copyWith(letterSpacing: 0, color: valueColor)),
            if (line.isNotEmpty)
              Text(
                line.toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: text.labelSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            const Spacer(),
            const SizedBox(height: 14),
            if (hasCta)
              Semantics(
                button: true,
                child: Container(
                  constraints: const BoxConstraints(minHeight: 32),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  decoration: BoxDecoration(color: colors.primary, borderRadius: AppRadius.pillAll),
                  child: oneLine(
                    offer.ctaText!,
                    text.titleSmall?.copyWith(fontWeight: FontWeight.w500, color: colors.onPrimary),
                  ),
                ),
              )
            else
              const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
