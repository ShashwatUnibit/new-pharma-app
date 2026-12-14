import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/utils/theme.util.dart';
import '../../../services/data_service.dart';
import '../controller/prescription_controller.dart';
import 'newUpload.page.dart';
import 'pendingOrders.page.dart';

class UploadPrescriptionView extends StatelessWidget {
  UploadPrescriptionView({super.key});

  final PrescriptionController controller = PrescriptionController();

  @override
  Widget build(BuildContext context) {
    controller.onInitialize();
    return SafeArea(
      top: false,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          appRouter.goNamed(AppRoutes.home);
        },
        child: Scaffold(
          body: Column(
            children: [
              // Header with Gradient
              _buildHeader(context),

              // Tab Switcher
              _buildTabSwitcher(context, controller),

              // PageView Content
              Expanded(
                child: PageView(
                  controller: controller.pageController,
                  onPageChanged: (index) {
                    controller.rxSelectedTab.value = index;
                    if (index == 1) {
                      controller.fetchPrescription();
                    }
                  },
                  children: [
                    NewUploadPage(controller: controller),
                    PendingOrdersPage(controller: controller),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 10, bottom: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [context.colors.secondary, context.colors.secondaryFixed], begin: Alignment.centerLeft, end: Alignment.centerRight),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 10,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => appRouter.pop(),
            ),
          ),
          const Text(
            "Upload Prescription",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildTabSwitcher(BuildContext context, PrescriptionController controller) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 15, 20, 10),
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Obx(() {
        final selected = controller.rxSelectedTab.value;
        final isApproved = Get.find<DataController>().isPrescriptionApproved.value;
        return Row(
          children: [
            Expanded(child: _buildTabItem(context, "Upload New", selected == 0, () => controller.onTabChanged(0))),
            Expanded(child: _buildTabItem(context, "Pending Orders", selected == 1, () => controller.onTabChanged(1), showBadge: isApproved)),
          ],
        );
      }),
    );
  }

  Widget _buildTabItem(BuildContext context, String label, bool isSelected, VoidCallback onTap, {bool showBadge = false}) {
    return Stack(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 45,
            margin: const EdgeInsets.all(4),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: isSelected ? LinearGradient(colors: [context.colors.secondary, context.colors.secondaryFixed]) : null,
            ),
            child: Text(
              label,
              style: TextStyle(color: isSelected ? Colors.white : const Color(0xFF64748B), fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500, fontSize: 16),
            ),
          ),
        ),
        if (showBadge)
          Positioned(
            top: 5,
            right: 5,
            child: Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
            ),
          ),
      ],
    );
  }
}
