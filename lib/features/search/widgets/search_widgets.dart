import 'package:drHeals/core/design_system/skeleton.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/category.model.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

class RecentSearchTile extends StatelessWidget {
  const RecentSearchTile({super.key, required this.query, required this.onTap, required this.onDelete});

  final String query;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.only(left: AppSpacing.screenPadding, right: 4),
        child: Row(
          children: [
            Icon(Symbols.history_rounded, size: AppSizes.iconM, color: colors.onSurfaceVariant),
            const SizedBox(width: AppSpacing.s3),
            Expanded(
              child: Text(
                query,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.bodyLarge?.copyWith(
                  fontSize: 15,
                  height: 20 / 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            IconButton(
              onPressed: onDelete,
              tooltip: 'Remove $query',
              constraints: const BoxConstraints.tightFor(width: AppSizes.touchMin, height: AppSizes.touchMin),
              icon: Icon(Symbols.close_rounded, size: AppSizes.iconM, color: colors.onSurface),
            ),
          ],
        ),
      ),
    );
  }
}

/// 36 dp pill with a thin border: popular searches, category filters and the sort button.
class SearchChip extends StatelessWidget {
  const SearchChip({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.trailingIcon,
    this.selected = false,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final color = selected ? colors.primary : colors.onSurface;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? colors.primaryContainer : colors.surface,
        shape: StadiumBorder(
          side: BorderSide(
            color: selected ? colors.primary : colors.outlineVariant,
            width: selected ? AppBorder.control : AppBorder.hairline,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 36),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[Icon(icon, size: AppSizes.iconM, color: color), const SizedBox(width: 6)],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.bodyMedium?.copyWith(
                      color: color,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
                if (trailingIcon != null) ...[
                  const SizedBox(width: 6),
                  Icon(trailingIcon, size: AppSizes.iconM, color: color),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Horizontal row of tinted category tiles with the name below.
class PopularCategories extends StatelessWidget {
  const PopularCategories({super.key, required this.categories, required this.onTap});

  static const double _size = 74;

  final List<Categories> categories;
  final ValueChanged<Categories> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final tints = [
      colors.primaryContainer,
      colors.infoContainer,
      colors.rxContainer,
      colors.accentContainer,
      colors.warningContainer,
      colors.errorContainer,
      colors.successContainer,
    ];
    return SizedBox(
      height: _size + 8 + MediaQuery.textScalerOf(context).scale(18) * 2,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.s3),
        itemBuilder: (context, index) {
          final category = categories[index];
          return Semantics(
            button: true,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap(category),
              child: SizedBox(
                width: _size,
                child: Column(
                  children: [
                    CacheNetworkImageHelper.getImage(
                      category.icon ?? '',
                      _size,
                      _size,
                      color: tints[index % tints.length],
                      borderColor: colors.outlineVariant,
                      borderWidth: 1,
                      borderRadius: 12,
                      padding: 18,
                      boxFit: BoxFit.contain,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      category.name ?? '',
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.bodyMedium?.copyWith(fontSize: 13, height: 18 / 13),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// "Searching…" with placeholder product cards.
class SearchSkeleton extends StatelessWidget {
  const SearchSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 10, AppSpacing.screenPadding, AppSpacing.s4),
      children: [
        Text(
          'Searching…',
          style: context.textStyles.bodySmall?.copyWith(color: context.appColors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.s3),
        for (var i = 0; i < 4; i++)
          const Padding(padding: EdgeInsets.only(bottom: AppSpacing.s3), child: _SkeletonCard()),
      ],
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    Widget bar(double widthFactor, double height) => FractionallySizedBox(
      widthFactor: widthFactor,
      child: SkeletonBox(height: height, radius: height / 2),
    );
    return Container(
      height: 104,
      padding: const EdgeInsets.only(left: 11, right: 13),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
        boxShadow: context.appShadows.s2,
      ),
      child: SkeletonGroup(
        child: Row(
          children: [
            const SkeletonBox(width: 70, height: 70),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [bar(0.8, 14), const SizedBox(height: 8), bar(0.5, 12), const SizedBox(height: 12), bar(0.35, 20)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
