import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Page header: back chevron, large title and an optional [trailing] action.
class ReferenceBar extends StatelessWidget implements PreferredSizeWidget {
  const ReferenceBar({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Size get preferredSize => const Size.fromHeight(AppSizes.appBarHeight);

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: context.plainSystemBars,
      child: ColoredBox(
        color: colors.surface,
        child: SafeArea(
          bottom: false,
          child: Container(
            height: AppSizes.appBarHeight,
            padding: const EdgeInsets.only(left: AppSpacing.s2, right: AppSpacing.s3),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => appRouter.pop(),
                  tooltip: 'Back',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(width: AppSizes.touchMin, height: AppSizes.touchMin),
                  icon: Icon(Symbols.chevron_left_rounded, size: AppSizes.iconXl, color: colors.onSurface),
                ),
                const SizedBox(width: AppSpacing.s2),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.headlineMedium,
                    ),
                  ),
                ),
                if (trailing != null) ...[const SizedBox(width: AppSpacing.s1), trailing!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
