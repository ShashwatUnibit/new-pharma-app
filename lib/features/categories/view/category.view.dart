import 'package:drHeals/core/design_system/app_button.dart';
import 'package:drHeals/core/design_system/category_panel.dart';
import 'package:drHeals/core/design_system/circle_icon_button.dart';
import 'package:drHeals/core/design_system/ornament_heading.dart';
import 'package:drHeals/core/design_system/reference_bar.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/category.model.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

class AllCategoriesView extends StatelessWidget {
  const AllCategoriesView({super.key, required this.categoryItems});

  final List<BaseCategoryItem> categoryItems;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textStyles;
    return Scaffold(
      backgroundColor: colors.surface,
      appBar: const ReferenceBar(title: 'All Categories', trailing: CartCircleButton.compact()),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 0, AppSpacing.screenPadding, AppSpacing.s6),
          children: [
            Text(
              'Browse through our wide range of healthcare and wellness products',
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
            if (categoryItems.isNotEmpty) ...[
              const SizedBox(height: 18),
              const OrnamentHeading('Shop by Category'),
              const SizedBox(height: 3),
              Text(
                'Quality products for you',
                textAlign: TextAlign.center,
                style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 13),
              CategoryPanel(categories: categoryItems, showCounts: true),
            ],
            const SizedBox(height: 18),
            const _NeedHelpCard(),
            // The button adds 4 dp of touch area above itself.
            const SizedBox(height: AppSpacing.s2),
            AppButton.outlined(
              label: 'Contact Support',
              pill: true,
              onPressed: () => appRouter.pushNamed(AppRoutes.helpAndSupport),
            ),
          ],
        ),
      ),
    );
  }
}

class _NeedHelpCard extends StatelessWidget {
  const _NeedHelpCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textStyles;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: colors.surface, shape: BoxShape.circle),
            child: Icon(Symbols.support_agent_rounded, size: AppSizes.iconL, color: colors.primary),
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need Help?',
                  style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: colors.primary),
                ),
                const SizedBox(height: 1),
                Text(
                  'Can’t find what you’re looking for? Our customer support team is here to help!',
                  style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
