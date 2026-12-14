import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:flutter/material.dart';

void showAddressActionConfirmationDialog(BuildContext context, {required String title, required String content, required VoidCallback onConfirm}) {
  final colors = context.colors;

  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: colors.surface,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----------Icon Header----------
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: colors.primary.withValues(alpha: 0.1), shape: BoxShape.circle),
                child: Icon(Icons.help_outline_rounded, color: colors.primary, size: 34),
              ),
              const SizedBox(height: 16),

              //----------Title----------
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: colors.onSurface),
              ),
              const SizedBox(height: 10),

              //----------Description----------
              Text(
                content,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, height: 1.5, color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 24),

              // ----------Buttons-----------
              Row(
                children: [
                  Expanded(
                    child: MainButton(
                      text: "Cancel",
                      buttonColor: colors.primaryContainer,
                      onButtonColor: colors.onSurface,
                      onPressed: () => Navigator.of(context).pop(),
                      height: 40,
                      borderColor: colors.outline,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: MainButton(
                      text: "Confirm",
                      onPressed: () {
                        Navigator.of(context).pop();
                        onConfirm();
                      },
                      height: 40,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
