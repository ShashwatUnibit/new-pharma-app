import 'package:drHeals/core/helper/date.helper.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/features/profile_section/referAndEarn/controller/referAndEarn.controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/app_bar_widget.dart';

class ReferAndEarnView extends StatelessWidget {
  ReferAndEarnView({super.key});

  final ReferAndEarnController controller = Get.put(ReferAndEarnController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    controller.getReferralList();
    return Scaffold(
      appBar: AppBarComponent().buildAppBar(title: "Refer & Earn"),
      body: ListView(
        padding: EdgeInsets.all(15),
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: context.colors.onPrimary,
              borderRadius: BorderRadius.all(Radius.circular(20)),
              boxShadow: [BoxShadow(color: context.colors.shadow, spreadRadius: 0, blurRadius: 12, offset: Offset(0, 2))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "YOUR REFERRAL CODE",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: context.colors.onSurface),
                ),
                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => Text(
                        controller.referralCode.value,
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: context.colors.primary),
                      ),
                    ),
                    SizedBox(width: 12),
                    GestureDetector(
                      onTap: () => controller.copyReferralCode(controller.referralCode.value),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(color: context.colors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                        child: Row(
                          children: [
                            Icon(Icons.copy, color: context.colors.primary, size: 18),
                            SizedBox(width: 8),
                            Text(
                              "Copy",
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: context.colors.primary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Obx(
                  () => Text(
                    "Share your code with friends. You earn ₹${controller.referrerReward.value} and they get ₹${controller.referredUserReward.value} on their first order.",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: context.colors.onSurface),
                  ),
                ),
                SizedBox(height: 8),
                Obx(
                  () => SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: controller.isSharing.value
                          ? null
                          : () {
                              controller.shareReferralCode();
                            },
                      icon: controller.isSharing.value
                          ? SizedBox(
                              width: 18,
                              height: 18,
                              child: const CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
                            )
                          : Icon(Icons.share, size: 18),
                      label: Text(
                        controller.isSharing.value ? "Sharing..." : "Share with Friends",
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.colors.primary,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15),
          Obx(
            () => controller.isLoading.value && controller.referralHistory.isEmpty
                ? Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: (width / 2) - 34),
                    child: CircularProgressIndicator(),
                  )
                : !controller.isLoading.value && controller.referralHistory.isEmpty
                ? Text(
                    "No referral history found",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: context.colors.onPrimary),
                  )
                : Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: context.colors.onPrimary,
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      boxShadow: [BoxShadow(color: context.colors.shadow, spreadRadius: 0, blurRadius: 12, offset: Offset(0, 2))],
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return Row(
                          children: [
                            Container(
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                color: context.colors.secondary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.all(Radius.circular(12)),
                              ),
                              child: Icon(Icons.person_outline, color: context.colors.secondaryFixed),
                            ),
                            SizedBox(width: 5),
                            Flexible(
                              child: SizedBox(
                                width: double.infinity,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      controller.referralHistory[index].referredUser?.name ?? "",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: context.colors.onSurface),
                                    ),
                                    Text(
                                      DateHelper().dateFormat(date: controller.referralHistory[index].createdAt ?? "", format: "dd MMM, yyyy"),
                                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: context.colors.onSurface),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 5),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "₹${controller.referralHistory[index].referralType == "referred" ? controller.referralHistory[index].rewardAmount : controller.referralHistory[index].referrarRewardAmount ?? 0}",
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: context.colors.scrim),
                                ),
                                Text(
                                  controller.referralHistory[index].rewardStatus?.toUpperCase() ?? "",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: getStatusColor(controller.referralHistory[index].rewardStatus ?? "", context),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 15);
                      },
                      itemCount: controller.referralHistory.length,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Color getStatusColor(String status, BuildContext context) {
    switch (status.toLowerCase()) {
      case "pending":
        return const Color(0xFFFF9800);
      case "processing":
        return Color(0xFF155DFC);
      case "shipped":
        return Color(0xFF379777);
      case "in transit":
        return const Color(0xFF2196F3);
      case "out for delivery":
        return const Color(0xFFFF9800);
      case "delivered":
        return Color(0xFF379777);
      case "cancelled":
        return Color(0xFFE7000B);
      case "returned":
        return Color(0xFFF54900);
      case "all":
      default:
        return Color(0xFF99A1AF);
    }
  }
}
