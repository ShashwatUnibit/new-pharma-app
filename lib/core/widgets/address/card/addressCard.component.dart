import 'package:get/get.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/address/card/addressCard.controller.dart';
import 'package:drHeals/core/widgets/dialog/confirmation_dialog.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:flutter/material.dart';

class AddressCard extends StatelessWidget {
  const AddressCard({super.key, required this.addressData, this.isSelected = false, this.showButtons = true});

  final AddressData addressData;
  final bool isSelected;
  final bool showButtons;

  @override
  Widget build(BuildContext context) {
    final addressCardController = Get.put(AddressCardController());
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: isSelected ? context.colors.primary : context.colors.outline),
        borderRadius: BorderRadius.circular(12),
        color: isSelected ? context.colors.primaryContainer : context.colors.surface,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 45,
            width: 45,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: context.colors.primary.withValues(alpha: .1), borderRadius: BorderRadius.circular(8)),
            child: Image.asset(
              addressData.addressCategory == "home" ? AssetUtil.homeIcon() : AssetUtil.workPlace(),
              height: 25,
              width: 25,
              fit: BoxFit.contain,
              color: context.colors.primary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flexible(
                      child: Text(
                        addressData.fullName ?? "",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: context.colors.onSurface),
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (addressData.isDefault ?? false)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: context.colors.primary.withValues(alpha: .1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          "Default",
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: context.colors.primary),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  addressData.mobile ?? "",
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: context.colors.onSurface),
                ),
                const SizedBox(height: 3),
                Text(
                  "${addressData.completeAddress ?? ""}, ${addressData.city ?? ""}, ${addressData.state ?? ""} - ${addressData.pinCode ?? ""}",
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: context.colors.onSurfaceVariant),
                ),
                if (showButtons) ...[
                  const SizedBox(height: 5),
                  Wrap(
                    spacing: 15,
                    runSpacing: 10,
                    children: [
                      TextButton.icon(
                        onPressed: () => addressCardController.updateAddress(context, addressData),
                        icon: Icon(Icons.edit_outlined, size: 16, color: context.colors.secondary),
                        label: Text(
                          "Edit",
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.colors.secondary),
                        ),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(50, 30),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          alignment: Alignment.centerLeft,
                          visualDensity: VisualDensity.compact,
                          overlayColor: Colors.transparent,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          showAddressActionConfirmationDialog(
                            context,
                            title: "Are you sure you want to delete this address?",
                            content:
                                "${addressData.fullName ?? ""}\n${addressData.completeAddress ?? ""}, ${addressData.city ?? ""}, ${addressData.state ?? ""} - ${addressData.pinCode ?? ""}",
                            onConfirm: () => addressCardController.deleteAddress(addressData.id ?? ""),
                          );
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(60, 30),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          alignment: Alignment.centerLeft,
                          visualDensity: VisualDensity.compact,
                          overlayColor: Colors.transparent,
                        ),
                        label: Text(
                          "Delete",
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.colors.error),
                        ),
                        icon: Image.asset(AssetUtil.deleteIcon(), height: 16, width: 16, fit: BoxFit.contain, color: context.colors.error),
                      ),
                      if (!(addressData.isDefault ?? false))
                        TextButton(
                          onPressed: () {
                            showAddressActionConfirmationDialog(
                              context,
                              title: "Are you sure you want to set this address as default?",
                              content:
                                  "${addressData.fullName ?? ""}\n${addressData.completeAddress ?? ""}, ${addressData.city ?? ""}, ${addressData.state ?? ""} - ${addressData.pinCode ?? ""}",
                              onConfirm: () => addressCardController.setDefaultAddress(addressData.id ?? ""),
                            );
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(110, 30),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            alignment: Alignment.centerLeft,
                            visualDensity: VisualDensity.compact,
                            overlayColor: Colors.transparent,
                          ),
                          child: Text(
                            "Set as Default",
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.colors.primary),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
