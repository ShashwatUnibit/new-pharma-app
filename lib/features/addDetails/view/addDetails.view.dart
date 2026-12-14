import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/features/addDetails/controller/addDetails.controller.dart';

class AddDetailsView extends StatelessWidget {
  const AddDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddDetailsController());

    return Scaffold(
      backgroundColor: context.colors.surface,
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Image.asset(AssetUtil.logo(), width: 150),
                const SizedBox(height: 10),
                Text(
                  "Complete Your Profile",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: context.colors.onSurface),
                ),
                const SizedBox(height: 15),
                _buildFormCard(context, controller),
                const SizedBox(height: 15),
                Obx(() => MainButton(text: "Continue", onPressed: () => controller.updateProfile(), height: 54, borderRadius: 16, fontSize: 17, isLoading: controller.isLoading.value)),
                const SizedBox(height: 15),
                Text(
                  "Your information is secure and will never be shared with third parties",
                  style: context.textStyles.titleSmall?.copyWith(color: context.colors.onSurfaceVariant.withValues(alpha: 0.5), fontSize: 12, fontWeight: FontWeight.w400),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormCard(BuildContext context, AddDetailsController controller) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: context.colors.primaryContainer,
        boxShadow: [BoxShadow(color: context.colors.shadow, blurRadius: 5, offset: const Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Full Name Field
          _buildFieldLabel(context, "Full Name"),
          const SizedBox(height: 10),
          _buildTextField(context: context, controller: controller.fullNameController, hintText: "Enter your full name", icon: Icons.person_outline_rounded, keyboardType: TextInputType.name),
          const SizedBox(height: 15),
          // Email Field
          _buildFieldLabel(context, "Email Address"),
          const SizedBox(height: 10),
          _buildTextField(context: context, controller: controller.emailController, hintText: "Enter your email address", icon: Icons.mail_outline_rounded, keyboardType: TextInputType.emailAddress),
          const SizedBox(height: 15),
          // Info Box
          _buildInfoBox(context),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(BuildContext context, String label) {
    return Text(label, style: context.textStyles.titleMedium?.copyWith(fontSize: 14, color: context.colors.onInverseSurface));
  }

  Widget _buildTextField({required BuildContext context, required TextEditingController controller, required String hintText, required IconData icon, TextInputType? keyboardType}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurface, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant.withValues(alpha: 0.6), fontWeight: FontWeight.w400),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 15, right: 8),
          child: Icon(icon, color: context.colors.onSurfaceVariant.withValues(alpha: 0.7), size: 22),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        filled: true,
        fillColor: context.colors.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: context.colors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: context.colors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: context.colors.primary, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildInfoBox(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colors.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.colors.primary.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Why provide this info?",
            style: context.textStyles.bodyMedium?.copyWith(fontWeight: FontWeight.w700, color: context.colors.onSurface, fontSize: 14),
          ),
          const SizedBox(height: 10),
          _buildInfoItem(context, "Get personalized medicine recommendations"),
          const SizedBox(height: 6),
          _buildInfoItem(context, "Receive order updates via email"),
          const SizedBox(height: 6),
          _buildInfoItem(context, "Faster checkout experience"),
          const SizedBox(height: 6),
          _buildInfoItem(context, "Special offers & health tips"),
        ],
      ),
    );
  }

  Widget _buildInfoItem(BuildContext context, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(
            "•  ",
            style: TextStyle(color: context.colors.onSurfaceVariant, fontSize: 14, fontWeight: FontWeight.w700),
          ),
        ),
        Expanded(
          child: Text(text, style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant, fontSize: 13, height: 1.4)),
        ),
      ],
    );
  }

  Widget _buildSkipButton(BuildContext context, AddDetailsController controller) {
    return GestureDetector(
      onTap: () => controller.skipAndContinue(),
      child: Text(
        "Skip for now",
        style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w500, fontSize: 15),
      ),
    );
  }
}
