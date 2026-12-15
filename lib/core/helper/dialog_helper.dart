import 'package:drHeals/core/design_system/app_button.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:flutter/material.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/theme.util.dart';

class DialogHelper {
  static void showGuestLoginDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        final colors = dialogContext.appColors;
        return Dialog(
          child: SizedBox(
            width: AppSizes.dialogWidth,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(color: colors.primaryContainer, shape: BoxShape.circle),
                    child: Icon(Symbols.lock_rounded, size: AppSizes.iconL, color: colors.onPrimaryContainer),
                  ),
                  const SizedBox(height: AppSpacing.s3),
                  Text(
                    "Login Required",
                    style: dialogContext.textStyles.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Please login or create an account to access this feature.",
                    textAlign: TextAlign.center,
                    style: dialogContext.textStyles.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    spacing: AppSpacing.s2,
                    children: [
                      Expanded(
                        child: AppButton.outlined(label: "Cancel", onPressed: () => Navigator.of(dialogContext).pop()),
                      ),
                      Expanded(
                        child: AppButton(
                          label: "Login",
                          onPressed: () {
                            Navigator.of(dialogContext).pop();
                            appRouter.pushNamed(AppRoutes.login);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
