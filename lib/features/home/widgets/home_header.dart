import 'dart:async';

import 'package:drHeals/core/const/data.const.dart';
import 'package:drHeals/core/helper/dialog_helper.dart';
import 'package:drHeals/core/helper/sharedPreferences.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/address/bottomSheet/address_bottom_sheet.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Greeting, delivery address, wallet, cart, profile and the search button.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(AppSpacing.screenPadding, 14, AppSpacing.screenPadding, 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _Greeting()),
                  SizedBox(width: AppSpacing.s2),
                  _CartButton(),
                  SizedBox(width: 10),
                  _ProfileButton(),
                ],
              ),
            ),
            _SearchButton(),
          ],
        ),
        Positioned(
          left: AppSpacing.screenPadding,
          right: AppSpacing.screenPadding,
          // Right under the three text lines of the greeting.
          top: 16 + MediaQuery.textScalerOf(context).scale(68),
          child: const _AddressTip(),
        ),
      ],
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textStyles;
    final appController = Get.find<AppController>();
    final accent = text.titleSmall?.copyWith(color: colors.primary);

    return Obx(() {
      final user = appController.state.userData;
      final isGuest = appController.isGuest;
      final address = appController.defaultAddress.value;
      final name = (user.username ?? '').trim().split(' ').first;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              text: 'Hello ',
              children: [
                TextSpan(
                  text: isGuest || name.isEmpty ? 'there' : name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.bodyLarge?.copyWith(fontSize: 17, height: 22 / 17),
          ),
          Semantics(
            button: true,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _onAddressTap(context, appController),
              child: Padding(
                padding: const EdgeInsets.only(top: 2, bottom: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        address.id == null ? 'Add Address' : '${address.city}, India',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: accent?.copyWith(fontSize: 15, height: 20 / 15),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(Symbols.keyboard_arrow_down_rounded, size: AppSizes.iconM, color: colors.primary),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: isGuest ? null : MediaQuery.textScalerOf(context).scale(26),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Text('Delivery in ', style: text.bodyMedium),
                  Icon(Symbols.bolt_rounded, size: 17, fill: 1, color: colors.primary),
                  const SizedBox(width: 1),
                  Text('60 Mins', style: accent),
                  if (!isGuest) ...[const SizedBox(width: 10), _WalletChip(user.wallet ?? 0)],
                ],
              ),
            ),
          ),
        ],
      );
    });
  }

  void _onAddressTap(BuildContext context, AppController appController) {
    final addressId = appController.defaultAddress.value.id;
    if (addressId != null) {
      showAddressBottomSheet(context, selectedId: addressId);
    } else if (appController.isGuest) {
      DialogHelper.showGuestLoginDialog(context);
    } else {
      appRouter.pushNamed(AppRoutes.myAddresses);
    }
  }
}

class _WalletChip extends StatelessWidget {
  const _WalletChip(this.balance);

  final num balance;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final amount = NumberUtil.getCommaFormattedNumber(balance);
    return Semantics(
      button: true,
      label: 'Wallet, ₹$amount',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => appRouter.pushNamed(AppRoutes.wallet),
        child: Container(
          constraints: const BoxConstraints(minHeight: 26),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            borderRadius: AppRadius.pillAll,
            border: Border.all(color: colors.primary, width: AppBorder.control),
          ),
          child: Row(
            spacing: 3,
            children: [
              Icon(Symbols.account_balance_wallet_rounded, size: 15, color: colors.primary),
              Text(
                '₹$amount',
                style: context.textStyles.bodySmall?.copyWith(fontWeight: FontWeight.w700, color: colors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartButton extends StatelessWidget {
  const _CartButton();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Obx(() {
      final count = Get.find<AppController>().state.cartCount;
      return _CircleButton(
        icon: Symbols.shopping_cart_rounded,
        label: count == 0 ? 'Cart' : 'Cart, $count ${count == 1 ? 'item' : 'items'}',
        onTap: () => appRouter.pushNamed(AppRoutes.cart),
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

class _ProfileButton extends StatelessWidget {
  const _ProfileButton();

  @override
  Widget build(BuildContext context) {
    return _CircleButton(
      icon: Symbols.person_rounded,
      filled: true,
      label: 'Profile',
      onTap: () {
        if (Get.find<AppController>().isGuest) {
          DialogHelper.showGuestLoginDialog(context);
          return;
        }
        appRouter.pushNamed(AppRoutes.profileMenu);
      },
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.label, required this.onTap, this.filled = false, this.badge});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool filled;
  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: colors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: colors.primary, width: 2),
              ),
              child: Icon(icon, size: AppSizes.iconL, fill: filled ? 1 : 0, color: colors.primary),
            ),
            if (badge != null) Positioned(top: -2, right: -2, child: badge!),
          ],
        ),
      ),
    );
  }
}

class _SearchButton extends StatefulWidget {
  const _SearchButton();

  @override
  State<_SearchButton> createState() => _SearchButtonState();
}

class _SearchButtonState extends State<_SearchButton> {
  static const _hints = ['Medicine', 'Vitamins', 'Diapers'];

  late final Timer _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) => setState(() => _index = (_index + 1) % _hints.length));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final style = context.textStyles.bodyLarge;
    return Semantics(
      button: true,
      label: 'Search medicines and brands',
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => appRouter.pushNamed(AppRoutes.search),
        child: Container(
          constraints: const BoxConstraints(minHeight: 52),
          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
          padding: const EdgeInsets.only(left: 12.5, right: AppSpacing.s2),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: AppRadius.mdAll,
            border: Border.all(color: colors.primary, width: AppBorder.control),
          ),
          child: Row(
            children: [
              Icon(Symbols.search_rounded, size: AppSizes.iconL, color: colors.primary),
              const SizedBox(width: AppSpacing.s3),
              Text('Search For', style: style?.copyWith(color: colors.onSurfaceVariant)),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: AnimatedSwitcher(
                  duration: AppDurations.page,
                  layoutBuilder: (current, previous) =>
                      Stack(alignment: Alignment.centerLeft, children: [...previous, ?current]),
                  child: Text(
                    _hints[_index],
                    key: ValueKey(_index),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: style?.copyWith(fontWeight: FontWeight.w600, color: colors.primary),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One-time tip under the address line. Goes away on tap or after a few seconds.
class _AddressTip extends StatefulWidget {
  const _AddressTip();

  @override
  State<_AddressTip> createState() => _AddressTipState();
}

class _AddressTipState extends State<_AddressTip> {
  final _prefs = SharedPreferencesHelper.instance;
  late bool _pending = !(_prefs.getBool(DataConst.homeAddressTipShown) ?? false);
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _hide() {
    _timer?.cancel();
    if (mounted) setState(() => _pending = false);
  }

  @override
  Widget build(BuildContext context) {
    if (!_pending) return const SizedBox.shrink();
    return Obx(() {
      // Waits for an address, because the tip points at it.
      if (Get.find<AppController>().defaultAddress.value.id == null) return const SizedBox.shrink();
      if (_timer == null) {
        _timer = Timer(const Duration(seconds: 6), _hide);
        _prefs.setBool(DataConst.homeAddressTipShown, true);
      }
      final colors = context.appColors;
      return Align(
        alignment: Alignment.centerLeft,
        child: GestureDetector(
          onTap: _hide,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 24),
                child: CustomPaint(size: const Size(16, 8), painter: _TipArrowPainter(colors.onSurface)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s3, vertical: 7),
                decoration: BoxDecoration(color: colors.onSurface, borderRadius: BorderRadius.circular(8)),
                child: Text(
                  'Your order will be delivered here',
                  style: context.textStyles.bodyMedium?.copyWith(fontSize: 13, height: 18 / 13, color: colors.surface),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _TipArrowPainter extends CustomPainter {
  const _TipArrowPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_TipArrowPainter oldDelegate) => oldDelegate.color != color;
}
