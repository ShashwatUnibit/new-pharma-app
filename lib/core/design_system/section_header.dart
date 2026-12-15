import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

/// Section title with an optional "View All" link.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.onViewAll});

  final String title;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 0, AppSpacing.screenPadding, AppSpacing.s3),
      child: Row(
        spacing: AppSpacing.s3,
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.titleLarge?.copyWith(
                  fontSize: 17,
                  height: 22 / 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          if (onViewAll != null) ViewAllLink(onTap: onViewAll!),
        ],
      ),
    );
  }
}

class ViewAllLink extends StatelessWidget {
  const ViewAllLink({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Text('View All', style: context.textStyles.titleSmall?.copyWith(color: context.appColors.primary)),
      ),
    );
  }
}
