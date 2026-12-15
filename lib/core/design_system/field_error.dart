import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Error line under a field: icon plus text, so it does not rely on colour alone.
class FieldError extends StatelessWidget {
  const FieldError(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final color = context.appColors.error;
    return Semantics(
      liveRegion: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s1,
        children: [
          Icon(Symbols.error_rounded, size: AppSizes.iconS, color: color),
          Expanded(
            child: Text(message, style: context.textStyles.bodySmall?.copyWith(color: color)),
          ),
        ],
      ),
    );
  }
}
