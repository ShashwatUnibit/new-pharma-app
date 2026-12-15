import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Content of a modal bottom sheet: grab handle, title with a close button, then [child].
/// Open it with `showDragHandle: false`, because it draws its own handle.
class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({super.key, required this.title, required this.child});

  final String title;

  /// Fills the height left under the header.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      children: [
        const SizedBox(height: AppSpacing.s2),
        Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(color: colors.outlineVariant, borderRadius: AppRadius.pillAll),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.s5, 10, AppSpacing.s2, AppSpacing.s1),
          child: Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: context.textStyles.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.onSurface,
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                tooltip: 'Close',
                constraints: const BoxConstraints.tightFor(width: AppSizes.touchMin, height: AppSizes.touchMin),
                icon: Icon(Symbols.close_rounded, size: AppSizes.iconL, color: colors.onSurface),
              ),
            ],
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}
