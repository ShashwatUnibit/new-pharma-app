import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:logger/logger.dart';
import '../../../core/widgets/address/bottomSheet/address_bottom_sheet.dart';
import '../controller/prescription_controller.dart';

class NewUploadPage extends StatelessWidget {
  const NewUploadPage({super.key, required this.controller});

  final PrescriptionController controller;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // How it works
          _buildInfoBox(context),

          const SizedBox(height: 15),

          // Upload Selection Card
          _buildUploadSection(context, controller),

          const SizedBox(height: 15),

          // Uploaded List (Obx)
          _buildUploadedList(context, controller),

          const SizedBox(height: 15),

          // Delivery Address Card
          _buildAddressSection(context, controller),

          const SizedBox(height: 15),

          // Submit Button
          _buildSubmitButton(context, controller),

          const SizedBox(height: 15),
          const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Our pharmacist will verify your prescription and contact you within 2-4 hours with medicine availability and pricing.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12, height: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildInfoBox(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDBEafe)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: Color(0xFF2563EB), size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "How it works",
                  style: context.textStyles.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: const Color(0xFF1E40AF)),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Upload your prescription, add patient details, and our pharmacist will verify and prepare your order for delivery within 24 hours.",
                  style: TextStyle(color: Color(0xFF1E40AF), fontSize: 13, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadSection(BuildContext context, PrescriptionController controller) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.description_outlined, color: context.colors.secondary, size: 22),
              const SizedBox(width: 10),
              Text("Upload Prescription", style: context.textStyles.titleLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 18)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _buildUploadOption(context, Icons.file_upload_outlined, "Upload Image", "From Gallery", context.colors.secondary, () => controller.pickImage(ImageSource.gallery))),
              const SizedBox(width: 16),
              Expanded(child: _buildUploadOption(context, Icons.camera_alt_outlined, "Take Photo", "Use Camera", context.colors.secondaryFixed, () => controller.pickImage(ImageSource.camera))),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildUploadOption(context, Icons.picture_as_pdf_outlined, "Upload PDF", "Choose PDF file", Colors.redAccent, () => controller.pickPDF())),
              const SizedBox(width: 16),
              Expanded(child: SizedBox()),
            ],
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text("Max 5 images/PDFs allowed", style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadOption(BuildContext context, IconData icon, String title, String sub, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 130,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 36),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1E293B)),
            ),
            const SizedBox(height: 4),
            Text(sub, style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8))),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadedList(BuildContext context, PrescriptionController controller) {
    return Obx(() {
      if (controller.rxUploadedImages.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Uploaded (${controller.rxUploadedImages.length})",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 12),
          ...controller.rxUploadedImages.asMap().entries.map((entry) {
            int idx = entry.key;
            var file = entry.value;
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16)),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: file.name.toLowerCase().endsWith('.pdf')
                        ? Container(
                            width: 50,
                            height: 50,
                            color: Colors.redAccent.withValues(alpha: 0.1),
                            child: const Icon(Icons.picture_as_pdf, color: Colors.redAccent, size: 30),
                          )
                        : Image.file(File(file.path), width: 50, height: 50, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          file.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                        ),
                        const Text("2/21/2026", style: TextStyle(color: Color(0xFF94A3B8), fontSize: 11)),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.redAccent, size: 20),
                    onPressed: () => controller.removeImage(idx),
                  ),
                ],
              ),
            );
          }),
        ],
      );
    });
  }

  Widget _buildAddressSection(BuildContext context, PrescriptionController controller) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on_outlined, color: context.colors.secondary, size: 22),
              const SizedBox(width: 10),
              Text("Delivery Address", style: context.textStyles.titleLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 18)),
            ],
          ),
          const SizedBox(height: 20),
          Obx(() {
            final address = controller.selectedAddress.value;
            if (address.id == null) {
              return GestureDetector(
                onTap: () async {
                  await showAddressBottomSheet(context, selectedId: '');
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.add_location_alt_outlined, color: context.colors.secondary, size: 32),
                      const SizedBox(height: 10),
                      const Text("Select Delivery Address", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 4),
                      const Text("Choose where to deliver your medicines", style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8))),
                    ],
                  ),
                ),
              );
            }

            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.location_on, color: context.colors.secondary, size: 18),
                          const SizedBox(width: 8),
                          Text(address.addressCategory ?? "Home", style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                        ],
                      ),
                      GestureDetector(
                        onTap: () async {
                          await showAddressBottomSheet(context, selectedId: address.id ?? '');
                        },
                        child: Row(
                          children: [
                            Text(
                              "Change",
                              style: TextStyle(color: context.colors.secondary, fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                            Icon(Icons.chevron_right, color: context.colors.secondary, size: 16),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text("${address.completeAddress}, ${address.city}, ${address.state} - ${address.pinCode}", style: const TextStyle(color: Color(0xFF64748B), fontSize: 12, height: 1.4)),
                  const SizedBox(height: 6),
                  Text(
                    "Phone: ${address.mobile ?? ""}",
                    style: const TextStyle(color: Color(0xFF1E293B), fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context, PrescriptionController controller) {
    return Container(
      width: double.infinity,
      height: 45,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(colors: [context.colors.secondary, context.colors.secondaryFixed]),
        boxShadow: [BoxShadow(color: context.colors.secondary.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: ElevatedButton(
        onPressed: () => controller.submitPrescription(),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: const Text(
          "Submit Prescription",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 16),
        ),
      ),
    );
  }
}
