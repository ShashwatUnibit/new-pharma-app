import 'dart:async';
import 'package:get/get.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:flutter/material.dart';

bool _noInternetDialogOpen = false;

class _CountdownController extends GetxController {
  final count = 10.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (count.value <= 1) {
        _timer?.cancel();
        return;
      }
      count.value--;
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}

void showNoInternetDialog({
  required VoidCallback onLeaveChat,
  String title = "No Internet Connection",
  String message = "Your internet connection is lost. Please reconnect to continue chatting.",
}) {
  final context = navigatorKey.currentContext!;

  if (_noInternetDialogOpen) return;
  _noInternetDialogOpen = true;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) {
      return NoInternetDialog(title: title, message: message, onLeaveChat: onLeaveChat);
    },
  ).then((_) {
    _noInternetDialogOpen = false;
    if (Get.isRegistered<_CountdownController>()) {
      Get.delete<_CountdownController>();
    }
  });
}

class NoInternetDialog extends StatelessWidget {
  const NoInternetDialog({super.key, required this.onLeaveChat, required this.title, required this.message});

  final VoidCallback onLeaveChat;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final controller = Get.put(_CountdownController());

    return PopScope(
      canPop: false,
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: colors.surface,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(color: colors.primary.withValues(alpha: 0.1), shape: BoxShape.circle),
                child: Icon(Icons.wifi_off_rounded, color: colors.primary, size: 28),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: colors.onSurface),
              ),
              const SizedBox(height: 10),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, height: 1.5, color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 12),
              Obx(() => Text(
                "Retrying in ${controller.count.value} s",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: colors.onSurfaceVariant),
              )),
              const SizedBox(height: 24),
              MainButton(
                text: "Leave Chat",
                buttonColor: colors.error,
                onButtonColor: colors.onError,
                onPressed: () {
                  closeNoInternetDialog();
                  onLeaveChat();
                },
                height: 40,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void closeNoInternetDialog() {
  final context = navigatorKey.currentContext;
  if (context == null || !_noInternetDialogOpen) return;
  if (Navigator.of(context, rootNavigator: true).canPop()) {
    Navigator.of(context, rootNavigator: true).pop();
  }
  _noInternetDialogOpen = false;
}
