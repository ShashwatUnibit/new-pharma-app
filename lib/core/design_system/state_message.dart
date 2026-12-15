import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

/// Icon disc, title, message and an optional action, for empty and failed states.
class StateMessage extends StatelessWidget {
  const StateMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.isError = false,
    this.action,
    this.tip,
  });

  final IconData icon;
  final String title;
  final String message;
  final bool isError;
  final Widget? action;
  final String? tip;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textStyles;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 132,
          height: 132,
          decoration: BoxDecoration(
            color: isError ? colors.errorContainer : colors.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 56, color: isError ? colors.error : colors.primary),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 280),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: AppSpacing.s2),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 280),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
        if (action != null) ...[const SizedBox(height: 20), action!],
        if (tip != null) ...[
          const SizedBox(height: AppSpacing.s8),
          Text(
            tip!,
            textAlign: TextAlign.center,
            style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ],
    );
  }
}
