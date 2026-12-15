import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

/// "OR" between the search field and the prescription card.
class SectionOrDivider extends StatelessWidget {
  const SectionOrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final line = Expanded(child: Container(height: 1, color: colors.outline.withValues(alpha: 0.6)));
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 14, AppSpacing.screenPadding, 13),
      child: Row(
        spacing: 6,
        children: [
          line,
          Text('OR', style: context.textStyles.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
          line,
        ],
      ),
    );
  }
}
