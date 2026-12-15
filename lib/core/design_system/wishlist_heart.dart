import 'dart:async';

import 'package:drHeals/core/helper/dialog_helper.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/key.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/product/product_card_controller.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Wishlist toggle of a product card. It changes at once and goes back if the request fails.
class WishlistHeart extends StatefulWidget {
  const WishlistHeart({super.key, required this.product});

  final ProductData product;

  @override
  State<WishlistHeart> createState() => _WishlistHeartState();
}

class _WishlistHeartState extends State<WishlistHeart> {
  late final StreamSubscription<Map<String, dynamic>> _events;
  bool _busy = false;

  String get _wishId => widget.product.dynamicAttributes?.isInWishlist ?? '';

  @override
  void initState() {
    super.initState();
    _events = Get.find<SocketService>().stream.listen((event) {
      if (event['key'] != KeyUtil.wishAction || event['data']['productId'] != widget.product.id) return;
      // Kept on the model, so the heart is still right after the card scrolls away and back.
      if (widget.product.dynamicAttributes == null) widget.product.setDynamicAttributes = DynamicAttributes();
      setState(() => widget.product.dynamicAttributes!.setIsInWishlist = event['data']['wishId'] as String?);
    });
  }

  @override
  void dispose() {
    _events.cancel();
    super.dispose();
  }

  Future<void> _toggle() async {
    if (Get.find<AppController>().isGuest) {
      DialogHelper.showGuestLoginDialog(context);
      return;
    }
    if (_busy) return;
    setState(() => _busy = true);
    final controller = Get.find<ProductCardController>();
    final product = widget.product;
    try {
      if (_wishId.isNotEmpty) {
        await controller.removeFromWishList(_wishId, product.id ?? '');
      } else {
        await controller.addToWishList(
          product.id ?? '',
          variantId: product.hasVariants ?? false ? product.variants?.defaultVariantId : null,
        );
      }
      // Lets the success event update the model first.
      await Future<void>.delayed(Duration.zero);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final filled = _wishId.isNotEmpty != _busy;
    return Semantics(
      button: true,
      label: filled ? 'Remove from wishlist' : 'Add to wishlist',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _toggle,
        child: SizedBox.square(
          dimension: AppSizes.touchMin,
          child: Icon(
            Symbols.favorite_rounded,
            size: AppSizes.iconM,
            fill: filled ? 1 : 0,
            color: filled ? colors.error : colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
