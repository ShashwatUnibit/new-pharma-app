import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Dark strip at the top of a page while the device has no connection.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final style = context.textStyles.bodyMedium?.copyWith(
      fontSize: 13,
      height: 18 / 13,
      fontWeight: FontWeight.w500,
      color: colors.surface,
    );
    return Semantics(
      liveRegion: true,
      child: Container(
        color: colors.onSurface,
        constraints: const BoxConstraints(minHeight: 40),
        padding: const EdgeInsets.only(left: AppSpacing.s4),
        child: Row(
          children: [
            Icon(Symbols.wifi_off_rounded, size: AppSizes.iconM, color: colors.surface),
            const SizedBox(width: AppSpacing.s2),
            Expanded(child: Text('You’re offline. Showing saved info.', style: style)),
            Semantics(
              button: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onRetry,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: 11),
                  child: Text(
                    'Retry',
                    style: style?.copyWith(fontWeight: FontWeight.w700, color: colors.accent),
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
