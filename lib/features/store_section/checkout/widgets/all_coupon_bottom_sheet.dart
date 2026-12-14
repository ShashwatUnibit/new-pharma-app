import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/theme.util.dart';
import '../../../../data/models/coupon.model.dart';
import '../controller/checkout_controller.dart';
import 'coupon_component.dart';

class AllCouponsBottomSheetComponent {
  static show({required BuildContext context, required List<CouponData> couponList, required RxString appliedCouponId, required Function(int) applyCoupon}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SizedBox(
        height: context.height * 0.9,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MaterialButton(
              onPressed: () => Navigator.of(context).pop(),
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(borderRadius: const BorderRadius.all(Radius.circular(100)), color: context.colors.surface),
                child: Icon(Icons.close_rounded, size: 20, color: context.colors.onSurface),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 10),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  color: context.colors.primaryContainer,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "All Coupons",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: context.colors.onSurface),
                    ),
                    const SizedBox(height: 6),
                    Divider(color: context.colors.outline.withValues(alpha: .5)),
                    Expanded(
                      child: Obx(() {
                        final currentAppliedId = appliedCouponId.value;
                        return ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                          itemCount: couponList.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 5),
                          itemBuilder: (context, index) {
                            final coupon = couponList[index];
                            final isApplied = coupon.sId == currentAppliedId;
                            return CouponComponent(index: index, coupon: coupon, applyCoupon: applyCoupon, isApplied: isApplied);
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
