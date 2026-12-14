import 'package:get/get.dart';
import 'package:drHeals/core/helper/regex.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/address/add/add_address_controller.dart';
import 'package:drHeals/core/widgets/custom_text_field.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:flutter/material.dart';

Future<void> showAddAddressDialog(BuildContext context, {AddressData? addressData}) async {
  final controller = Get.put(AddAddressController());

  controller.loadAddress(addressData);

  await showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      final colors = context.colors;
      return Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(16)),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ----------Header----------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        addressData == null ? "Add New Address" : "Edit Address",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: colors.onSurface),
                      ),
                      IconButton(
                        onPressed: () => appRouter.pop(),
                        padding: EdgeInsets.zero,
                        style: IconButton.styleFrom(
                          minimumSize: const Size(20, 20),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.all(0),
                          backgroundColor: colors.surface,
                        ),
                        icon: Icon(Icons.close, size: 22, color: colors.onSurface),
                      ),
                    ],
                  ),
                  Text("Enter your delivery address details", style: TextStyle(fontSize: 15, color: colors.onSurfaceVariant)),
                  const SizedBox(height: 16),

                  // ----------Address Type Buttons----------
                  inputLabel(colors, "Address Type"),
                  Obx(() {
                    return Row(
                      children: ["Home", "Work", "Other"].map((type) {
                        final isSelected = controller.state.selectedType == type;
                        return Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            height: 45,
                            child: MaterialButton(
                              minWidth: 0,
                              padding: EdgeInsets.zero,
                              visualDensity: VisualDensity.compact,
                              highlightColor: Colors.transparent,
                              splashColor: Colors.transparent,
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                                side: BorderSide(color: isSelected ? colors.primary : colors.outline),
                              ),
                              color: isSelected ? colors.primary : null,
                              elevation: 0,
                              highlightElevation: 0,
                              onPressed: () => controller.selectType(type),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    type,
                                    style: TextStyle(color: isSelected ? colors.onPrimary : colors.onSurface, fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  }),

                  const SizedBox(height: 20),

                  // --- Input Fields ---
                  inputLabel(colors, "Full Name"),
                  CustomTextField(
                    controller: controller.fullNameController,
                    hintText: "Enter your full name",
                    padding: 0,
                    keyboardType: TextInputType.name,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return "Full name is required";
                      if (!RegexHelper.nameRegex.hasMatch(value.trim())) return "Enter a valid full name";
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  inputLabel(colors, "Phone Number"),
                  CustomTextField(
                    controller: controller.phoneController,
                    hintText: "Enter phone number",
                    padding: 0,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return "Phone number is required";
                      if (!RegexHelper.mobileRegex.hasMatch(value.trim())) return "Enter a valid phone number";
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  MaterialButton(
                    onPressed: controller.useCurrentLocation,
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    child: Container(
                      width: double.infinity,
                      height: 45,
                      decoration: BoxDecoration(color: colors.secondaryContainer, borderRadius: BorderRadius.all(Radius.circular(15))),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.location_on_outlined, color: colors.onPrimary),
                          SizedBox(width: 5),
                          Text(
                            "Use Current Location",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: colors.onPrimary),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  inputLabel(colors, "Complete Address"),
                  CustomTextField(
                    controller: controller.addressController,
                    hintText: "House no., Building name, Street, Area",
                    padding: 15,
                    keyboardType: TextInputType.streetAddress,
                    maxLines: 5,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return "Address is required";
                      if (value.trim().length < 10) return "Address must be at least 10 characters";
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  inputLabel(colors, "Landmark (Optional)", isImp: false),
                  CustomTextField(
                    controller: controller.landmarkController,
                    hintText: "e.g. Near City Mall",
                    padding: 0,
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      return null; // Optional
                    },
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            inputLabel(colors, "Pincode"),
                            CustomTextField(
                              controller: controller.pincodeController,
                              hintText: "e.g. 400001",
                              padding: 0,
                              keyboardType: TextInputType.number,
                              maxLength: 6,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) return "Pincode is required";
                                if (!RegexHelper.pinCodeRegex.hasMatch(value.trim())) return "Enter a valid pincode";
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          children: [
                            inputLabel(colors, "City"),
                            CustomTextField(
                              controller: controller.cityController,
                              hintText: "Enter city",
                              padding: 0,
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) return "City is required";
                                if (value.trim().length < 2) return "City must be at least 2 characters";
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  inputLabel(colors, "State"),
                  CustomTextField(
                    controller: controller.stateController,
                    hintText: "Enter state",
                    padding: 0,
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return "State is required";
                      if (value.trim().length < 2) return "State must be at least 2 characters";
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),

                  // ----------Default checkbox----------
                  if (addressData == null) ...[
                    Obx(() {
                      return CheckboxListTile(
                        value: controller.state.setDefault,
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        activeColor: colors.primary,
                        title: Text("Set as default delivery address", style: TextStyle(fontSize: 13, color: colors.onSurface)),
                        onChanged: (_) => controller.toggleDefault(),
                      );
                    }),
                    const SizedBox(height: 12),
                  ],

                  // ----------Buttons----------
                  Row(
                    children: [
                      Expanded(
                        child: MainButton(text: "Cancel", onPressed: () => appRouter.pop(), buttonColor: colors.surface, onButtonColor: colors.onSurface, borderColor: colors.outline, height: 48),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: MainButton(
                          text: addressData == null ? "Save Address" : "Update Address",
                          onPressed: addressData == null ? () => controller.saveAddress() : () => controller.updateAddress(addressData.id ?? ""),
                          height: 48,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

Padding inputLabel(ColorScheme colors, String text, {bool isImp = true}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 5),
    child: Row(
      children: [
        Text(
          text,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: colors.onSurface),
        ),
        if (isImp)
          Text(
            " *",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: colors.surfaceTint),
          ),
      ],
    ),
  );
}
