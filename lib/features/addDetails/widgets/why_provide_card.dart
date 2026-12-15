import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// "Why provide this info?" card with its check bullets.
class WhyProvideCard extends StatelessWidget {
  const WhyProvideCard({super.key});

  static const List<String> _reasons = [
    'Get personalized medicine recommendations',
    'Receive order updates via email',
    'Faster checkout experience',
    'Special offers & health tips',
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textStyles = context.textStyles;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(color: colors.primaryContainer, borderRadius: AppRadius.mdAll),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Why provide this info?', style: textStyles.titleSmall?.copyWith(color: colors.onPrimaryContainer)),
          const SizedBox(height: 10),
          for (final (index, reason) in _reasons.indexed)
            Padding(
              padding: EdgeInsets.only(top: index == 0 ? 0 : AppSpacing.s2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Icon(Symbols.check_circle_rounded, fill: 1, size: AppSizes.iconM, color: colors.primary),
                  Expanded(
                    child: Text(reason, style: textStyles.bodyMedium?.copyWith(color: colors.onPrimaryContainer)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
