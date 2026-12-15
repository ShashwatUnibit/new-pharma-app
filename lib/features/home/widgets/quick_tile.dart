import 'package:drHeals/core/design_system/arc_spinner.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

/// Shortcut tile under the prescription card. [loading] swaps the icon for a spinner.
class QuickTile extends StatelessWidget {
  const QuickTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.badge,
    this.loading = false,
    this.emergency = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String? badge;
  final bool loading;
  final bool emergency;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textStyles;
    return Semantics(
      button: true,
      child: GestureDetector(
        onTap: loading ? null : onTap,
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(11, 9, 5, 8),
              decoration: BoxDecoration(
                color: emergency ? colors.errorContainer : colors.primaryContainer,
                borderRadius: AppRadius.mdAll,
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: colors.surface, shape: BoxShape.circle),
                    child: loading
                        ? const ArcSpinner()
                        : Icon(icon, size: AppSizes.iconL, color: emergency ? colors.error : colors.primary),
                  ),
                  const SizedBox(height: 6),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      title,
                      style: text.titleSmall?.copyWith(
                        height: 18 / 14,
                        fontWeight: FontWeight.w700,
                        color: emergency ? colors.onErrorContainer : null,
                      ),
                    ),
                  ),
                  // Fixed height, so a subtitle that had to shrink keeps the tiles equal.
                  SizedBox(
                    height: MediaQuery.textScalerOf(context).scale(16),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(subtitle, style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
                    ),
                  ),
                ],
              ),
            ),
            if (badge != null)
              Positioned(
                top: 8,
                left: 6,
                right: 6,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.topRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: colors.surface, borderRadius: AppRadius.xsAll),
                    child: Text(
                      badge!,
                      style: text.labelSmall?.copyWith(
                        fontSize: 10,
                        height: 14 / 10,
                        letterSpacing: 0.2,
                        color: colors.onErrorContainer,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
