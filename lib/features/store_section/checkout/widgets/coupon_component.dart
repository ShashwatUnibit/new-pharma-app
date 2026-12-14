import 'package:flutter/material.dart';

import '../../../../core/utils/theme.util.dart';
import '../../../../data/models/coupon.model.dart';

class CouponComponent extends StatelessWidget {
  const CouponComponent({super.key, required this.index, required this.coupon, required this.applyCoupon, required this.isApplied});

  final int index;
  final bool isApplied;
  final CouponData coupon;
  final Function(int) applyCoupon;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: () => applyCoupon(index),
      minWidth: 0,
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      child: ClipRRect(
        child: Container(
          padding: const EdgeInsets.all(5),
          margin: const EdgeInsets.only(top: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: context.colors.outline),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.local_offer_outlined),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text(
                    //   coupon.title ?? "",
                    //   maxLines: 2,
                    //   overflow: TextOverflow.ellipsis,
                    //   style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.colors.onSurface),
                    // ),

                    if ((coupon.minPurchaseAmount ?? 0) > 0) ...[
                      SizedBox(height: 4),
                      Text(getDiscountText(), style: TextStyle(fontSize: 11, color: context.colors.onSurfaceVariant)),
                    ],
                    if ((coupon.isCashbackCoupon ?? false)) ...[
                      SizedBox(height: 4),
                      Text(
                        "Get CASHBACK in wallet",
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: context.colors.primary),
                      ),
                    ],
                    if ((coupon.code ?? "").isNotEmpty) ...[
                      SizedBox(height: 3),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: context.colors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
                        child: Text(coupon.code ?? "", style: TextStyle(fontSize: 11, color: context.colors.onSurface)),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: 8),
              Icon(
                isApplied ? Icons.radio_button_checked_outlined : Icons.radio_button_unchecked_outlined,
                size: 16,
                color: context.colors.primary.withValues(alpha: isApplied ? 1 : 0.25),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String getDiscountText() {
    String text = "";
    // convert it to switch case
    if (coupon.discountType == null) return text;
    switch (coupon.discountType) {
      case "PERCENTAGE":
        text = "Get ${coupon.discountValue}% OFF";
        break;
      case "FLAT":
        text = "Get ₹${coupon.discountValue} OFF";
        break;
      case "DELIVERY":
        text = "Get Free Delivery";
        break;
      default:
        text = "";
    }

    if (coupon.maxDiscountAmount != null && coupon.maxDiscountAmount! > 0) {
      text += " upto ₹${coupon.maxDiscountAmount}";
    }
    if (coupon.minPurchaseAmount != null && coupon.minPurchaseAmount! > 0) {
      text += " on orders above ₹${coupon.minPurchaseAmount}";
    }

    return text;
  }
}
