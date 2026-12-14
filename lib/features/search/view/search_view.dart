import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import '../controller/search_controller.dart';
import '../widgets/search_widgets.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final controller = Get.put(SearchController());

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        Get.delete<SearchController>();
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: const Color(0xFFF8FAFC), // Slight padding color
          appBar: AppBar(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: colors.onSurface),
              onPressed: () {
                Get.delete<SearchController>();
                context.pop();
              },
            ),
            titleSpacing: 0,
            title: Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Container(
                height: 48,
                decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(12)),
                child: TextField(
                  controller: controller.state.searchController,
                  onChanged: (value) => controller.onSearchChanged(value),
                  textInputAction: TextInputAction.search,
                  autofocus: true,
                  onSubmitted: (value) => controller.performSearch(value),
                  decoration: InputDecoration(
                    hintText: 'Search medicines, brands...',
                    hintStyle: TextStyle(color: colors.onInverseSurface, fontSize: 14),
                    prefixIcon: Icon(Icons.search, color: colors.onInverseSurface.withValues(alpha: 0.7)),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.close, size: 20, color: colors.onInverseSurface),
                      onPressed: () {
                        controller.state.searchController.clear();
                        controller.onSearchChanged("");
                        controller.getRecentSearchText();
                      },
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Divider(color: colors.outlineVariant.withValues(alpha: 0.2), height: 1),
            ),
          ),
          body: Obx(() {
            final state = controller.state;

            if (state.searchController.text.trim().isEmpty) {
              return Container(color: Colors.white, child: _buildRecentSearches(context, controller));
            }

            if (state.isLoading && state.searchResults.isEmpty) {
              return Center(child: CircularProgressIndicator(color: context.colors.primary));
            }

            if (state.searchError.isNotEmpty) {
              return Center(
                child: Text(state.searchError, style: TextStyle(color: colors.onSurfaceVariant)),
              );
            }

            if (state.searchResults.isEmpty && !state.isLoading) {
              return Container(
                color: Colors.white,
                child: NoResultsView(onWhatsAppTap: () => controller.launchWhatsApp()),
              );
            }

            return _buildResultsView(context, controller);
          }),
        ),
      ),
    );
  }

  Widget _buildRecentSearches(BuildContext context, SearchController controller) {
    final colors = context.colors;
    final state = controller.state;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.history, size: 20, color: colors.outline),
                  const SizedBox(width: 8),
                  Text(
                    "Recent Searches",
                    style: context.textStyles.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 16, color: colors.onSurface),
                  ),
                ],
              ),
              TextButton(
                onPressed: () => controller.clearAllRecent(),
                child: Text(
                  "Clear All",
                  style: TextStyle(color: context.colors.primary, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (state.recentSearches.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Center(
                child: Text("No recent searches", style: TextStyle(color: colors.outline)),
              ),
            )
          else
            Expanded(
              child: ListView.builder(
                itemCount: state.recentSearches.length,
                itemBuilder: (context, index) {
                  final query = state.recentSearches[index];
                  return RecentSearchTile(query: query, onTap: () => controller.onRecentTap(query), onDelete: () => controller.removeRecent(query));
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResultsView(BuildContext context, SearchController controller) {
    final colors = context.colors;
    final state = controller.state;

    return Column(
      children: [
        // Header with Chips and Controls
        Container(
          height: 107,
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              SizedBox(
                height: 35,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.categories.length,
                  itemBuilder: (context, index) {
                    final cat = controller.categories[index];
                    return SearchCategoryChip(label: cat.name ?? "", isSelected: state.selectedCategory == cat.name, onSelected: () => controller.onCategorySelected(cat.name ?? ""));
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${state.searchResults.length} results found",
                      style: context.textStyles.bodyLarge?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, color: colors.onSurface),
                    ),
                    Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colors.outlineVariant),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: state.selectedSort,
                          items: controller.sortOptions
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(e, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                                ),
                              )
                              .toList(),
                          onChanged: (v) => controller.onSortChanged(v),
                          icon: const Icon(Icons.keyboard_arrow_down, size: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Results Grid
        Expanded(
          child: LazyLoadScrollView(
            onEndOfPage: () => controller.loadMore(),
            isLoading: state.isPaginating,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemBuilder: (context, index) {
                final hasSubstitute = state.searchResults[index].substituteProduct != null;
                return SizedBox(
                  height: 355,
                  child: hasSubstitute
                      ? Row(
                          children: [
                            Expanded(
                              child: SearchProductCard(product: state.searchResults[index], label: "You Searched", isRecommended: false, index: index),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: SearchProductCard(product: state.searchResults[index].substituteProduct!.toProductData(), label: "We Recommend", isRecommended: true, index: index),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: SearchProductCard(product: state.searchResults[index], label: "You Searched", isRecommended: false, index: index),
                            ),
                            const SizedBox(width: 15),
                            SizedBox(
                              width: ((MediaQuery.of(context).size.width / 2) - 25),
                              child: Text(
                                "No Substitute available",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 15, color: Color(0xFF94A3B8), fontWeight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(height: 15);
              },
              itemCount: state.searchResults.length,
            ),
          ),
        ),

        if (state.isPaginating)
          Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator(color: context.colors.primary)),
          ),
      ],
    );
  }
}
