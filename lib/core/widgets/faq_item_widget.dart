import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

// ---------- FAQ Item ----------

Widget faqItem(BuildContext context, {required int index, required String question, required String answer, required bool isOpen, required VoidCallback onTap, String? category}) {
  final colors = context.colors;

  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.5)),
      color: colors.surface,
    ),
    child: InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: colors.primary.withValues(alpha: 0.1), shape: BoxShape.circle),
                  child: Icon(Icons.help_outline_rounded, size: 18, color: colors.primary),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        question,
                        style: context.textStyles.titleMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: colors.onSurface),
                      ),
                      if (category != null) ...[const SizedBox(height: 4), Text(category, style: context.textStyles.bodySmall?.copyWith(color: colors.onSurface.withValues(alpha: 0.5), fontSize: 12))],
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Icon(isOpen ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded, color: colors.onSurface.withValues(alpha: 0.5), size: 24),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              child: isOpen
                  ? Padding(
                      padding: const EdgeInsets.only(top: 14, left: 48),
                      child: Text(answer, style: context.textStyles.bodyMedium?.copyWith(color: colors.onSurface.withValues(alpha: 0.7), height: 1.5)),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    ),
  );
}
