import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Error note and Retry button shown on the splash when the config could not be loaded.
class SplashError extends StatelessWidget {
  const SplashError({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final style = context.textStyles.bodyMedium?.copyWith(fontSize: 13, height: 19 / 13, color: colors.onErrorContainer);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          liveRegion: true,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: AppSpacing.s3),
            decoration: BoxDecoration(color: colors.errorContainer, borderRadius: AppRadius.mdAll),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Symbols.cloud_off_rounded, size: 24, color: colors.onErrorContainer),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('We couldn’t start Clarivance One', style: style?.copyWith(fontWeight: FontWeight.w700)),
                      Text('Check your connection and try again.', style: style),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s3),
        FilledButton.icon(
          onPressed: onRetry,
          icon: const Icon(Symbols.refresh_rounded, size: AppSizes.iconM),
          label: const Text('Retry'),
        ),
      ],
    );
  }
}
