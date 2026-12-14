import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/const/app.const.dart';
import 'package:drHeals/core/helper/url.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/user.model.dart';
import 'package:drHeals/features/profile_section/profile_menu/controller/profile_menu_controller.dart';
import 'package:drHeals/features/profile_section/profile_menu/controller/my_profile_controller.dart';
import 'package:drHeals/services/app_service.dart';
import '../../../../core/widgets/bottom_nav_bar.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/dialog/walletRecharge_dialog.dart';
import '../../../../core/widgets/mainButton/mainButton.component.dart';
import '../../help_and_support/controller/help_and_support_controller.dart';

class ProfileMenuView extends StatelessWidget {
  const ProfileMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileMenuController());
    Get.lazyPut(() => MyProfileController());
    final colors = context.colors;
    final textStyles = context.textStyles;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        appRouter.pushNamed(AppRoutes.home);
        return;
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          body: Column(
            children: [
              // Teal Header with Floating User Card
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 120,
                    margin: const EdgeInsets.only(bottom: 60),
                    width: double.infinity,
                    decoration: BoxDecoration(color: colors.primary),
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                        child: Text(
                          "Profile",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                  // User Information Card
                  Positioned(top: 80, left: 20, right: 20, child: _buildUserCard(context)),
                ],
              ),

              // Content
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  children: [
                    // Wallet Preview Card
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: _buildWalletCard(context, controller)),

                    const SizedBox(height: 24),

                    // Menu Items Card
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: _buildMenuCard(context)),

                    const SizedBox(height: 24),

                    // Logout Button
                    Get.find<AppController>().state.userData.loginType == "guest"
                        ? Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: MainButtonComponent(
                              text: "Login ",
                              textColor: context.colors.primary,
                              onPressed: controller.login,
                              preIcon: Icons.login,
                              iconSize: 20,
                              backgroundColor: context.colors.onPrimary,
                              borderColor: context.colors.primary,
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: MainButtonComponent(
                              text: "Logout ",
                              textColor: context.colors.error,
                              onPressed: () => controller.logout(context),
                              preIcon: Icons.logout,
                              iconSize: 20,
                              backgroundColor: context.colors.onPrimary,
                              borderColor: context.colors.error,
                            ),
                          ),

                    const SizedBox(height: 12),

                    // Footer
                    Text(
                      "Clarivance One v${controller.appController.appConfig.appVersion ?? ""}",
                      textAlign: TextAlign.center,
                      style: textStyles.bodySmall?.copyWith(color: colors.primary),
                    ),
                    const SizedBox(height: 4),
                    Center(
                      child: InkWell(
                        onTap: () => URLHelper().launch("https://edwidtech.com"),
                        child: RichText(
                          text: TextSpan(
                            text: "Developed by ",
                            style: TextStyle(color: colors.onInverseSurface, fontSize: 12, fontWeight: FontWeight.w400),
                            children: [
                              TextSpan(
                                text: "Edwid Technologies",
                                style: TextStyle(decoration: TextDecoration.underline, decorationColor: colors.onInverseSurface),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: BottomNavBarComponent(activeIndex: 3),
        ),
      ),
    );
  }

  Widget _buildUserCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Obx(() {
        // final profileMenuController = Get.find<ProfileMenuController>();
        final UserData userData = Get.find<AppController>().state.userData;
        // final String imageUrl = userData.profilePicture ?? "";
        // final bool isUploading = profileMenuController.state.isLoading;
        return Row(
          children: [
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: const Color(0xFFE0F7F6),
                shape: BoxShape.circle,
                border: Border.all(color: context.colors.primary.withValues(alpha: 0.1), width: 2),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(35),
                child: Icon(Icons.person_outline, size: 35, color: context.colors.primary),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(userData.username ?? "User Name", style: context.textStyles.titleLarge?.copyWith(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 4),
                  Text(userData.mobile ?? "+91 00000 00000", style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
                  Text(userData.email ?? "user@email.com", style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                ],
              ),
            ),
            IconButton(
              onPressed: () => _showEditProfileDialog(context),
              icon: Icon(Icons.edit_note_outlined, color: Colors.grey.shade400),
              style: ButtonStyle(
                visualDensity: VisualDensity.compact,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                padding: WidgetStatePropertyAll(EdgeInsets.zero),
              ),
            ),
          ],
        );
      }),
    );
  }

  void _showEditProfileDialog(BuildContext context) {
    final controller = Get.find<MyProfileController>();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        insetPadding: EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      "Edit Profile",
                      style: context.textStyles.titleLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 18, color: const Color(0xFF1E293B)),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: Colors.grey),
                    style: ButtonStyle(
                      visualDensity: VisualDensity.compact,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      padding: WidgetStatePropertyAll(EdgeInsets.zero),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              CustomTextField(controller: controller.phoneController, hintText: "Phone Number", keyboardType: TextInputType.phone, readOnly: true),
              const SizedBox(height: 15),
              CustomTextField(controller: controller.nameController, hintText: "Full Name", keyboardType: TextInputType.name),
              const SizedBox(height: 15),
              CustomTextField(controller: controller.emailController, hintText: "Email Address", keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 24),
              MainButtonComponent(
                text: "Save",
                onPressed: () async {
                  bool success = await controller.saveProfile();
                  if (success) {
                    Navigator.of(context).pop();
                  }
                },
                backgroundColor: context.colors.primary,
                textColor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWalletCard(BuildContext context, ProfileMenuController controller) {
    return ElevatedButton(
      onPressed: () => appRouter.pushNamed(AppRoutes.wallet),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: context.colors.primary,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.all(0),
      ),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [context.colors.primary, const Color(0xFF009B89)]),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: context.colors.primary.withValues(alpha: 0.2), blurRadius: 15, offset: const Offset(0, 8))],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(50)),
                  child: const Icon(Icons.account_balance_wallet_outlined, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Clarivance One Wallet", style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 12)),
                      Obx(() {
                        final walletAmount = Get.find<AppController>().state.userData.wallet ?? 0;
                        return Text(
                          "₹${NumberUtil.getCommaFormattedNumber(walletAmount)}",
                          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                        );
                      }),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () => WalletRechargeDialog.show(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: context.colors.primary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add, size: 16),
                      SizedBox(width: 4),
                      Text("Add Money", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            Divider(color: Colors.white.withValues(alpha: 0.1), height: 1),
            const SizedBox(height: 12),
            // Transactions Preview
            Obx(() {
              final transactions = controller.state.recentTransactions;
              if (transactions.isEmpty) return const SizedBox.shrink();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Recent Transactions", style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12)),
                  const SizedBox(height: 8),
                  ...transactions.map(
                    (tx) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              tx.description ?? "Transaction",
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white, fontSize: 13),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), color: context.colors.onPrimary),
                            child: Text(
                              "${tx.txType?.toLowerCase() == 'debit' ? '-' : '+'}₹${NumberUtil.getCommaFormattedNumber(tx.amount ?? 0)}",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: tx.txType?.toLowerCase() == 'debit' ? context.colors.error : const Color(0xFF4ADE80),
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context) {
    final appConfig = Get.find<AppController>().state.appConfig;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          _buildMenuItem(
            context,
            icon: Icons.location_on_outlined,
            iconBg: const Color(0xFFEEF2FF),
            iconColor: Colors.blue.shade600,
            title: "My Addresses",
            onTap: () => appRouter.pushNamed(AppRoutes.myAddresses),
          ),
          _buildMenuItem(
            context,
            icon: Icons.favorite_border,
            iconBg: const Color(0xFFFFF1F2),
            iconColor: Colors.red.shade400,
            title: "My Wishlist",
            onTap: () => appRouter.pushNamed(AppRoutes.wishList, extra: {"fromProfile": true}),
          ),
          _buildMenuItem(
            context,
            icon: Icons.card_giftcard_rounded,
            iconBg: const Color(0xFFDAFFE1),
            iconColor: Color(0xFF02B039),
            title: "Refer & Earn",
            onTap: () => appRouter.pushNamed(AppRoutes.referralList),
          ),
          _buildMenuItem(
            context,
            icon: Icons.help_outline,
            iconBg: const Color(0xFFF5F3FF),
            iconColor: Colors.purple.shade400,
            title: "Help & Support",
            onTap: () {
              Get.delete<HelpController>();
              appRouter.pushNamed(AppRoutes.helpAndSupport);
            },
          ),
          _buildMenuItem(
            context,
            icon: Icons.description_outlined,
            iconBg: const Color(0xFFF1F5F9),
            iconColor: Colors.blueGrey.shade600,
            title: "Terms & Conditions",
            onTap: () => appRouter.pushNamed(AppRoutes.termsAndConditions, extra: {"termsAndConditions": appConfig.termsAndConditions ?? ""}),
          ),
          _buildMenuItem(
            context,
            icon: Icons.shield_outlined,
            iconBg: const Color(0xFFECFDF5),
            iconColor: Colors.teal.shade500,
            title: "Privacy Policy",
            onTap: () => appRouter.pushNamed(AppRoutes.privacyPolicy, extra: {"privacyPolicy": appConfig.privacyPolicy ?? ""}),
          ),
          _buildMenuItem(
            context,
            icon: Icons.history_outlined,
            iconBg: const Color(0xFFFFF7ED),
            iconColor: Colors.orange.shade600,
            title: "Refund Policy",
            onTap: () => appRouter.pushNamed(AppRoutes.shippingPolicy, extra: {"refundPolicy": appConfig.refundPolicy ?? ""}),
          ),
          _buildMenuItem(
            context,
            icon: Icons.swap_horiz_outlined,
            iconBg: const Color(0xFFEFF6FF),
            iconColor: Colors.indigo.shade600,
            title: "Return Policy",
            onTap: () => appRouter.pushNamed(AppRoutes.returnAndRefundPolicy, extra: {"returnPolicy": appConfig.returnPolicy ?? ""}),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
    bool isLast = false,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(isLast ? 24 : 0),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Color(0xFF334155)),
                  ),
                ),
                Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade300),
              ],
            ),
          ),
        ),
        if (!isLast) Divider(color: Colors.grey.shade50, height: 1, indent: 64),
      ],
    );
  }
}
