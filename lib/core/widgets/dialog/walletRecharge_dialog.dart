import 'package:flutter/material.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/payment/razorpay.controller.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/walletRecharge.model.dart';
import 'package:drHeals/services/app_service.dart';

class WalletRechargeDialog extends StatelessWidget {
  WalletRechargeDialog({super.key});

  final TextEditingController _amountController = TextEditingController();

  static void show(BuildContext context) {
    showDialog(context: context, barrierDismissible: false, builder: (context) => WalletRechargeDialog());
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recharge Wallet",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ButtonStyle(visualDensity: VisualDensity.compact, tapTargetSize: MaterialTapTargetSize.shrinkWrap, padding: WidgetStatePropertyAll(EdgeInsets.zero)),
                  icon: const Icon(Icons.close),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text("Enter the amount you want to add to your wallet balance.", style: TextStyle(color: Color(0xFF64748B), height: 1.5)),
            const SizedBox(height: 24),
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: "₹ Enter Amount",
                hintStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF64748B), height: 1.5),
                prefixStyle: context.textStyles.titleMedium?.copyWith(color: context.colors.onSurface, fontWeight: FontWeight.bold),
                filled: true,
                fillColor: context.colors.surfaceContainerHighest.withValues(alpha: 0.3),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: context.colors.onSurface),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: context.colors.primary, width: 1.5),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              ),
              style: context.textStyles.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _recharge(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.colors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text("Add Money", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _recharge(BuildContext context) async {
    final amountText = _amountController.text.trim();
    if (amountText.isEmpty) {
      SnackBarHelper.error("Please enter amount");
      return;
    }
    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      SnackBarHelper.error("Please enter a valid amount");
      return;
    }

    try {
      LoadingPage.show();
      final resp = await ApiCall.post(UrlApi.addMoney, {"amount": amount});
      LoadingPage.close();
      LoggerUtil.instance.e(resp);
      WalletRechargeModel walletRechargeModel = WalletRechargeModel.fromJson(resp);
      if (walletRechargeModel.status == "success" && walletRechargeModel.data != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          navigatorKey.currentState?.pop();
        });
        final razorpayController = Get.put(RazorpayController());
        final appController = Get.find<AppController>();
        razorpayController.openWalletRecharge(
          walletRechargeData: walletRechargeModel.data!,
          contactNumber: appController.state.userData.mobile ?? "",
        );
      } else {
        SnackBarHelper.error(walletRechargeModel.message ?? "Failed to initiate recharge");
      }
    } catch (e) {
      SnackBarHelper.error("Something went wrong");
      Logger().e(e);
    } finally {
      LoadingPage.close();
    }
  }
}
