import 'package:drHeals/core/design_system/app_bottom_sheet.dart';
import 'package:drHeals/core/design_system/skeleton.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/address/add/add_address.dart';
import 'package:drHeals/core/widgets/address/bottomSheet/address_bottom_sheet_controller.dart';
import 'package:drHeals/core/widgets/address/card/address_radio_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Sheet height as part of the screen: 600 of 844 dp.
const double _heightFactor = 600 / 844;

Future<void> showAddressBottomSheet(BuildContext context, {required String selectedId}) async {
  final controller = Get.put(AddressBottomSheetController());

  WidgetsBinding.instance.addPostFrameCallback((_) {
    controller.init(selectedId);
  });

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: false,
    clipBehavior: Clip.antiAlias,
    builder: (ctx) => SizedBox(
      height: MediaQuery.sizeOf(ctx).height * _heightFactor,
      child: AppBottomSheet(
        title: 'Select Address',
        child: _AddressList(controller: controller, onAdd: () => showAddAddressDialog(context)),
      ),
    ),
  );
}

class _AddressList extends StatelessWidget {
  const _AddressList({required this.controller, required this.onAdd});

  final AddressBottomSheetController controller;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final state = controller.state;
      final addresses = state.addresses;
      return LazyLoadScrollView(
        onEndOfPage: controller.onScrollEnd,
        isLoading: state.isLoading,
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.s5,
            AppSpacing.s2,
            AppSpacing.s5,
            AppSpacing.s5 + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            _AddAddressButton(onPressed: onAdd),
            const SizedBox(height: AppSpacing.s3),
            for (final address in addresses)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AddressRadioCard(
                  address: address,
                  selected: address.id == state.selectedAddressId,
                  onTap: () => controller.selectAddress(address),
                ),
              ),
            if (state.isLoading)
              SkeletonGroup(
                child: Column(
                  spacing: 10,
                  children: [
                    for (var i = 0; i < (addresses.isEmpty ? 3 : 1); i++)
                      const SkeletonBox(width: double.infinity, height: 115, radius: AppRadius.md),
                  ],
                ),
              )
            else if (addresses.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.s10),
                child: Text(
                  'No addresses found. Please add an address.',
                  textAlign: TextAlign.center,
                  style: context.textStyles.bodyMedium?.copyWith(color: context.appColors.onSurfaceVariant),
                ),
              ),
          ],
        ),
      );
    });
  }
}

class _AddAddressButton extends StatelessWidget {
  const _AddAddressButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return FilledButton.icon(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: colors.primaryContainer,
        foregroundColor: colors.onPrimaryContainer,
        minimumSize: const Size.fromHeight(52),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
      ),
      icon: const Icon(Symbols.add_rounded, size: AppSizes.iconM),
      label: const Text('Add Address'),
    );
  }
}
