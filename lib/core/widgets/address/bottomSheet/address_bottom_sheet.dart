import 'package:get/get.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/address/add/add_address.dart';
import 'package:drHeals/core/widgets/address/bottomSheet/address_bottom_sheet_controller.dart';
import 'package:drHeals/core/widgets/address/card/addressCard.component.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scroll_shadow/flutter_scroll_shadow.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';

Future<void> showAddressBottomSheet(BuildContext context, {required String selectedId}) async {
  final controller = Get.put(AddressBottomSheetController());
  
  WidgetsBinding.instance.addPostFrameCallback((_) {
    controller.init(selectedId);
  });

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      final height = MediaQuery.of(ctx).size.height;
      return SizedBox(
        height: height * 0.9,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MaterialButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(borderRadius: const BorderRadius.all(Radius.circular(100)), color: context.colors.surface),
                child: Icon(Icons.close_rounded, size: 20, color: context.colors.onSurface),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 10),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  color: context.colors.primaryContainer,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Select Address",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: context.colors.onSurface),
                    ),
                    const SizedBox(height: 6),
                    Divider(color: context.colors.outline.withValues(alpha: .5), height: 1),
                    Expanded(
                      child: ScrollShadow(
                        color: context.colors.shadow,
                        child: Obx(() {
                          final state = controller.state;
                          return LazyLoadScrollView(
                            onEndOfPage: () => controller.onScrollEnd(),
                            isLoading: state.isLoading,
                            child: ListView(
                              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                              children: [
                                MainButton(
                                  text: "Add Address",
                                  onPressed: () => showAddAddressDialog(context),
                                  preIcon: Icons.add_rounded,
                                  borderColor: context.colors.primary,
                                  onButtonColor: context.colors.primary,
                                  buttonColor: Colors.transparent,
                                  height: 40,
                                ),
                                const SizedBox(height: 10),
                                state.addresses.isEmpty && !state.isLoading
                                    ? Padding(
                                        padding: const EdgeInsets.only(top: 50),
                                        child: Text(
                                          "No addresses found. Please add an address.",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(fontSize: 16, color: context.colors.onSurface.withValues(alpha: .7)),
                                        ),
                                      )
                                    : ListView.separated(
                                        shrinkWrap: true,
                                        primary: false,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemCount: state.addresses.length,
                                        separatorBuilder: (context, index) => const SizedBox(height: 5),
                                        itemBuilder: (context, index) => GestureDetector(
                                          onTap: () => controller.selectAddress(state.addresses[index]),
                                          child: AddressCard(
                                            addressData: state.addresses[index],
                                            isSelected: state.addresses[index].id == state.selectedAddressId,
                                            showButtons: true,
                                          ),
                                        ),
                                      ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  child: state.isLoading ? LoadingPage.listLoading() : const SizedBox.shrink(),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
