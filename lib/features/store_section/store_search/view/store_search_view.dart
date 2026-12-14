import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/custom_text_field.dart';
import 'package:drHeals/features/store_section/store_search/controller/store_search_controller.dart';
import 'package:flutter/material.dart';

class StoreSearchView extends StatelessWidget {
  const StoreSearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final controller = Get.put(StoreSearchController());
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: colors.surface,
        body: Column(
          children: [
            Container(color: colors.primary, height: MediaQuery.of(context).padding.top),
            // ----------SEARCH----------
            Container(
              padding: const EdgeInsets.only(right: 20, top: 10, bottom: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [colors.primary, colors.primary.withValues(alpha: 0.5)]),
              ),
              child: Row(
                children: [
                  MaterialButton(
                    onPressed: () => context.pop(),
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    minWidth: 0,
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    elevation: 0,
                    highlightElevation: 0,
                    child: Icon(Icons.arrow_back, size: 22, color: colors.onPrimary),
                  ),
                  const SizedBox(width: 2),
                  Expanded(
                    child: CustomTextField(hintText: "Search products, brands, categories, and more", onChanged: (value) => controller.onSearchChanged(value)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                final state = controller.state;

                if (state.searchError.isNotEmpty) {
                  return Center(
                    child: Text(state.searchError, style: TextStyle(color: colors.onSurfaceVariant)),
                  );
                }

                return ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  itemCount: state.searchResults.length,
                  separatorBuilder: (context, index) => Divider(color: colors.outline),
                  itemBuilder: (context, index) => MaterialButton(
                    onPressed: () => controller.search(state.searchResults[index]),
                    minWidth: 0,
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    child: SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              state.searchResults[index],
                              textAlign: TextAlign.left,
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: colors.onSurface),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Icon(Icons.arrow_forward_ios_outlined, size: 14, color: colors.onSurfaceVariant),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
