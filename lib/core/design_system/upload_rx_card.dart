import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// "Upload prescription" card. [actionNeeded] adds the red badge for an approved prescription.
class UploadRxCard extends StatelessWidget {
  const UploadRxCard({super.key, required this.onTap, this.actionNeeded = false})
    : subtitle = 'Get medicines fast!',
      arrow = false;

  /// Search page variant: an arrow instead of the "UPLOAD" pill.
  const UploadRxCard.arrow({super.key, required this.onTap})
    : subtitle = 'Place your order instantly!',
      arrow = true,
      actionNeeded = false;

  final VoidCallback onTap;
  final bool actionNeeded;
  final String subtitle;
  final bool arrow;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textStyles;
    // Narrow screens and large text need the room of the drawing.
    final showDrawing = context.widths / MediaQuery.textScalerOf(context).scale(1) >= 350;
    return Semantics(
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              constraints: const BoxConstraints(minHeight: 80),
              padding: EdgeInsets.fromLTRB(showDrawing ? 23 : 13, 11, 13, 11),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Row(
                children: [
                  if (showDrawing) ...[const _Clipboard(), const SizedBox(width: 14)],
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Upload prescription',
                          style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: colors.primary),
                        ),
                        const SizedBox(height: 1),
                        Text(subtitle, style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s3),
                  if (arrow)
                    Icon(Symbols.arrow_forward_rounded, size: 30, color: colors.primary)
                  else
                    Container(
                      constraints: const BoxConstraints(minHeight: 36),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(color: colors.primary, borderRadius: AppRadius.pillAll),
                      child: Center(
                        widthFactor: 1,
                        heightFactor: 1,
                        child: Text(
                          'UPLOAD',
                          style: text.titleSmall?.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                            color: colors.onPrimary,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (actionNeeded)
              Positioned(
                top: -9,
                right: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: 4),
                  decoration: BoxDecoration(color: colors.error, borderRadius: AppRadius.xsAll),
                  child: Text(
                    'Action Needed',
                    style: text.labelSmall?.copyWith(letterSpacing: 0.2, color: colors.onError),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Clipboard drawing with three checked lines.
class _Clipboard extends StatelessWidget {
  const _Clipboard();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    Widget box(double left, double top, double width, double height, Color color, double radius) => Positioned(
      left: left,
      top: top,
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(radius)),
      ),
    );
    return SizedBox(
      width: 44,
      height: 53,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 3,
            width: 36,
            height: 49,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: colors.primary, width: 2),
              ),
            ),
          ),
          box(10, 0, 16, 7, colors.primary, 3),
          for (final top in const [16.0, 25.0, 34.0]) ...[
            box(7, top, 22, 3, colors.outlineVariant, 1.5),
            box(2, top - 1, 4, 5, colors.success, 2),
          ],
          box(29, 38, 15, 15, colors.accent, 7.5),
        ],
      ),
    );
  }
}
