import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Full-screen blocking message: illustration disc, title, body, one action and a footnote.
class StatusPage extends StatelessWidget {
  const StatusPage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.actionIcon,
    required this.actionLabel,
    required this.onAction,
    required this.footnote,
  });

  final IconData icon;
  final String title;
  final String message;
  final IconData actionIcon;
  final String actionLabel;
  final VoidCallback onAction;
  final String footnote;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textStyles;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: context.plainSystemBars,
      child: Scaffold(
        backgroundColor: colors.surface,
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
            child: Column(
              children: [
                const SizedBox(height: AppSpacing.s8),
                Container(
                  width: 132,
                  height: 132,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: colors.primaryContainer, shape: BoxShape.circle),
                  child: Icon(icon, size: 56, color: colors.primary),
                ),
                const SizedBox(height: 19),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 9),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 280),
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ),
                const SizedBox(height: AppSpacing.s5),
                FilledButton.icon(
                  onPressed: onAction,
                  icon: Icon(actionIcon, size: AppSizes.iconM),
                  label: Text(actionLabel),
                ),
                const SizedBox(height: 31),
                Text(
                  footnote,
                  textAlign: TextAlign.center,
                  style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
