import 'package:drHeals/core/design_system/skeleton.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';

/// Placeholder for all server blocks while the layout loads.
class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        HomeBlockSkeleton(type: 'text'),
        HomeBlockSkeleton(type: 'categories'),
      ],
    );
  }
}

/// Placeholder for one server block of the given layout [type].
class HomeBlockSkeleton extends StatelessWidget {
  const HomeBlockSkeleton({super.key, required this.type});

  final String? type;

  @override
  Widget build(BuildContext context) {
    return SkeletonGroup(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
        child: switch (type) {
          'text' => const Padding(
            padding: EdgeInsets.only(top: 22),
            child: SkeletonBox(width: double.infinity, height: 130, radius: 12),
          ),
          'categories' => const _CategorySkeleton(),
          'hero' => const Padding(
            padding: EdgeInsets.only(top: AppSpacing.sectionGap),
            child: SkeletonBox(width: double.infinity, height: 173, radius: 16),
          ),
          _ => const Padding(
            padding: EdgeInsets.only(top: AppSpacing.sectionGap),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s3,
              children: [
                SkeletonBox(width: 144, height: 14, radius: 7),
                SkeletonBox(width: double.infinity, height: 118, radius: 16),
              ],
            ),
          ),
        },
      ),
    );
  }
}

class _CategorySkeleton extends StatelessWidget {
  const _CategorySkeleton();

  @override
  Widget build(BuildContext context) {
    const tile = Expanded(child: SkeletonBox(height: 118, radius: 8));
    return const Column(
      children: [
        SizedBox(height: 28),
        SkeletonBox(width: 144, height: 14, radius: 7),
        SizedBox(height: AppSpacing.s3),
        Row(spacing: 10, children: [tile, tile, tile]),
        SizedBox(height: 10),
        Row(spacing: 10, children: [tile, tile, tile]),
      ],
    );
  }
}
