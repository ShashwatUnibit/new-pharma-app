import 'package:flutter/material.dart';
import '../helper/lottie.helper.dart';
import '../routes/app_router.dart';
import '../utils/asset.util.dart';
import '../utils/theme.util.dart';

enum PaymentStatus { success, failed, pending }

class PaymentStatusBottomSheet extends StatelessWidget {
  final PaymentStatus status;
  final String? title;
  final String? message;
  final VoidCallback? onClose;

  const PaymentStatusBottomSheet({super.key, required this.status, this.title, this.message, this.onClose});

  static void show({required PaymentStatus status, String? title, String? message, VoidCallback? onClose}) {
    showModalBottomSheet(
      context: navigatorKey.currentContext!,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => PaymentStatusBottomSheet(status: status, title: title, message: message, onClose: onClose),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isSuccess = status == PaymentStatus.success;
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: context.colors.outline, borderRadius: BorderRadius.circular(2)),
            ),
            const SizedBox(height: 10),

            // Lottie Animation
            LottieHelper.showLottie(
              animationAsset: _getAnimationAsset(),
              width: 200 + (isSuccess ? 100 : 0),
              height: 200 + (isSuccess ? 100 : 0),
              fit: BoxFit.contain,
            ),

            // Title
            if (isSuccess) ...[
              Text(
                title ?? _getDefaultTitle(context),
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],

            // Message
            const SizedBox(height: 12),
            Text(
              message ?? _getDefaultMessage(context),
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // Action Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  if (onClose != null) {
                    onClose!();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _getButtonColor(),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  _getButtonText(context),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getAnimationAsset() {
    switch (status) {
      case PaymentStatus.success:
        return AssetUtil.successAnimation();
      case PaymentStatus.failed:
        return AssetUtil.failedAnimation();
      case PaymentStatus.pending:
        return AssetUtil.pendingAnimation();
    }
  }

  String _getDefaultTitle(BuildContext context) {
    switch (status) {
      case PaymentStatus.success:
        return 'payment_successful';
      case PaymentStatus.failed:
        return 'payment_failed';
      case PaymentStatus.pending:
        return 'payment_pending';
    }
  }

  String _getDefaultMessage(BuildContext context) {
    switch (status) {
      case PaymentStatus.success:
        return 'payment_success_msg';
      case PaymentStatus.failed:
        return 'payment_failed_msg';
      case PaymentStatus.pending:
        return 'payment_pending_msg';
    }
  }

  Color _getButtonColor() {
    switch (status) {
      case PaymentStatus.success:
        return Colors.green;
      case PaymentStatus.failed:
        return Colors.red;
      case PaymentStatus.pending:
        return Colors.orange;
    }
  }

  String _getButtonText(BuildContext context) {
    switch (status) {
      case PaymentStatus.success:
        return 'done';
      case PaymentStatus.failed:
        return 'try_again';
      case PaymentStatus.pending:
        return 'ok';
    }
  }
}
