import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

/// "OR" between two lines.
class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s3,
      children: [
        const Expanded(child: Divider()),
        Text(
          'OR',
          style: context.textStyles.bodyMedium?.copyWith(
            fontSize: 13,
            height: 16 / 13,
            color: context.appColors.onSurfaceVariant,
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}
