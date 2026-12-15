import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Outlined round icon button with an optional badge on its top right.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.filled = false,
    this.badge,
    this.size = 44,
    this.iconSize = AppSizes.iconL,
    this.hitPadding = EdgeInsets.zero,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool filled;
  final Widget? badge;
  final double size;
  final double iconSize;

  /// Extra tappable space around the circle.
  final EdgeInsets hitPadding;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: hitPadding,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: colors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.primary, width: 2),
                ),
                child: Icon(icon, size: iconSize, fill: filled ? 1 : 0, color: colors.primary),
              ),
              if (badge != null) Positioned(top: -2, right: -2, child: badge!),
            ],
          ),
        ),
      ),
    );
  }
}

/// Opens the cart and shows the live item count.
class CartCircleButton extends StatelessWidget {
  const CartCircleButton({super.key}) : _compact = false;

  /// 40 dp version for the reference bar, with a 48 dp touch area.
  const CartCircleButton.compact({super.key}) : _compact = true;

  final bool _compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Obx(() {
      final count = Get.find<AppController>().state.cartCount;
      return CircleIconButton(
        icon: Symbols.shopping_cart_rounded,
        label: count == 0 ? 'Cart' : 'Cart, $count ${count == 1 ? 'item' : 'items'}',
        onTap: () => appRouter.pushNamed(AppRoutes.cart),
        size: _compact ? 40 : 44,
        iconSize: _compact ? AppSizes.iconM : AppSizes.iconL,
        hitPadding: _compact ? const EdgeInsets.all(AppSpacing.s1) : EdgeInsets.zero,
        badge: count == 0
            ? null
            : Container(
                constraints: const BoxConstraints(minWidth: 22, minHeight: 22),
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(
                  color: colors.error,
                  borderRadius: AppRadius.pillAll,
                  border: Border.all(color: colors.surface, width: 2),
                ),
                child: Text(
                  count > 99 ? '99+' : '$count',
                  textAlign: TextAlign.center,
                  style: context.textStyles.labelSmall?.copyWith(letterSpacing: 0, color: colors.onError),
                ),
              ),
      );
    });
  }
}
