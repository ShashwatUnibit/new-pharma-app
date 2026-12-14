import 'package:drHeals/core/utils/asset.util.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/core/widgets/faq_item_widget.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/features/profile_section/help_and_support/controller/help_and_support_controller.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/data/models/faq.model.dart';
import 'package:flutter/material.dart';

class HelpAndSupportView extends StatelessWidget {
  const HelpAndSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final controller = Get.put(HelpController());
    final topics = controller.faqCategoriesList;

    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: colors.surface,
        appBar: AppBarComponent(showRadius: false).buildAppBar(title: "Help & Support"),
        body: Obx(() {
          final tabIndex = controller.state.tabIndex;
          return Column(
            children: [
              Container(
                color: colors.primary,
                padding: const EdgeInsets.only(left: 20, right: 20, bottom: 5),
                child: Container(
                  height: 48,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: colors.onPrimary.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(24)),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => controller.setTabIndex(0),
                          behavior: HitTestBehavior.opaque,
                          child: Container(
                            decoration: BoxDecoration(color: tabIndex == 0 ? colors.surface : Colors.transparent, borderRadius: BorderRadius.circular(20)),
                            alignment: Alignment.center,
                            child: Text(
                              'FAQs',
                              style: context.textStyles.titleSmall?.copyWith(fontWeight: FontWeight.w600, color: tabIndex == 0 ? colors.primary : colors.surface),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => controller.setTabIndex(1),
                          behavior: HitTestBehavior.opaque,
                          child: Container(
                            decoration: BoxDecoration(color: tabIndex == 1 ? colors.surface : Colors.transparent, borderRadius: BorderRadius.circular(20)),
                            alignment: Alignment.center,
                            child: Text(
                              'Contact Us',
                              style: context.textStyles.titleSmall?.copyWith(fontWeight: FontWeight.w600, color: tabIndex == 1 ? colors.primary : colors.surface),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(child: tabIndex == 0 ? _buildFaqView(context, controller, topics) : _buildContactView(context, controller)),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildFaqView(BuildContext context, HelpController controller, List<String> topics) {
    final filteredFaqs = controller.faqList;
    final selectedTopic = controller.state.selectedTopic;
    final colors = context.colors;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: topics.length,
              separatorBuilder: (context, i) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final topic = topics[i];
                final isSelected = selectedTopic == topic;
                return GestureDetector(
                  onTap: () => controller.setSelectedTopic(topic),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected ? colors.primary : colors.surface,
                      border: Border.all(color: isSelected ? colors.primary : colors.outlineVariant.withValues(alpha: 0.5)),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Text(
                      topic.toUpperCase(),
                      style: context.textStyles.bodyMedium?.copyWith(
                        color: isSelected ? colors.onPrimary : colors.onSurface.withValues(alpha: 0.6),
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        fontSize: 12,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          if (filteredFaqs.isEmpty)
            Padding(
              padding: const EdgeInsets.all(40),
              child: Center(
                child: Text("No FAQs available for this topic.", style: context.textStyles.bodyMedium?.copyWith(color: colors.onSurface.withValues(alpha: 0.6))),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              primary: false,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredFaqs.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final Faq faq = filteredFaqs[index];
                return Obx(() {
                  final isOpen = controller.state.openFaqIndex == index;
                  return faqItem(
                    context,
                    index: index,
                    question: faq.title ?? "",
                    answer: faq.description ?? "",
                    isOpen: isOpen,
                    onTap: () => controller.toggleFaq(index),
                    category: faq.category ?? "",
                  );
                });
              },
            ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFFFDF7FF), borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Still need help?", style: context.textStyles.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Text("Our support team is available 24/7 to assist you", style: context.textStyles.bodyMedium?.copyWith(color: colors.onSurface.withValues(alpha: 0.6), height: 1.5)),
                  const SizedBox(height: 16),
                  MainButton(text: "Contact Support", buttonColor: colors.primary, onPressed: () => controller.setTabIndex(1)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactView(BuildContext context, HelpController controller) {
    final support = Get.find<AppController>().state.appConfig.support;
    final colors = context.colors;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _contactCard(context, Icons.call_outlined, "", title: "Call Us", subtitle: "${support?.call} (Toll Free)", badge: "24/7", onTap: controller.callSupport),
          const SizedBox(height: 12),
          _contactCard(context, Icons.email_outlined, "", title: "Email Us", subtitle: support?.email ?? "", onTap: controller.emailSupport, iconColor: Colors.blue),
          const SizedBox(height: 12),
          _contactCard(
            context,
            Icons.chat_bubble_outline_rounded,
            AssetUtil.whatsAppIcon(),
            title: "WhatsApp Us",
            subtitle: "Chat on WhatsApp",
            badgeDot: true,
            onTap: controller.openWhatsApp,
            iconColor: Colors.green,
          ),

          const SizedBox(height: 24),

          // Container(
          //   padding: const EdgeInsets.all(15),
          //   decoration: BoxDecoration(
          //     color: colors.surface,
          //     borderRadius: BorderRadius.circular(16),
          //     border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.5)),
          //   ),
          //   child: Column(
          //     children: [
          //       TextField(
          //         controller: controller.messageController,
          //         maxLines: 5,
          //         decoration: InputDecoration(
          //           hintText: "Describe your issue or query...",
          //           hintStyle: context.textStyles.bodyMedium?.copyWith(color: colors.onSurface.withValues(alpha: 0.4)),
          //           border: OutlineInputBorder(
          //             borderSide: BorderSide(color: context.colors.outlineVariant),
          //             borderRadius: BorderRadius.circular(12),
          //           ),
          //           enabledBorder: OutlineInputBorder(
          //             borderSide: BorderSide(color: context.colors.outlineVariant),
          //             borderRadius: BorderRadius.circular(12),
          //           ),
          //           focusedBorder: OutlineInputBorder(
          //             borderSide: BorderSide(color: context.colors.primary),
          //             borderRadius: BorderRadius.circular(12),
          //           ),
          //         ),
          //       ),
          //       const SizedBox(height: 16),
          //       Obx(() {
          //         final isLoading = controller.state.isLoading;
          //         return MainButton(text: "Send Message", preIcon: Icons.send_outlined, buttonColor: colors.primary, isLoading: isLoading, onPressed: () => controller.sendMessage());
          //       }),
          //     ],
          //   ),
          // ),
          // const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 20, color: context.colors.primary),
                    SizedBox(width: 5),
                    Text("Our Office", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ],
                ),
                const SizedBox(height: 16),
                // Text("Clarivance One", style: context.textStyles.bodyMedium?.copyWith(color: colors.onSurface.withValues(alpha: 0.7), height: 1.6)),
                Text(
                  controller.appController.appConfig.address ?? "Ground Floor, Dag No. 2032, \nKh. No. 899, J.L. No. 312, Mouza - Deuli,\n Belda, West Midnapur, West Bengal - 721424",
                  style: context.textStyles.bodyMedium?.copyWith(color: colors.onSurface.withValues(alpha: 0.7), height: 1.6),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _contactCard(
    BuildContext context,
    IconData? icon,
    String iconImage, {
    required String title,
    required String subtitle,
    String? badge,
    bool badgeDot = false,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    final colors = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: (iconColor ?? colors.primary).withValues(alpha: 0.1), shape: BoxShape.circle),
              child: iconImage.isEmpty ? Icon(icon, color: iconColor ?? colors.primary, size: 20) : Image.asset(iconImage, width: 20, height: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.textStyles.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 15)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: context.textStyles.bodySmall?.copyWith(color: colors.onSurface.withValues(alpha: 0.6), fontSize: 13)),
                ],
              ),
            ),
            if (badge != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: colors.primary.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(12)),
                child: Text(
                  badge,
                  style: context.textStyles.bodySmall?.copyWith(color: colors.primary, fontWeight: FontWeight.w700, fontSize: 11),
                ),
              ),
            if (badgeDot)
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
              ),
          ],
        ),
      ),
    );
  }
}
