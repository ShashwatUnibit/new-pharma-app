import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Live search field with the back arrow inside. [showEta] attaches the delivery strip below it,
/// [searching] runs a progress line along its bottom edge.
class SearchHeader extends StatelessWidget {
  const SearchHeader({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
    required this.onBack,
    required this.showEta,
    required this.searching,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onClear;
  final VoidCallback onBack;
  final bool showEta;
  final bool searching;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final style = context.textStyles.bodyLarge;
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, AppSpacing.s3, AppSpacing.screenPadding, 0),
      child: Stack(
        children: [
          Container(
            constraints: const BoxConstraints(minHeight: AppSizes.fieldHeight),
            margin: EdgeInsets.only(bottom: showEta ? 32 : 0),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: AppRadius.mdAll,
              border: Border.all(color: colors.primary, width: AppBorder.control),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: onBack,
                  tooltip: 'Back',
                  constraints: const BoxConstraints.tightFor(width: AppSizes.touchMin, height: AppSizes.touchMin),
                  icon: Icon(Symbols.arrow_back_rounded, size: AppSizes.iconL, color: colors.primary),
                ),
                Expanded(
                  child: TextField(
                    controller: controller,
                    onChanged: onChanged,
                    onSubmitted: onSubmitted,
                    textInputAction: TextInputAction.search,
                    autofocus: true,
                    style: style,
                    decoration: InputDecoration(
                      hintText: 'Search medicines, brands...',
                      hintMaxLines: 1,
                      hintStyle: style?.copyWith(color: colors.onSurfaceVariant),
                      isCollapsed: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
                if (showEta)
                  const SizedBox(width: AppSpacing.s3)
                else
                  IconButton(
                    onPressed: onClear,
                    tooltip: 'Clear',
                    constraints: const BoxConstraints.tightFor(width: 46, height: AppSizes.touchMin),
                    icon: Icon(Symbols.close_rounded, size: AppSizes.iconM, color: colors.onSurfaceVariant),
                  ),
              ],
            ),
          ),
          if (showEta)
            const Positioned(left: 0, right: 0, bottom: 0, height: 42, child: IgnorePointer(child: _EtaStrip())),
          if (searching)
            Positioned(
              left: AppRadius.md,
              right: AppRadius.md,
              bottom: 0,
              child: LinearProgressIndicator(
                minHeight: 2,
                color: colors.primary,
                backgroundColor: colors.primaryContainer,
              ),
            ),
        ],
      ),
    );
  }
}

class _EtaStrip extends StatelessWidget {
  const _EtaStrip();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final style = context.textStyles.bodyMedium;
    return Container(
      padding: const EdgeInsets.fromLTRB(AppSpacing.s3, 14, AppSpacing.s3, 7),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(AppRadius.md)),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          children: [
            Text('Medicines delivered in ', style: style?.copyWith(color: colors.onPrimaryContainer)),
            Icon(Symbols.bolt_rounded, size: 18, fill: 1, color: colors.primary),
            Text('60 mins', style: style?.copyWith(fontWeight: FontWeight.w700, color: colors.primary)),
          ],
        ),
      ),
    );
  }
}
