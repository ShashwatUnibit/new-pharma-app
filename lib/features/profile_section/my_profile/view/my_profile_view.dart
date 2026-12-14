import 'dart:io';
import 'package:get/get.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/helper/regex.helper.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/core/widgets/custom_text_field.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/features/profile_section/profile_menu/controller/my_profile_controller.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:flutter/material.dart';
class MyProfileView extends StatelessWidget {
  const MyProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final controller = Get.put(MyProfileController());

    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: context.colors.surface,
        appBar: AppBarComponent().buildAppBar(title: "My Profile"),
        body: Form(
          key: controller.formKey,
          autovalidateMode: AutovalidateMode.onUnfocus,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // ----------Profile Photo----------
              label(colors, "Profile Photo"),
              const SizedBox(height: 5),
              Row(
                children: [
                  Obx(() {
                    final String profilePhoto = controller.state.profilePhoto;
                    final String imageUrl = Get.find<AppController>().state.userData.profilePicture ?? "";
                    return profilePhoto.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(40),
                            child: Image.file(File(profilePhoto), width: 80, height: 80, fit: BoxFit.cover),
                          )
                        : imageUrl.isNotEmpty
                        ? CacheNetworkImageHelper.getImage(imageUrl, 80, 80, boxFit: BoxFit.cover, borderRadius: 40)
                        : CircleAvatar(
                            radius: 40,
                            backgroundColor: colors.secondary,
                            child: Image.asset(AssetUtil.profileIcon(), width: 30, height: 30, color: colors.primary),
                          );
                  }),
                  const SizedBox(width: 5),
                  ElevatedButton.icon(
                    onPressed: () => controller.changeProfilePhoto(),
                    label: Text("Change Photo", style: context.textStyles.titleSmall?.copyWith(fontSize: 14, color: context.colors.secondary)),
                    icon: Icon(Icons.edit_note_rounded, size: 20, color: context.colors.secondary),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, foregroundColor: Colors.transparent, elevation: 0),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ----------Input Fields----------
              label(colors, "Full Name"),
              const SizedBox(height: 5),
              Obx(() {
                final bool isLoading = controller.state.isLoading;
                return CustomTextField(
                  hintText: "Full Name",
                  controller: controller.nameController,
                  keyboardType: TextInputType.name,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    if (value.length < 2) {
                      return 'Name must be at least 2 characters long';
                    }
                    if (!RegexHelper.nameRegex.hasMatch(value)) {
                      return 'Please enter a valid name';
                    }
                    return null;
                  },
                  readOnly: isLoading,
                );
              }),
              const SizedBox(height: 20),

              label(colors, "Date of Birth"),
              const SizedBox(height: 5),
              CustomTextField(
                hintText: "Date of Birth",
                controller: controller.dobController,
                readOnly: true,
                onTap: () => controller.pickDate(context),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select your date of birth';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              label(colors, "Gender"),
              const SizedBox(height: 5),
              Row(
                children: ["Male", "Female"].asMap().entries.map((entry) {
                  int idx = entry.key;
                  String gender = entry.value;
                  return Expanded(
                    child: Obx(() {
                      final String selectedGender = controller.state.selectedGender;
                      final bool isSelected = selectedGender.toLowerCase() == gender.toLowerCase();
                      return GestureDetector(
                        onTap: () => controller.selectGender(gender.toLowerCase()),
                        child: Container(
                          height: 45,
                          margin: EdgeInsets.only(right: idx == 0 ? 10 : 0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: isSelected ? colors.primary : colors.outline),
                            color: isSelected ? colors.primary.withValues(alpha: 0.1) : colors.primaryContainer,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            gender,
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: isSelected ? colors.primary : colors.onSurface),
                          ),
                        ),
                      );
                    }),
                  );
                }).toList(),
              ),
              const SizedBox(height: 30),
              // ----------Save Button----------
              Obx(() {
                final bool isLoading = controller.state.isLoading;
                return MainButton(text: "Save Changes", onPressed: () => controller.saveProfile(), isLoading: isLoading);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Text label(ColorScheme colors, String labelText) {
    return Text(
      labelText,
      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: colors.onSurfaceVariant),
    );
  }
}
