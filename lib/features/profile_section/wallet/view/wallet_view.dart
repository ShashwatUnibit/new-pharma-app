import 'package:get/get.dart';
import 'package:drHeals/core/helper/date.helper.dart';
import 'package:drHeals/core/utils/number.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/features/profile_section/wallet/controller/wallet_controller.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:flutter/material.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import 'package:drHeals/core/widgets/dialog/walletRecharge_dialog.dart';

class WalletView extends StatelessWidget {
  WalletView({super.key});

  final WalletController controller = WalletController();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    controller.onInitialize();
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        body: Obx(() {
          final state = controller.state;
          return LazyLoadScrollView(
            onEndOfPage: () => controller.onScrollEnd(),
            isLoading: state.isLoading,
            child: Column(
              children: [
                // Teal Header with Floating Wallet Card
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 120,
                      margin: const EdgeInsets.only(bottom: 165),
                      width: double.infinity,
                      decoration: BoxDecoration(color: colors.primary),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              IconButton(
                                onPressed: () => appRouter.pop(),
                                icon: const Icon(Icons.arrow_back, color: Colors.white),
                                style: ButtonStyle(visualDensity: VisualDensity.compact, tapTargetSize: MaterialTapTargetSize.shrinkWrap, padding: WidgetStatePropertyAll(EdgeInsets.zero)),
                              ),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Text(
                                  "Clarivance One Wallet",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(width: 48), // Spacer to center title
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Floating Balance Card
                    Positioned(top: 85, left: 20, right: 20, child: _buildBalanceCard(context)),
                  ],
                ),

                // Summary Section (Credited / Debited)
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      const SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Expanded(child: _buildSummaryCard(context, "Total Credited", state.totalCredited, const Color(0xFFF0FDF4), const Color(0xFF16A34A), Icons.south_west)),
                            const SizedBox(width: 15),
                            Expanded(child: _buildSummaryCard(context, "Total Debited", state.totalDebited, const Color(0xFFFEF2F2), const Color(0xFFDC2626), Icons.north_east)),
                          ],
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Transaction History Section
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(color: colors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                                  child: Icon(Icons.account_balance_wallet_outlined, size: 18, color: colors.primary),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  "Transaction History",
                                  style: textStyles.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: const Color(0xFF1E293B)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            _buildTransactions(context, controller),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildBalanceCard(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final appController = Get.find<AppController>();

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle),
            child: Icon(Icons.account_balance_wallet, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 12),
          Text("Available Balance", style: textStyles.bodyMedium?.copyWith(color: Colors.grey.shade600)),
          const SizedBox(height: 8),
          Obx(() {
            final walletAmount = appController.state.userData.wallet ?? 0;
            return Text(
              "₹${NumberUtil.getCommaFormattedNumber(walletAmount)}",
              style: textStyles.headlineLarge?.copyWith(fontWeight: FontWeight.w600, color: const Color(0xFF1E293B), fontSize: 24),
            );
          }),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton.icon(
              onPressed: () => WalletRechargeDialog.show(context),
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text("Add Money to Wallet", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: colors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, String label, double amount, Color bgColor, Color textColor, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: textColor.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: textColor),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  style: context.textStyles.bodySmall?.copyWith(color: textColor.withValues(alpha: 0.8), fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "₹${NumberUtil.getCommaFormattedNumber(amount)}",
            style: context.textStyles.titleLarge?.copyWith(fontWeight: FontWeight.bold, fontSize: 18, color: textColor),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactions(BuildContext context, WalletController controller) {
    final colors = context.colors;
    final state = controller.state;
    final items = state.transactions;

    if (items.isEmpty && state.isLoading) {
      return const Center(
        child: Padding(padding: EdgeInsets.all(40), child: CircularProgressIndicator()),
      );
    }

    if (items.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(40),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colors.outline.withValues(alpha: 0.1)),
        ),
        child: Column(
          children: [
            Icon(Icons.history_rounded, size: 48, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            Text("No transactions yet", style: context.textStyles.titleSmall?.copyWith(color: Colors.grey.shade600)),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: items.length + (state.isLoading ? 1 : 0),
        separatorBuilder: (context, index) => Divider(height: 1, color: Colors.grey.shade100, indent: 70),
        itemBuilder: (context, index) {
          if (index == items.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final item = items[index];
          final txType = item.txType?.toUpperCase();
          final isDebit = txType == "DEBIT";
          final color = isDebit ? const Color(0xFFDC2626) : const Color(0xFF16A34A);
          final icon = isDebit ? Icons.north_east : Icons.south_west;

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            titleAlignment: ListTileTitleAlignment.top,
            leading: Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 20),
            ),
            title: Text(
              item.description ?? 'Transaction',
              style: context.textStyles.bodyLarge?.copyWith(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF1E293B)),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 2),
                Text(
                  DateHelper().dateFormatNull(date: item.createdAt, format: "MMM dd, hh:mm a"),
                  style: context.textStyles.bodySmall?.copyWith(color: Colors.grey.shade500),
                ),
                if (item.id != null) ...[const SizedBox(height: 2), Text("ID: ${item.id}", style: context.textStyles.labelSmall?.copyWith(color: Colors.grey.shade400, fontSize: 10))],
              ],
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "${isDebit ? '-' : '+'}₹${NumberUtil.getCommaFormattedNumber(item.amount ?? 0)}",
                  style: context.textStyles.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: color),
                ),
                Text("Completed", style: context.textStyles.labelSmall?.copyWith(color: Colors.grey.shade400)),
              ],
            ),
          );
        },
      ),
    );
  }
}
