import 'package:drHeals/core/design_system/state_message.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Card for a section that could not load, with a Retry button.
class ErrorStateCard extends StatelessWidget {
  const ErrorStateCard({super.key, required this.title, required this.message, required this.onRetry});

  final String title;
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6, vertical: 31),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.appColors.outlineVariant),
      ),
      child: StateMessage(
        icon: Symbols.cloud_off_rounded,
        title: title,
        message: message,
        isError: true,
        action: FilledButton.icon(
          onPressed: onRetry,
          icon: const Icon(Symbols.refresh_rounded, size: AppSizes.iconM),
          label: const Text('Retry'),
        ),
      ),
    );
  }
}
