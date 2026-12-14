import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterBottomSheetComponent {
  static Future show(
    BuildContext context, {
    required RxInt discount,
    required RxInt rating,
    required VoidCallback onApply,
    required VoidCallback onReset,
  }) {
    return showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => _FilterSheet(
              discount: discount,
              rating: rating,
              onApply: onApply,
              onReset: onReset,
            ));
  }
}

class _FilterSheet extends StatelessWidget {
  final RxInt discount;
  final RxInt rating;
  final VoidCallback onApply;
  final VoidCallback onReset;
  const _FilterSheet({required this.discount, required this.rating, required this.onApply, required this.onReset});

  @override
  Widget build(BuildContext context) {
    final discounts = [10, 20, 30, 40, 50];
    final ratings = [1, 2, 3, 4, 5];

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Close
          MaterialButton(
            onPressed: () => Navigator.pop(context),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            hoverColor: Colors.transparent,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(100), color: Theme.of(context).colorScheme.surface),
              child: const Icon(Icons.close_rounded),
            ),
          ),

          const SizedBox(height: 10),

          // Main Sheet
          Container(
            width: double.infinity,
            height: 500,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text("Apply Filters", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 10),
                const Divider(),

                const SizedBox(height: 20),

                // DISCOUNT
                const Text("Discount", style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Obx(
                  () => Wrap(
                    spacing: 10,
                    children: discounts.map((value) {
                      final selected = discount.value == value;
                      return FilterChip(
                        label: Text(
                          "$value%",
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: selected ? context.colors.onPrimary : context.colors.onSurface),
                        ),
                        selected: selected,
                        onSelected: (_) {
                          discount.value = selected ? 0 : value;
                        },
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 22),

                // RATING
                const Text("Rating", style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Obx(
                  () => Wrap(
                    spacing: 10,
                    children: ratings.map((value) {
                      final selected = rating.value == value;
                      return ChoiceChip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "$value",
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: selected ? context.colors.onPrimary : context.colors.onSurface),
                            ),
                            const SizedBox(width: 4),
                            Icon(Icons.star, size: 18, color: selected ? context.colors.primary : context.colors.secondary),
                          ],
                        ),
                        selected: selected,
                        onSelected: (_) {
                          rating.value = selected ? 0 : value;
                        },
                      );
                    }).toList(),
                  ),
                ),

                const Spacer(),

                // RESET & APPLY
                Row(
                  children: [
                    Expanded(
                      child: MainButton(
                        onPressed: () {
                          onReset();
                          Navigator.pop(context);
                        },
                        text: "Reset",
                        buttonColor: context.colors.surface,
                        onButtonColor: context.colors.onSurface,
                        borderColor: context.colors.outline.withValues(alpha: 0.5),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: MainButton(
                        onPressed: () {
                          onApply();
                          Navigator.pop(context);
                        },
                        text: "Apply",
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
